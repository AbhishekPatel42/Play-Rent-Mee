//const { onValueWritten } = require("firebase-functions/v2/database");
//const admin = require("firebase-admin");
//
//admin.initializeApp();
//
//exports.sendRoomNotification = onValueWritten("/rooms/{roomId}", async (event) => {
//  try {
//    // Check if new room create hua hai
//    if (event.data.before.exists()) {
//      console.log("Room updated or deleted, no notification needed.");
//      return null;
//    }
//
//    const roomData = event.data.after.val();
//    const creatorUid = roomData.userId;
//    const roomId = event.params.roomId; // Room ID capture karo
//
//    if (!creatorUid) {
//      console.log("No userId in room data.");
//      return null;
//    }
//
//    // All users ke FCM tokens aur UIDs fetch karo
//    const tokensSnapshot = await admin.database().ref("/userFCMtoken").once("value");
//    const allTokens = [];
//    const allUids = [];
//
//    tokensSnapshot.forEach((child) => {
//      const uid = child.key;
//      const data = child.val();
//      if (uid !== creatorUid && data && data.fcmToken) { // Creator skip
//        allTokens.push(data.fcmToken);
//        allUids.push(uid);
//      }
//    });
//
//    if (allTokens.length === 0) {
//      console.log("No other users with FCM tokens.");
//      return null;
//    }
//
//    // Notification message with data for navigation
//    const message = {
//      notification: {
//        title: "New Room Added!",
//        body: `A new room has been added. Check it out!`,
//      },
//      data: {  // Yeh important hai: tap par use hoga
//        roomId: roomId,
//        type: "new_room"  // Type add karo taaki app me identify kar sako
//      },
//      tokens: allTokens,
//    };
//
//    // Send multicast notification
////    const response = await admin.messaging().sendMulticast(message);
//    const response = await admin.messaging().sendEachForMulticast(message);
//    console.log("Notifications sent to", allTokens.length, "users. Failures:", response.failureCount);
//
//    // Ab har user ke liye DB me notification save karo
//    const notificationsRef = admin.database().ref("notifications");
//    const timestamp = new Date().toISOString(); // Current time
//
//    for (const uid of allUids) {
//      const notificationId = notificationsRef.child(uid).push().key; // New ID generate
//      await notificationsRef.child(uid).child(notificationId).set({
//        title: "New Room Added!",
//        body: `A new room has been added by another user. Room ID: ${roomId}`,
//        userId: uid,  // As per rules
//        timestamp: timestamp,
//        roomId: roomId,  // Extra field for navigation (rules me add karo if needed)
//        read: false  // Optional: mark as unread
//      });
//    }
//
//    console.log("Notifications saved in DB for", allUids.length, "users.");
//    return null;
//  } catch (error) {
//    console.error("Error in sendRoomNotification:", error);
//    return null;
//  }
//});

const { onValueWritten } = require("firebase-functions/v2/database");
const admin = require("firebase-admin");

admin.initializeApp();

exports.sendRoomNotification = onValueWritten("/rooms/{roomId}", async (event) => {
  try {
    // Check if new room create hua hai
    if (event.data.before.exists()) {
      console.log("Room updated or deleted, no notification needed.");
      return null;
    }

    const roomData = event.data.after.val();
    const creatorUid = roomData.userId;
    const roomId = event.params.roomId; // Room ID capture karo

    if (!creatorUid) {
      console.log("No userId in room data.");
      return null;
    }

    // All users ke FCM tokens aur UIDs fetch karo
    const tokensSnapshot = await admin.database().ref("/userFCMtoken").once("value");
    const allTokens = [];
    const allUids = [];

    tokensSnapshot.forEach((child) => {
      const uid = child.key;
      const data = child.val();
      if (uid !== creatorUid && data && data.fcmToken) { // Creator skip
        allTokens.push(data.fcmToken);
        allUids.push(uid);
      }
    });

    if (allTokens.length === 0) {
      console.log("No other users with FCM tokens.");
      return null;
    }

    // Notification message with price & address
    /*const message = {
      notification: {
        title: `New Room: ₹${roomData.price || "N/A"} in ${roomData.city || "your area"}`,
        body: `A ${roomData.type || "room"} is now available at ${roomData.address || "your location"}. Explore details on RentMe.`
      },
      data: {  // Yeh important hai: tap par use hoga
        roomId: roomId,
        type: "new_room"  // Type add karo taaki app me identify kar sako
      },
      tokens: allTokens,
    };*/

    // Notification message with price & address
    const message = {
      notification: {
        title: `New Room: ₹${roomData.monthly_rent || "N/A"} in ${roomData.city || "your area"}`,
        body: `A ${roomData.bedroom_type || "room"} is now available at ${roomData.address || "your location"}. Explore details on RentMe.`
      },
      data: {  // Yeh important hai: tap par use hoga
        roomId: roomId,
        type: "new_room"  // Type add karo taaki app me identify kar sako
      },
      tokens: allTokens,
    };

    // Send multicast notification
    const response = await admin.messaging().sendEachForMulticast(message);
    console.log("Notifications sent to", allTokens.length, "users. Failures:", response.failureCount);

    // Ab har user ke liye DB me notification save karo
    const notificationsRef = admin.database().ref("notifications");
    const timestamp = new Date().toISOString(); // Current time

   /* for (const uid of allUids) {
      const notificationId = notificationsRef.child(uid).push().key; // New ID generate
      await notificationsRef.child(uid).child(notificationId).set({
        title: `New Room: ₹${roomData.price || "N/A"} in ${roomData.city || "your area"}`,
        body: `A ${roomData.type || "room"} is now available at ${roomData.address || "your location"}.`,
        userId: uid,
        timestamp: timestamp,
        roomId: roomId,
        read: false
      });
    }*/
    // Save notifications in DB
    for (const uid of allUids) {
      const notificationId = notificationsRef.child(uid).push().key; // New ID generate
      await notificationsRef.child(uid).child(notificationId).set({
        title: `New Room: ₹${roomData.monthly_rent || "N/A"} in ${roomData.city || "your area"}`,
        body: `A ${roomData.bedroom_type || "room"} is now available at ${roomData.address || "your location"}.`,
        userId: uid,
        timestamp: timestamp,
        roomId: roomId,
        read: false
      });
    }

    console.log("Notifications saved in DB for", allUids.length, "users.");
    return null;
  } catch (error) {
    console.error("Error in sendRoomNotification:", error);
    return null;
  }
});
