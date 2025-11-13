import 'package:iginx/core/di/injection_locator.dart';
import 'package:iginx/ui/webview/bloc/webview_event.dart';
import 'package:iginx/ui/webview/bloc/webview_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'bloc/webview_bloc.dart';

class WebviewNonav extends StatefulWidget {
  final Uri uri;

  const WebviewNonav({super.key, required this.uri});

  @override
  State<WebviewNonav> createState() => _WebviewNonavState();
}

class _WebviewNonavState extends State<WebviewNonav> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<WebviewBloc>()..add(WebviewEvent.initialize(uri: widget.uri)),
      child: BlocBuilder<WebviewBloc, WebviewState>(
        builder: (context, state) {
          return PopScope(
            canPop: false,
            child: Scaffold(
              body: WebViewWidget(controller: state.controller ?? WebViewController()),
            ),
          );
        },
      ),
    );
  }
}
