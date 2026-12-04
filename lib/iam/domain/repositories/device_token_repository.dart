// Device that receives the push notifications of the signed-in Verifier.
abstract class DeviceTokenRepository {
  // PUT /api/v1/users/me/device-token: registers (or replaces) the FCM token. 204 | 400 InvalidDeviceToken
  Future<void> register(String token);

  // DELETE /api/v1/users/me/device-token: the backend stops sending notifications to this device. 204
  Future<void> remove();
}
