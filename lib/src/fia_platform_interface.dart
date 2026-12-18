import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import '../otp_magic_redirect.dart';
import 'fia_method_channel.dart';

abstract class FiaPlatform extends PlatformInterface {
  /// Constructs a FiaPlatform.
  FiaPlatform() : super(token: _token);

  static final Object _token = Object();

  static FiaPlatform _instance = MethodChannelFia();

  /// The default instance of [FiaPlatform] to use.
  ///
  /// Defaults to [MethodChannelFia].
  static FiaPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FiaPlatform] when
  /// they register themselves.
  static set instance(FiaPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<void> initialize(
    String merchantKey,
    String merchantAppId,
    String iosGroupId,
  ) {
    throw UnimplementedError('initialize() has not been implemented.');
  }

  Future<Map> otp(
    String purpose,
    String phone,
    Map<String, String>? additionalInfo,
  ) {
    throw UnimplementedError('otp() has not been implemented.');
  }

  Future<Map> otpManual(
    String purpose,
    String phone,
    Map<String, String>? additionalInfo,
  ) {
    throw UnimplementedError('otpManual() has not been implemented.');
  }

  Future<Map> pickOtpGateway(String gatewayId, int number) {
    throw UnimplementedError('pickOtpGateway() has not been implemented.');
  }

  Future<void> validateOtp(String transactionId, String otp) {
    throw UnimplementedError('validateOtp() has not been implemented.');
  }

  Future<void> validateHE(String transactionId) {
    throw UnimplementedError('validateHE() has not been implemented.');
  }

  Future<String> listenToMiscall(String transactionId) {
    throw UnimplementedError('listenToMiscall() has not been implemented.');
  }

  Future<List<String>> getWhatsappZeroTapAppHashes() {
    throw UnimplementedError(
      'getWhatsappZeroTapAppHashes() has not been implemented.',
    );
  }

  Future<bool> isWhatsappZeroTapSupported() {
    throw UnimplementedError(
      'isWhatsappZeroTapSupported() has not been implemented.',
    );
  }

  Future<String> listenToWhatsappZeroTap(String transactionId) {
    throw UnimplementedError(
      'listenToWhatsappZeroTap() has not been implemented.',
    );
  }

  Future<void> launchWhatsappForMagicOtp(
    String transactionId,
    OtpMagicRedirect magicRedirect,
  ) {
    throw UnimplementedError(
      'launchWhatsappForMagicOtp() has not been implemented.',
    );
  }

  Future<void> launchWhatsappForMagicLink(
    String transactionId,
    OtpMagicRedirect magicRedirect,
  ) {
    throw UnimplementedError(
      'launchWhatsappForMagicLink() has not been implemented.',
    );
  }

  Future<void> forgetPromise(String transactionId) {
    throw UnimplementedError('forgetPromise() has not been implemented.');
  }

  Future<void> forgetGatewayPromise(String gatewayId) {
    throw UnimplementedError('forgetGatewayPromise() has not been implemented.');
  }

  Future<void> setFeatures(
    bool withVpn,
    bool withLocation,
    bool withBiometricPopup,
    bool withBiometricLevelHigh,
    bool withSimNumbersAndOperators,
    bool withOtpSpammingFunction,
    bool withAppTamperingFunction,
    bool withSuspiciousAppFunction,
    bool withPromoAbuseFunction,
    List<String> promoIds,
    bool withAccountTakeoverFunction,
    String userIdentifier,
    String biometricMessage,
  ) {
    throw UnimplementedError('setFeatures() has not been implemented.');
  }
}
