import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:eros_fe/common/controller/user_controller.dart';
import 'package:eros_fe/const/const.dart';
import 'package:eros_fe/generated/l10n.dart';
import 'package:eros_fe/utils/logger.dart';
import 'package:eros_fe/utils/toast.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:get/get.dart';

/// 网页验证里站得到的 cookie
class ExVerifyResult {
  const ExVerifyResult({
    required this.igneous,
    this.cfClearance,
    this.cfDuid,
    this.userAgent,
  });

  final String igneous;
  final String? cfClearance;
  final String? cfDuid;
  final String? userAgent;
}

/// 用 WebView 打开 exhentai.org，让它自己完成
/// exhentai -> forums.e-hentai.org/remoteapi.php -> exhentai/?poni= 的握手，
/// 期间如遇 Cloudflare 验证由用户在网页内完成，成功后取回新的 igneous。
class WebExVerifyView extends StatefulWidget {
  const WebExVerifyView({super.key});

  @override
  State<WebExVerifyView> createState() => _WebExVerifyViewState();
}

class _WebExVerifyViewState extends State<WebExVerifyView> {
  static const String _forumsUrl = 'https://forums.e-hentai.org';
  static const Duration _cookieLifetime = Duration(days: 365);

  final CookieManager _cookieManager = CookieManager.instance();
  final UserController _userController = Get.find();

  late final Future<void> _prepared = _prepareCookies();

  InAppWebViewController? _webViewController;
  String? _userAgent;
  bool _finished = false;
  bool _mysteryNotified = false;

  WebUri get _exUri => WebUri(EHConst.EX_BASE_URL);

  /// 写入登录 cookie，并清掉 WebView 里旧的 igneous，强制里站重新握手
  Future<void> _prepareCookies() async {
    final user = _userController.user.value;
    final Map<String, String?> loginCookies = <String, String?>{
      'ipb_member_id': user.memberId,
      'ipb_pass_hash': user.passHash,
    };
    final int expiresDate = DateTime.now()
        .add(_cookieLifetime)
        .millisecondsSinceEpoch;

    try {
      await _cookieManager.deleteCookie(
        url: _exUri,
        name: 'igneous',
        domain: '.${EHConst.EX_BASE_HOST}',
      );
      await _cookieManager.deleteCookie(url: _exUri, name: 'igneous');

      for (final MapEntry<String, String?> entry in loginCookies.entries) {
        final String? value = entry.value;
        if (value == null || value.isEmpty) {
          continue;
        }
        await _cookieManager.setCookie(
          url: WebUri(EHConst.EH_BASE_URL),
          name: entry.key,
          value: value,
          domain: '.${EHConst.EH_BASE_HOST}',
          expiresDate: expiresDate,
          isSecure: true,
        );
        await _cookieManager.setCookie(
          url: _exUri,
          name: entry.key,
          value: value,
          domain: '.${EHConst.EX_BASE_HOST}',
          expiresDate: expiresDate,
          isSecure: true,
        );
      }
    } catch (e, stack) {
      logger.e('prepare ex verify cookies error: $e\n$stack');
    }
  }

  Future<String?> _readUserAgent(InAppWebViewController controller) async {
    try {
      final dynamic value = await controller.evaluateJavascript(
        source: 'navigator.userAgent',
      );
      final String? ua = value?.toString().trim().replaceAll(
        RegExp(r'^"|"$'),
        '',
      );
      return (ua == null || ua.isEmpty) ? null : ua;
    } catch (e, stack) {
      logger.e('getUserAgent error: $e\n$stack');
      return null;
    }
  }

  String? _cookieValue(List<Cookie> cookies, String name) {
    for (final Cookie cookie in cookies) {
      if (cookie.name == name) {
        final String? value = cookie.value?.toString();
        if (value != null && value.isNotEmpty) {
          return value;
        }
      }
    }
    return null;
  }

  Future<void> _checkExCookies(WebUri? url) async {
    if (_finished || url == null || url.host != EHConst.EX_BASE_HOST) {
      return;
    }

    final List<Cookie> exCookies = await _cookieManager.getCookies(url: _exUri);
    final String? igneous = _cookieValue(exCookies, 'igneous');
    final String igneousState = igneous == null
        ? 'none'
        : (igneous == 'mystery' ? 'mystery' : 'ok');
    logger.d('ex verify loaded ${url.path}, igneous: $igneousState');

    if (igneous == null || !mounted) {
      return;
    }

    if (igneous == 'mystery') {
      if (!_mysteryNotified) {
        _mysteryNotified = true;
        showToast(L10n.of(context).ex_igneous_mystery);
      }
      return;
    }

    _finished = true;
    final List<Cookie> forumsCookies = await _cookieManager.getCookies(
      url: WebUri(_forumsUrl),
    );
    _userAgent ??= _webViewController == null
        ? null
        : await _readUserAgent(_webViewController!);
    if (!mounted) {
      return;
    }

    Get.back<ExVerifyResult>(
      result: ExVerifyResult(
        igneous: igneous,
        cfClearance: _cookieValue(forumsCookies, 'cf_clearance'),
        cfDuid: _cookieValue(forumsCookies, 'cf_duid'),
        userAgent: _userAgent,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final L10n l10n = L10n.of(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(l10n.web_verify_ex),
        transitionBetweenRoutes: false,
        trailing: CupertinoButton(
          padding: EdgeInsets.zero,
          onPressed: () =>
              _webViewController?.loadUrl(urlRequest: URLRequest(url: _exUri)),
          child: const Icon(CupertinoIcons.refresh),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child: Text(
                l10n.web_verify_ex_tip,
                style: TextStyle(
                  fontSize: 13,
                  color: CupertinoDynamicColor.resolve(
                    CupertinoColors.secondaryLabel,
                    context,
                  ),
                ),
              ),
            ),
            Expanded(
              child: FutureBuilder<void>(
                future: _prepared,
                builder: (BuildContext context, AsyncSnapshot<void> snapshot) {
                  if (snapshot.connectionState != ConnectionState.done) {
                    return const Center(child: CupertinoActivityIndicator());
                  }
                  return InAppWebView(
                    initialUrlRequest: URLRequest(url: _exUri),
                    initialSettings: InAppWebViewSettings(
                      mediaPlaybackRequiresUserGesture: false,
                      allowsInlineMediaPlayback: true,
                    ),
                    onWebViewCreated:
                        (InAppWebViewController controller) async {
                          _webViewController = controller;
                          // 与 cf_clearance 绑定的是 WebView 的真实 UA
                          _userAgent = await _readUserAgent(controller);
                        },
                    onLoadStop: (
                      InAppWebViewController controller,
                      WebUri? url,
                    ) => _checkExCookies(url),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
