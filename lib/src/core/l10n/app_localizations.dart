/// Classe pour les traductions françaises de l'application
class AppLocalizations {
  // Titre de l'application
  static const String appName = 'ColorView';
  
  // Écran de bienvenue
  static const String welcomeTitle = 'Bienvenue sur ColorView';
  static const String signUpButton = "S'inscrire";
  static const String signInButton = 'Se connecter';
  
  // Écran d'inscription
  static const String signUpTitle = 'Créer un compte';
  static const String emailLabel = 'Adresse e-mail';
  static const String emailHint = 'exemple@email.com';
  static const String passwordLabel = 'Mot de passe';
  static const String passwordHint = 'Entrez votre mot de passe';
  static const String confirmPasswordLabel = 'Confirmer le mot de passe';
  static const String confirmPasswordHint = 'Confirmez votre mot de passe';
  static const String fullNameLabel = 'Nom complet';
  static const String fullNameHint = 'Entrez votre nom complet';
  static const String signUpActionButton = "S'inscrire";
  static const String alreadyHaveAccount = 'Vous avez déjà un compte ?';
  static const String signInLink = 'Se connecter';
  
  // Écran de connexion
  static const String signInTitle = 'Se connecter';
  static const String signInActionButton = 'Se connecter';
  static const String forgotPassword = 'Mot de passe oublié ?';
  static const String noAccount = "Vous n'avez pas de compte ?";
  static const String signUpLink = "S'inscrire";
  
  // Messages d'erreur
  static const String errorEmptyEmail = "L'adresse e-mail est requise";
  static const String errorInvalidEmail = "L'adresse e-mail n'est pas valide";
  static const String errorEmptyPassword = 'Le mot de passe est requis';
  static const String errorPasswordTooShort = 'Le mot de passe doit contenir au moins 6 caractères';
  static const String errorPasswordsDoNotMatch = 'Les mots de passe ne correspondent pas';
  static const String errorEmptyName = 'Le nom complet est requis';
  static const String errorSignInFailed = 'Échec de la connexion. Vérifiez vos identifiants.';
  static const String errorSignUpFailed = "Échec de l'inscription. Veuillez réessayer.";
  
  // Messages de succès
  static const String successSignUp = 'Compte créé avec succès !';
  static const String successSignIn = 'Connexion réussie !';
  
  // Messages généraux
  static const String loading = 'Chargement...';
  static const String cancel = 'Annuler';
  static const String ok = 'OK';
  static const String yes = 'Oui';
  static const String no = 'Non';
  static const String save = 'Enregistrer';
  static const String delete = 'Supprimer';
  static const String edit = 'Modifier';
  static const String close = 'Fermer';
  
  // Accessibilité
  static const String logoSemanticLabel = 'Logo ColorView';
  static const String passwordVisibilityToggle = 'Afficher/Masquer le mot de passe';
}
