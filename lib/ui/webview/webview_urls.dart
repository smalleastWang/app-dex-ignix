
import 'package:ignix/core/env.dart';

class WebviewUrls {
  // 活动页面 Uri.parse(url)
 static Uri rewards(String userToken) {
    String url = Env.webHost + '/app-rewards';
    return getUri(url, {"userToken": userToken});
  }


  static Uri getUri(String url, Map<String, dynamic> params) {
    return Uri.parse('$url?${params.entries.map((e) => '${e.key}=${e.value}').join('&')}');
  }
}