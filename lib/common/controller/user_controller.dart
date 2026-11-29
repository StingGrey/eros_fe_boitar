import 'package:eros_fe/common/controller/base_controller.dart';
import 'package:eros_fe/common/global.dart';
import 'package:eros_fe/common/service/ehsetting_service.dart';
import 'package:eros_fe/const/const.dart';
import 'package:eros_fe/extension.dart';
import 'package:eros_fe/generated/l10n.dart';
import 'package:eros_fe/models/index.dart';
import 'package:eros_fe/network/api.dart';
import 'package:eros_fe/pages/tab/controller/favorite/favorite_tabbar_controller.dart';
import 'package:eros_fe/utils/logger.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:get/get.dart';
import 'package:webview_cookie_manager_plus/webview_cookie_manager_plus.dart';

/// 规范化用户输入的 igneous，支持直接粘贴 `igneous=xxx`；无效时返回 null
String? normalizeIgneous(String input) {
  String value = input.trim();
  final match = RegExp(r'igneous\s*[=:]\s*([^\s;&,]+)').firstMatch(value);
  if (match != null) {
    value = match.group(1)!;
  }
  value = value.replaceAll(RegExp(r'[\s;]'), '');
  if (value.isEmpty || value == 'mystery') {
    return null;
  }
  return value;
}

class UserController extends ProfileController {
  bool get isLogin =>
      (user.value.memberId?.isNotEmpty ?? false) &&
      (user.value.passHash?.isNotEmpty ?? false);

  // bool get isLogin => user.value.username?.isNotEmpty ?? false;

  Rx<User> user = kDefUser.obs;

  final EhSettingService _ehSettingService = Get.find();

  void _logOut() {
    user(kDefUser);
    final WebviewCookieManager cookieManager = WebviewCookieManager();
    cookieManager.clearCookies();
  }

  @override
  void onInit() {
    super.onInit();
    user(Global.profile.user);
    // logger.d('${user.toJson()}');
    everProfile<User>(
      user,
      (User value) {
        Global.profile = Global.profile.copyWith(user: value);
        if (Get.isRegistered<FavoriteTabBarController>()) {
          logger.d('everProfile User  => update FavoriteTabBarController');
          Get.find<FavoriteTabBarController>().onInit();
          Get.find<FavoriteTabBarController>().update();
        }
      },
    );
  }

  Future<void> showLogOutDialog(BuildContext context) async {
    return showCupertinoDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (BuildContext context) {
        return CupertinoAlertDialog(
          title: Text('Logout'),
          actions: <Widget>[
            CupertinoDialogAction(
              child: Text(L10n.of(context).cancel),
              onPressed: () {
                Get.back();
              },
            ),
            CupertinoDialogAction(
              child: Text(L10n.of(context).ok),
              onPressed: () async {
                (await Api.cookieJar).deleteAll();
                // userController.user(User());
                _logOut();
                _ehSettingService.isSiteEx.value = false;
                Get.back();
              },
            ),
          ],
        );
      },
    );
  }

  /// 手动设置 igneous，返回是否有效
  bool setIgneous(String input) {
    final igneous = normalizeIgneous(input);
    if (igneous == null) {
      return false;
    }
    user(user.value.copyWith(igneous: igneous.oN));
    update();
    return true;
  }

  Future<void> removeIgneous() async {
    user(user.value.copyWith(igneous: ''.oN));
    final cookieJar = await Api.cookieJar;
    final uri = Uri.parse(Api.getBaseUrl());
    final cookies = await cookieJar.loadForRequest(uri);
    cookies.removeWhere((element) {
      return element.name == 'igneous';
    });
    logger.d('removeIgneous: $cookies');
    await cookieJar.deleteAll();
    await cookieJar.saveFromResponse(uri, cookies);
  }
}
