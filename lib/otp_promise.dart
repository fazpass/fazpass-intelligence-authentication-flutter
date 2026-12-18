import 'src/fia_platform_interface.dart';
import 'otp_auth_type.dart';
import 'otp_magic_redirect.dart';

class OtpPromise {
  String transactionId;

  /// Identifies this otp attempt on the Keypaz dashboard.
  String activityId;
  late OtpAuthType authType;
  bool hasException;
  String? exception;
  int? digitCount;

  /// Whether this otp request was blocked, e.g. by otp spamming detection.
  bool isBlocked;

  OtpPromise(Map obj)
    : transactionId = obj['transactionId'],
      activityId = obj['activityId'] ?? '',
      hasException = obj['hasException'],
      exception = obj['exception'],
      digitCount = obj['digitCount'],
      isBlocked = obj['isBlocked'] ?? false {
    switch (obj['authType']) {
      case 'SMS':
        authType = OtpAuthType.sms;
        break;
      case 'Whatsapp':
        authType = OtpAuthType.whatsapp;
        break;
      case 'Miscall':
        authType = OtpAuthType.miscall;
        break;
      case 'HE':
        authType = OtpAuthType.he;
        break;
      case 'MagicOtp':
        authType = OtpAuthType.magicOtp;
        break;
      case 'MagicLink':
        authType = OtpAuthType.magicLink;
        break;
      case 'Voice':
        authType = OtpAuthType.voice;
        break;
      case 'General':
        authType = OtpAuthType.general;
        break;
      default:
        authType = OtpAuthType.he;
        break;
    }
  }

  Future<void> validate(String otp) {
    return FiaPlatform.instance.validateOtp(transactionId, otp);
  }

  Future<void> validateHE() {
    return FiaPlatform.instance.validateHE(transactionId);
  }

  /// Waits for the incoming miscall and completes with its otp.
  ///
  /// Android only. The native iOS SDK has no miscall listener, so this throws
  /// a [PlatformException] there; on iOS the user has to type the otp in
  /// manually and you validate it with [validate].
  Future<String> listenToMiscall() {
    return FiaPlatform.instance.listenToMiscall(transactionId);
  }

  /// Waits for a WhatsApp Zero Tap OTP on Android. Pass the code to [validate].
  /// Keep manual entry available and call [clean] when you leave the flow.
  Future<String> listenToWhatsappZeroTap() {
    return FiaPlatform.instance.listenToWhatsappZeroTap(transactionId);
  }

  /// Opens WhatsApp so the user can send the prepared message, then completes.
  ///
  /// [magicRedirect] picks which WhatsApp app is opened.
  Future<void> launchWhatsappForMagicOtp({
    OtpMagicRedirect magicRedirect = OtpMagicRedirect.auto,
  }) {
    return FiaPlatform.instance.launchWhatsappForMagicOtp(
      transactionId,
      magicRedirect,
    );
  }

  /// Opens WhatsApp so the user can send the prepared message, then completes
  /// once the user has tapped the incoming link and been validated.
  ///
  /// [magicRedirect] picks which WhatsApp app is opened.
  Future<void> launchWhatsappForMagicLink({
    OtpMagicRedirect magicRedirect = OtpMagicRedirect.auto,
  }) {
    return FiaPlatform.instance.launchWhatsappForMagicLink(
      transactionId,
      magicRedirect,
    );
  }

  /// Clean this object from memory.
  ///
  /// Call this method when this object is not used anymore.
  Future<void> clean() {
    return FiaPlatform.instance.forgetPromise(transactionId);
  }
}
