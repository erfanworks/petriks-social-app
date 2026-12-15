import 'dart:ui';

import 'package:core_kit/core_kit.dart'
    hide Responsive, ResponsiveDouble, CkScreenUtilExtension;
import 'package:petriks_flutter_app/config/api/api_end_point.dart';
import 'package:petriks_flutter_app/config/core_kit/corekit_config/appbar_config.dart';
import 'package:petriks_flutter_app/config/core_kit/corekit_config/auth_config.dart';
import 'package:petriks_flutter_app/config/core_kit/corekit_config/input_config.dart';
import 'package:petriks_flutter_app/config/core_kit/corekit_config/list_loader_config.dart';
import 'package:petriks_flutter_app/config/core_kit/corekit_config/password_obscure_icon_config.dart';
import 'package:petriks_flutter_app/config/core_kit/corekit_config/permission_config.dart';
import 'package:petriks_flutter_app/config/core_kit/corekit_config/snackbar_config.dart';
import 'package:petriks_flutter_app/config/core_kit/corekit_config/transport_config.dart';
import 'package:petriks_flutter_app/features/auth/model/profile_model.dart';

CkAuth<ProfileModel> ckAuth = CkAuth();

class AppCoreKitConfig extends CoreKitConfig
    with
        AuthConfig,
        AppbarConfig,
        InputConfig,
        SnackBarConfig,
        ListLoaderConfig,
        PermissionConfig,
        PasswordObscureIconConfig,
        TransportConfig {
  /// Keep original Petriks ScreenUtil design size for layout parity.
  @override
  Size get designSize => const Size(375, 812);

  @override
  String get imageBaseUrl => ApiEndPoint.domain;

  /// Custom splash screen handles timing — disable CoreKit splash delay.
  @override
  int get splashDelayMs => 0;

  @override
  Future<void> Function()? get onInit => () async {};
}
