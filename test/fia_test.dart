import 'package:flutter_test/flutter_test.dart';
import 'package:fia/fia.dart';
import 'package:fia/otp_magic_redirect.dart';
import 'package:fia/src/fia_platform_interface.dart';
import 'package:fia/src/fia_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFiaPlatform with MockPlatformInterfaceMixin implements FiaPlatform {
  // @override
  // Future<String?> getPlatformVersion() => Future.value('42');

  @override
  Future<void> forgetPromise(String transactionId) {
    // TODO: implement forgetPromise
    throw UnimplementedError();
  }

  @override
  Future<void> initialize(
    String merchantKey,
    String merchantAppId,
    String iosGroupId,
  ) {
    // TODO: implement initialize
    throw UnimplementedError();
  }

  @override
  Future<String> listenToMiscall(String transactionId) {
    // TODO: implement listenToMiscall
    throw UnimplementedError();
  }

  @override
  Future<List<String>> getWhatsappZeroTapAppHashes() {
    throw UnimplementedError();
  }

  @override
  Future<bool> isWhatsappZeroTapSupported() {
    throw UnimplementedError();
  }

  @override
  Future<String> listenToWhatsappZeroTap(String transactionId) {
    throw UnimplementedError();
  }

  @override
  Future<Map> otp(
    String purpose,
    String phone,
    Map<String, String>? additionalInfo,
  ) {
    // TODO: implement otp
    throw UnimplementedError();
  }

  @override
  Future<Map> otpManual(
    String purpose,
    String phone,
    Map<String, String>? additionalInfo,
  ) {
    // TODO: implement otpManual
    throw UnimplementedError();
  }

  @override
  Future<Map> pickOtpGateway(String gatewayId, int number) {
    // TODO: implement pickOtpGateway
    throw UnimplementedError();
  }

  @override
  Future<void> forgetGatewayPromise(String gatewayId) {
    // TODO: implement forgetGatewayPromise
    throw UnimplementedError();
  }

  @override
  Future<void> validateHE(String transactionId) {
    // TODO: implement validateHE
    throw UnimplementedError();
  }

  @override
  Future<void> validateOtp(String transactionId, String otp) {
    // TODO: implement validateOtp
    throw UnimplementedError();
  }

  @override
  Future<void> launchWhatsappForMagicLink(
    String transactionId,
    OtpMagicRedirect magicRedirect,
  ) {
    // TODO: implement launchWhatsappForMagicLink
    throw UnimplementedError();
  }

  @override
  Future<void> launchWhatsappForMagicOtp(
    String transactionId,
    OtpMagicRedirect magicRedirect,
  ) {
    // TODO: implement launchWhatsappForMagicOtp
    throw UnimplementedError();
  }

  @override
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
    // TODO: implement setFeatures
    throw UnimplementedError();
  }
}

void main() {
  final FiaPlatform initialPlatform = FiaPlatform.instance;

  test('$MethodChannelFia is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelFia>());
  });

  test('getPlatformVersion', () async {
    Fia fiaPlugin = Fia();
    MockFiaPlatform fakePlatform = MockFiaPlatform();
    FiaPlatform.instance = fakePlatform;

    //expect(await fiaPlugin.getPlatformVersion(), '42');
  });
}
