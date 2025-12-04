import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  Env._();

  static init() async => await dotenv.load(fileName: "assets/env/.env.$env");

  static get env => const String.fromEnvironment("ENV", defaultValue: "sit");

  static get isSit => env == "sit";

  static get isProd => env == "prod";

  static get isV2 => env == "v2";

  static List<String> get listEndpoint => dotenv.get("LIST_ENDPOINT").split(';').map((e) => e.trim()).where((e) => e.isNotEmpty).toList();

  static get appNameSuffix => dotenv.get("APP_NAME_SUFFIX");

  static get isEnableEncryption => dotenv.getBool("ENABLE_ENCRYPTION", fallback: true);

  static get wcProjectId => dotenv.get("WC_PROJECT_ID");

  static get privyIoAppId => dotenv.get("PRIVY_IO_APP_ID");

  static get privyIoClientId => dotenv.get("PRIVY_IO_CLIENT_ID");

  static get webSurfUrl => dotenv.get("WEB_SURF_URL");
  
  static get webHost => dotenv.get("WEB_HOST");

  static get privacyUrl => dotenv.get("PRIVACY_URL");

  static get calculatorUrl => dotenv.get("CALCULATOR_URL");

  static get howItWorksUrl => dotenv.get("HOW_IT_WORKS_URL");

  static get address => dotenv.get("ADDRESS");

  static get verifyCode => dotenv.get("VERIFY_CODE");

  static get referralsManagementDashboardUrl => dotenv.get("REFERRALS_MANAGEMENT_DASHBOARD_URL");

  static List<int> get chainIds => dotenv.get("CHAINIDS").split(';').map((e) => int.tryParse(e.trim())).where((e) => e != null).map((e) => e!).toList();

  static get deviceType => dotenv.get("DEVICE_TYPE");

  static get appId => dotenv.get("APP_ID");
}
