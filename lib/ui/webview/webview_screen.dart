import 'package:ignix/core/di/injection_locator.dart';
import 'package:ignix/core/extensions/context_ext.dart';
import 'package:ignix/generated/assets.gen.dart';
import 'package:ignix/ui/webview/bloc/webview_event.dart';
import 'package:ignix/ui/webview/bloc/webview_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'bloc/webview_bloc.dart';

class WebviewScreen extends StatefulWidget {
  final Uri uri;
  final String? title;

  const WebviewScreen({super.key, required this.uri, this.title});

  @override
  State<WebviewScreen> createState() => _WebviewScreenState();
}

class _WebviewScreenState extends State<WebviewScreen> {
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<WebviewBloc>()..add(WebviewEvent.initialize(uri: widget.uri)),
      child: BlocBuilder<WebviewBloc, WebviewState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              leading: IconButton(
                icon:  Assets.images_icons_ic_back.svg(colorFilter: ColorFilter.mode(context.colorScheme.onPrimary, BlendMode.srcIn)),
                onPressed: () => context.pop(),
              ),
              title: Text(widget.title ?? state.title),
              centerTitle: true,
            ),
            body: WebViewWidget(controller: state.controller ?? WebViewController()),
          );
        },
      ),
    );
  }
}
