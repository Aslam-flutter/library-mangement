const { onDocumentCreated } = require("firebase-functions/v2/firestore");
const admin = require("firebase-admin");

admin.initializeApp();

exports.sendNotification = onDocumentCreated(
  "notifications/{id}",
  async (event) => {

    const data = event.data.data();

    const message = {
      token: data.token,
      notification: {
        title: data.title,
        body: data.body,
      },
    };

    await admin.messaging().send(message);

    console.log("Notification Sent");
  }
);