import 'package:iconsax_flutter/iconsax_flutter.dart';

class ProfileMenuList {
  final List<dynamic> profileList = [
    {
      "title": "Notifications",
      "icon": Iconsax.notification_copy,
      "routerName": "/notifications",
    },
    {
      "title": "Changer le Mot de Passe",
      "icon": Iconsax.lock_copy,
      "routerName": "/change_password",
    },
    {
      "title": "Modifier le Profile",
      "icon": Iconsax.user_edit_copy,
      "routerName": "/change_profile",
    },
    {
      "title": "Se Déconnecter",
      "icon": Iconsax.logout_copy,
      "routerName": "/logout",
    },
  ];
}
