# SkillSwap-MobileApp-Flutter

## Push notifications

The app receives Firebase Cloud Messaging notifications when a verification case, a dispute or a
suspicious-certificate review is assigned to the signed-in Verifier. Tapping one opens that case or review.

- Put the Firebase configuration of `com.innovify.skillswap_verifier` in `android/app/google-services.json`.
  The file is ignored by git; the Google Services Gradle plugin is applied only when it exists.
- Without that file the app builds and runs as before, with push disabled.
- After sign-in the app asks for the notification permission (Android 13+) and registers the device token with
  `PUT /api/v1/users/me/device-token`; on sign-out it calls `DELETE /api/v1/users/me/device-token`.
