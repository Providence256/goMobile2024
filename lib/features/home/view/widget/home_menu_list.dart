import 'package:go_mobile/common/utils/app_image_string.dart';

class HomeMenuList {
  final List<dynamic> menuList = [
    {
      "title": "Bannière",
      "icon": AppImageString.appBanner,
      "routerName": "/banner",
    },
    {
      "title": "Marques",
      "icon": AppImageString.appBrand,
      "routerName": "/brand",
    },
    {
      "title": "Categories",
      "icon": AppImageString.appCategories,
      "routerName": "/categorie",
    },
    {
      "title": "Articles",
      "icon": AppImageString.appProduct,
      "routerName": "/produits",
    },
    {
      "title": "Commandes",
      "icon": AppImageString.appOrders,
      "routerName": "/commandes",
    },
    {
      "title": "Utilisateurs",
      "icon": AppImageString.appUsers,
      "routerName": "/users",
    }
  ];
}
