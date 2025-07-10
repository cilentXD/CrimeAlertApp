"use strict";
var __createBinding = (this && this.__createBinding) || (Object.create ? (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    var desc = Object.getOwnPropertyDescriptor(m, k);
    if (!desc || ("get" in desc ? !m.__esModule : desc.writable || desc.configurable)) {
      desc = { enumerable: true, get: function() { return m[k]; } };
    }
    Object.defineProperty(o, k2, desc);
}) : (function(o, m, k, k2) {
    if (k2 === undefined) k2 = k;
    o[k2] = m[k];
}));
var __setModuleDefault = (this && this.__setModuleDefault) || (Object.create ? (function(o, v) {
    Object.defineProperty(o, "default", { enumerable: true, value: v });
}) : function(o, v) {
    o["default"] = v;
});
var __importStar = (this && this.__importStar) || (function () {
    var ownKeys = function(o) {
        ownKeys = Object.getOwnPropertyNames || function (o) {
            var ar = [];
            for (var k in o) if (Object.prototype.hasOwnProperty.call(o, k)) ar[ar.length] = k;
            return ar;
        };
        return ownKeys(o);
    };
    return function (mod) {
        if (mod && mod.__esModule) return mod;
        var result = {};
        if (mod != null) for (var k = ownKeys(mod), i = 0; i < k.length; i++) if (k[i] !== "default") __createBinding(result, mod, k[i]);
        __setModuleDefault(result, mod);
        return result;
    };
})();
Object.defineProperty(exports, "__esModule", { value: true });
exports.sendCrimeAlerts = void 0;
const firestore_1 = require("firebase-functions/v2/firestore");
const admin = __importStar(require("firebase-admin"));
const v2_1 = require("firebase-functions/v2");
// Initialize the Firebase Admin SDK to access Firestore and FCM
admin.initializeApp();
(0, v2_1.setGlobalOptions)({ region: "us-central1" }); // Set the region for all functions
const db = admin.firestore();
const fcm = admin.messaging();
/**
 * Calculates the distance between two geographical points in kilometers.
 * @param {admin.firestore.GeoPoint} geoPoint1 The first geographical point.
 * @param {admin.firestore.GeoPoint} geoPoint2 The second geographical point.
 * @return {number} The distance between the two points in kilometers.
 */
function calculateDistance(geoPoint1, geoPoint2) {
    const lat1 = geoPoint1.latitude;
    const lon1 = geoPoint1.longitude;
    const lat2 = geoPoint2.latitude;
    const lon2 = geoPoint2.longitude;
    const R = 6371; // Radius of the Earth in kilometers
    const dLat = (lat2 - lat1) * (Math.PI / 180);
    const dLon = (lon2 - lon1) * (Math.PI / 180);
    const a = Math.sin(dLat / 2) * Math.sin(dLat / 2) +
        Math.cos(lat1 * (Math.PI / 180)) *
            Math.cos(lat2 * (Math.PI / 180)) *
            Math.sin(dLon / 2) *
            Math.sin(dLon / 2);
    const c = 2 * Math.atan2(Math.sqrt(a), Math.sqrt(1 - a));
    return R * c; // Distance in km
}
// Cloud Function that triggers when a new document is created in 'crime_reports'.
// This uses the v2 syntax.
exports.sendCrimeAlerts = (0, firestore_1.onDocumentCreated)("crime_reports/{reportId}", async (event) => {
    const snapshot = event.data;
    // Exit if there's no data in the event
    if (!snapshot) {
        console.log("No data associated with the event. Exiting.");
        return;
    }
    const crimeReport = snapshot.data();
    // Exit if the report is invalid or has no location
    if (!crimeReport || !crimeReport.location) {
        console.log("Crime report is missing or has no location. Exiting.");
        return;
    }
    const crimeLocation = crimeReport.location;
    const crimeType = crimeReport.crimeType || "Unknown Crime";
    console.log(`New crime reported: ${crimeType} at`, crimeLocation);
    // Get all users from the 'users' collection
    const usersSnapshot = await db.collection("users").get();
    if (usersSnapshot.empty) {
        console.log("No users found. Exiting.");
        return;
    }
    const notificationPromises = [];
    // Iterate over each user to check if they should be notified
    usersSnapshot.forEach((userDoc) => {
        const userData = userDoc.data();
        const userId = userDoc.id;
        // Check if user has enabled alerts, has a location, and a valid FCM token
        if (userData.enableAlerts === true &&
            userData.location &&
            userData.fcmToken) {
            const userLocation = userData.location;
            const distance = calculateDistance(crimeLocation, userLocation);
            console.log(`Checking user ${userId}. Distance: ${distance.toFixed(2)} km.`);
            // If user is within the 5 km radius, prepare a notification
            if (distance <= 5) {
                console.log(`User ${userId} is within range. Preparing notification.`);
                const payload = {
                    notification: {
                        title: "Crime Alert!",
                        body: `A new ${crimeType} has been reported near you.`,
                        sound: "default",
                        badge: "1",
                    },
                    data: {
                        reportId: event.params.reportId, // Access reportId from event.params
                        click_action: "FLUTTER_NOTIFICATION_CLICK",
                    },
                };
                // Add the promise to send the notification to the list
                const promise = fcm.sendToDevice(userData.fcmToken, payload);
                notificationPromises.push(promise);
            }
        }
        else {
            console.log(`Skipping user ${userId} (alerts disabled, no location, or no token).`);
        }
    });
    // Send all prepared notifications
    if (notificationPromises.length > 0) {
        console.log(`Sending ${notificationPromises.length} notifications.`);
        await Promise.all(notificationPromises);
    }
    else {
        console.log("No users within range to notify.");
    }
});
//# sourceMappingURL=index.js.map