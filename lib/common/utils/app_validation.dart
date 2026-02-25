class AppValidation {
  static String? validateEmptyText(String? fieldName, String? value) {
    if (value == null || value.isEmpty) {
      return '$fieldName est obligatoire';
    }

    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return "Mot de passe est obligatoire";
    }

    if (value.length < 6) {
      return "Le mot de passe doit comporter au moins 6 caractères";
    }

    if (!value.contains(RegExp(r'[A-Z]'))) {
      return "Le mot de passe doit contenir au moins un majuscule";
    }

    if (!value.contains(RegExp(r'[0-9]'))) {
      return 'Le mot de passe doit contenir au moins un chiffre.';
    }

    return null;
  }

  static String? checkPassword(String? value, String password) {
    if (value != password) {
      return "Mot de passe n'est pas identique";
    }

    if (value == null || value.isEmpty) {
      return "Confirmer votre mot de passe";
    }

    return null;
  }
}
