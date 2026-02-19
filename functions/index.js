const functions = require('firebase-functions');
const admin = require('firebase-admin');
const { VertexAI } = require('@google-cloud/vertexai');

admin.initializeApp();

const vertexAI = new VertexAI({ project: 'must-startrack', location: 'us-central1' });

exports.matchOpportunities = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'User must be authenticated');
  }

  const userId = context.auth.uid;
  
  try {
    const userProfile = await admin.firestore().collection('profiles').doc(userId).get();
    const userSkills = await admin.firestore().collection('skills').where('userId', '==', userId).get();
    
    const profileData = userProfile.data();
    const skillsData = userSkills.docs.map(doc => doc.data());
    
    const opportunitiesSnapshot = await admin.firestore().collection('opportunities')
      .where('status', '==', 'open')
      .get();
    
    const opportunities = opportunitiesSnapshot.docs.map(doc => ({ id: doc.id, ...doc.data() }));
    
    const model = vertexAI.preview.getGenerativeModel({
      model: 'gemini-pro',
      generationConfig: {
        temperature: 0.7,
        topP: 0.9,
        maxOutputTokens: 1000,
      },
    });
    
    const prompt = `
      Analyze the following student profile and skills:
      Profile: ${JSON.stringify(profileData)}
      Skills: ${JSON.stringify(skillsData)}
      
      And match with these opportunities:
      ${JSON.stringify(opportunities)}
      
      Return a ranked list of opportunity IDs that best match this student, with a match score (0-100) for each.
      Format as JSON array: [{"id": "opp_id", "score": 85}, ...]
    `;
    
    const result = await model.generateContent(prompt);
    const response = result.response;
    const text = response.text();
    
    const matches = JSON.parse(text);
    
    const batch = admin.firestore().batch();
    const matchesRef = admin.firestore().collection('user_matches').doc(userId);
    batch.set(matchesRef, {
      matches: matches,
      updatedAt: admin.firestore.FieldValue.serverTimestamp()
    });
    
    await batch.commit();
    
    return { success: true, matches };
  } catch (error) {
    console.error('Error matching opportunities:', error);
    throw new functions.https.HttpsError('internal', error.message);
  }
});

exports.onApplicationCreated = functions.firestore
  .document('applications/{applicationId}')
  .onCreate(async (snap, context) => {
    const application = snap.data();
    const { opportunityId, studentId } = application;
    
    const opportunity = await admin.firestore().collection('opportunities').doc(opportunityId).get();
    const opportunityData = opportunity.data();
    
    const student = await admin.firestore().collection('profiles').doc(studentId).get();
    const studentData = student.data();
    
    await admin.firestore().collection('notifications').add({
      type: 'application_received',
      recipientId: opportunityData.employerId,
      data: {
        opportunityTitle: opportunityData.title,
        studentName: `${studentData.firstName} ${studentData.lastName}`,
        applicationId: context.params.applicationId,
      },
      read: false,
      createdAt: admin.firestore.FieldValue.serverTimestamp(),
    });
    
    return { success: true };
  });

exports.sendNotification = functions.https.onCall(async (data, context) => {
  const { token, title, body, data: payload } = data;
  
  const message = {
    notification: { title, body },
    data: payload || {},
    token,
  };
  
  try {
    await admin.messaging().send(message);
    return { success: true };
  } catch (error) {
    console.error('Error sending notification:', error);
    throw new functions.https.HttpsError('internal', error.message);
  }
});

exports.syncUserData = functions.https.onCall(async (data, context) => {
  if (!context.auth) {
    throw new functions.https.HttpsError('unauthenticated', 'User must be authenticated');
  }

  const userId = context.auth.uid;
  
  try {
    const profile = await admin.firestore().collection('profiles').doc(userId).get();
    const skills = await admin.firestore().collection('skills').where('userId', '==', userId).get();
    const applications = await admin.firestore().collection('applications').where('studentId', '==', userId).get();
    
    return {
      profile: profile.data(),
      skills: skills.docs.map(doc => doc.data()),
      applications: applications.docs.map(doc => doc.data()),
    };
  } catch (error) {
    console.error('Error syncing user data:', error);
    throw new functions.https.HttpsError('internal', error.message);
  }
});

exports.cleanupOldData = functions.pubsub.schedule('every 24 hours').onRun(async (context) => {
  const thirtyDaysAgo = new Date(Date.now() - 30 * 24 * 60 * 60 * 1000);
  
  const oldApplications = await admin.firestore().collection('applications')
    .where('appliedAt', '<', thirtyDaysAgo)
    .where('status', 'in', ['rejected', 'withdrawn'])
    .get();
  
  const batch = admin.firestore().batch();
  oldApplications.docs.forEach(doc => {
    batch.delete(doc.ref);
  });
  
  await batch.commit();
  
  return null;
});
