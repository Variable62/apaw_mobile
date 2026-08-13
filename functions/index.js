const { setGlobalOptions } = require("firebase-functions");
const { onValueWritten } = require("firebase-functions/v2/database");
const { logger } = require("firebase-functions");

const { initializeApp } = require("firebase-admin/app");
const { getDatabase } = require("firebase-admin/database");
const { getMessaging } = require("firebase-admin/messaging");

setGlobalOptions({
  maxInstances: 10,
});

initializeApp();


// ======================================================
// APAW - Wheelchair State Notification
// ======================================================

exports.apawStateNotification = onValueWritten(
  "/dashboard/state",
  async (event) => {

    const before = event.data.before.val();
    const after = event.data.after.val();

    logger.info("APAW state changed", {
      before: before,
      after: after,
    });

    // ไม่มีข้อมูลใหม่
    if (!after) {
      return;
    }

    // ถ้า state ไม่ได้เปลี่ยน ไม่ต้องแจ้งเตือน
    if (before === after) {
      return;
    }

    // แจ้งเตือนเฉพาะ WARNING และ DANGER
    if (after !== "WARNING" && after !== "DANGER") {
      return;
    }


    // ==================================================
    // Notification message
    // ==================================================

    let title = "";
    let body = "";

    if (after === "WARNING") {

      title = "APAW Wheelchair Warning";

      body =
        "Please change sitting position. " +
        "The user has been sitting for more than 30 minutes.";

    }

    else if (after === "DANGER") {

      title = "APAW Wheelchair Danger";

      body =
        "Please change sitting position immediately. " +
        "The user has been sitting for more than 60 minutes.";

    }


    // ==================================================
    // Get FCM tokens
    // ==================================================

    const db = getDatabase();

    const snapshot = await db.ref("/fcmTokens").get();

    if (!snapshot.exists()) {

      logger.info("No FCM tokens registered.");

      return;
    }


    const tokenData = snapshot.val();

    const tokens = Object.keys(tokenData);

    if (tokens.length === 0) {

      logger.info("No FCM tokens found.");

      return;
    }


    logger.info(`Sending notification to ${tokens.length} device(s).`);


    // ==================================================
    // Send notification
    // ==================================================

    // FCM multicast supports up to 500 targets per call.
    const chunks = [];

    for (let i = 0; i < tokens.length; i += 500) {

      chunks.push(
        tokens.slice(i, i + 500)
      );

    }


    for (const tokenChunk of chunks) {

      const message = {

        tokens: tokenChunk,

        notification: {
          title: title,
          body: body,
        },

        data: {
          state: after,
          type: "APAW_ALERT",
        },

        android: {

          priority: "high",

          notification: {

            channelId: "apaw_alerts",

            sound: "default",

            priority: "high",

          },

        },

      };


      try {

        const response =
          await getMessaging().sendEachForMulticast(message);

        logger.info(
          `Notification sent: ${response.successCount} success, ` +
          `${response.failureCount} failed.`
        );


        // ==================================================
        // Remove invalid tokens
        // ==================================================

        for (
          let i = 0;
          i < response.responses.length;
          i++
        ) {

          const result = response.responses[i];

          if (!result.success) {

            const errorCode =
              result.error?.code || "";

            logger.warn(
              `FCM token failed: ${errorCode}`
            );


            if (
              errorCode.includes("registration-token-not-registered") ||
              errorCode.includes("invalid-registration-token")
            ) {

              const invalidToken =
                tokenChunk[i];

              await db
                .ref("/fcmTokens/" + invalidToken)
                .remove();

              logger.info(
                "Removed invalid FCM token."
              );
            }
          }
        }

      }

      catch (error) {

        logger.error(
          "FCM notification error:",
          error
        );

      }

    }

  }
);