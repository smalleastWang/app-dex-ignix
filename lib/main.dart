import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/core/env.dart';
import 'package:iginx/core/network/network_constants.dart';
import 'package:iginx/core/network/network_permission.dart';
import 'package:iginx/core/surf_app.dart';
import 'package:iginx/ui/common/bloc/auth/auth_bloc.dart';
import 'package:iginx/ui/common/bloc/network_latency/network_latency_bloc.dart';
import 'package:iginx/ui/common/themes/theme/theme_bloc.dart';
import 'package:iginx/ui/common/widgets/loading/bloc/loading_bloc.dart';
import 'package:iginx/ui/trade/bloc/innovation/innovation_bloc.dart';
import 'package:iginx/ui/settings/bloc/account_bloc.dart';
import 'package:iginx/ui/settings_network_line/bloc/network_line_bloc.dart';
import 'package:iginx/ui/settings_preference/bloc/color_preference/color_preference_bloc.dart';
import 'package:iginx/ui/settings_preference/bloc/language/language_bloc.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_crashlytics/firebase_crashlytics.dart';
// import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupPreferredOrientations();

  // await initializeFirebase();
  await Env.init();
  await NetworkConstants.uploadBsaeUrl();
  await NetworkPermission().request();
  await InjectionLocator.configureDependencies();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider<ThemeBloc>(create: (context) => getIt<ThemeBloc>()),
        BlocProvider<LanguageBloc>(create: (context) => getIt<LanguageBloc>()),
        BlocProvider<ColorPreferenceBloc>(create: (context) => getIt<ColorPreferenceBloc>()),
        BlocProvider<LoadingBloc>(create: (context) => getIt<LoadingBloc>()),
        BlocProvider<AuthBloc>(create: (context) => getIt<AuthBloc>()),
        BlocProvider<AccountBloc>(create: (context) => getIt<AccountBloc>()),
        BlocProvider<NetworkLatencyBloc>(create: (context) => getIt<NetworkLatencyBloc>()),
        BlocProvider<NetworkLineBloc>(create: (context) => getIt<NetworkLineBloc>()),
        BlocProvider<InnovationBloc>(create: (context) => getIt<InnovationBloc>()),
      ],
      child: const SurfApp(),
    ),
  );
}

setupPreferredOrientations() async {
  await SystemChrome.setPreferredOrientations(
    [DeviceOrientation.portraitUp],
  );
}

// initializeFirebase() async {
//   if (!kDebugMode) {
//     await Firebase.initializeApp();
//     FlutterError.onError = (errorDetails) {
//       FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
//     };
//     PlatformDispatcher.instance.onError = (error, stack) {
//       FirebaseCrashlytics.instance.recordError(error, stack, fatal: true);
//       return true;
//     };
//   }
// }
