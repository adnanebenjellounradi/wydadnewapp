// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for French (`fr`).
class AppLocalizationsFr extends AppLocalizations {
  AppLocalizationsFr([String locale = 'fr']) : super(locale);

  @override
  String get editProfileTitle => 'Modifier le profil';

  @override
  String get firstNameLabel => 'Prénom';

  @override
  String get alreadyscannedinotherdevice => 'Sur un autre téléphone';

  @override
  String get firstNameRequired => 'Le prénom est requis';

  @override
  String get firstNameLettersOnly => 'Le prénom ne doit contenir que des lettres';

  @override
  String get firstNameMinLength => 'Le prénom doit contenir au moins 2 caractères';

  @override
  String get lastNameLabel => 'Nom';

  @override
  String get lastNameRequired => 'Le nom est requis';

  @override
  String get lastNameLettersOnly => 'Le nom ne doit contenir que des lettres';

  @override
  String get lastNameMinLength => 'Le nom doit contenir au moins 2 caractères';

  @override
  String get emailLabel => 'Email';

  @override
  String get phoneLabel => 'Téléphone';

  @override
  String get phoneRequired => 'Le numéro de téléphone est requis';

  @override
  String get phoneInvalid => 'Le numéro doit commencer par 6 ou 7 et contenir 9 chiffres';

  @override
  String get phoneHint => '6 12 34 56 78';

  @override
  String get cinLabel => 'CIN';

  @override
  String get cinMinLength => '5 caractères minimum';

  @override
  String get currentPasswordLabel => 'Mot de passe actuel';

  @override
  String get currentPasswordRequired => 'Le mot de passe actuel est requis pour changer le mot de passe';

  @override
  String get newPasswordLabel => 'Nouveau mot de passe';

  @override
  String get passwordMinLength => 'Le mot de passe doit contenir au moins 6 caractères';

  @override
  String get passwordRequirements => 'Le mot de passe doit contenir au moins une lettre minuscule, une majuscule et un chiffre';

  @override
  String get cancel => 'Annuler';

  @override
  String get save => 'Enregistrer';

  @override
  String get deleteAccount => 'Supprimer le compte';

  @override
  String get errorLoadingProfile => 'Erreur lors du chargement du profil';

  @override
  String get profileUpdatedSuccess => 'Profil mis à jour avec succès';

  @override
  String get updateProfileFailed => 'Échec de la mise à jour du profil';

  @override
  String get errorUpdatingProfile => 'Erreur lors de la mise à jour du profil';

  @override
  String get emailCannotBeChanged => 'L\'email ne peut pas être modifié. Contactez le support pour toute modification de l\'adresse email.';

  @override
  String get emailCannotBeChangedShort => 'L\'email ne peut pas être modifié';

  @override
  String get lightMode => 'Mode clair';

  @override
  String get darkMode => 'Mode sombre';

  @override
  String get french => 'Français';

  @override
  String get arabic => 'عربي';

  @override
  String get english => 'English';

  @override
  String get logout => 'Déconnexion';

  @override
  String enterYour(String label) {
    return 'Entrez votre $label';
  }

  @override
  String get allCategories => 'Toutes les catégories';

  @override
  String get allSizes => 'Toutes les tailles';

  @override
  String get seeMyOrders => 'Voir mes commandes';

  @override
  String get store => 'Boutique';

  @override
  String get storeTitle => 'BOUTIQUE';

  @override
  String get outOfStock => 'Épuisé';

  @override
  String get addToCart => 'Ajouter au panier';

  @override
  String get viewCart => 'Voir le panier';

  @override
  String get noProductsFound => 'Aucun produit trouvé';

  @override
  String get productAddedToCart => 'Produit ajouté au panier';

  @override
  String get orderSummary => 'Récapitulatif de la commande';

  @override
  String get verifyItemsBeforeContinuing => 'Vérifiez les articles sélectionnés avant de continuer :';

  @override
  String get cartIsEmpty => 'Votre panier est vide';

  @override
  String get size => 'Taille';

  @override
  String get sizeLabel => 'Taille :';

  @override
  String get quantity => 'Quantité';

  @override
  String get productsTotal => 'Total produits';

  @override
  String get modify => 'Modifier';

  @override
  String get continueText => 'Continuer';

  @override
  String get deliveryInformation => 'Informations de livraison';

  @override
  String get fullNameHint => 'Votre nom complet';

  @override
  String get fullAddress => 'Adresse complète';

  @override
  String get addressHint => 'N° Rue, Ville, Code postal...';

  @override
  String get deliveryType => 'Type de livraison';

  @override
  String get casablanca => 'Casablanca';

  @override
  String get otherCities => 'Autres villes';

  @override
  String get productsSubtotal => 'Sous-total produits';

  @override
  String get deliveryFee => 'Frais de livraison';

  @override
  String get total => 'Total';

  @override
  String get back => 'Retour';

  @override
  String get finalOrderSummary => 'Résumé final de la commande';

  @override
  String get orderedItems => 'Articles commandés';

  @override
  String get verifyOrderInfo => 'Vérifiez bien toutes les informations avant de confirmer votre commande.';

  @override
  String get pay => 'Payer';

  @override
  String get orderConfirmed => 'Commande confirmée !';

  @override
  String get orderSuccessMessage => 'Votre commande a été passée avec succès. Vous recevrez un appel pour confirmer la livraison.';

  @override
  String get close => 'Fermer';

  @override
  String get error => 'Erreur';

  @override
  String get ok => 'OK';

  @override
  String get unavailableProducts => 'Produits indisponibles';

  @override
  String get loginRequired => 'Connexion requise';

  @override
  String get loginToAccess => 'Connectez-vous pour accéder à cette fonctionnalité.';

  @override
  String get login => 'Connexion';

  @override
  String get noAccountSignUp => 'Pas encore de compte ? S\'inscrire';

  @override
  String get productDetails => 'Détails du produit';

  @override
  String get description => 'Description';

  @override
  String get availableSizes => 'Tailles disponibles';

  @override
  String get fullNameRequired => 'Nom complet *';

  @override
  String get fullNameLettersOnly => 'Le nom complet ne doit contenir que des lettres';

  @override
  String get fullNameMinLength => 'Le nom complet doit contenir au moins 2 caractères';

  @override
  String get addressRequired => 'L\'adresse de livraison est requise';

  @override
  String get addressMinLength => 'L\'adresse doit être plus détaillée (au moins 10 caractères)';

  @override
  String get errorLoadingProductDetails => 'Erreur lors du chargement des détails du produit';

  @override
  String get confirmDelete => 'Confirmer la suppression';

  @override
  String get confirmRemoveProduct => 'Voulez-vous vraiment retirer ce produit du panier ?';

  @override
  String get delete => 'Supprimer';

  @override
  String get productImage => 'Image du produit';

  @override
  String get totalAmount => 'Montant total';

  @override
  String get fees => 'Frais';

  @override
  String get delivery => 'Livraison';

  @override
  String get selectSize => 'Choisir la taille';

  @override
  String get selectQuantity => 'Choisir la quantité';

  @override
  String get price => 'Prix';

  @override
  String get subtotal => 'Sous-total';

  @override
  String get orderNumber => 'Numéro de commande';

  @override
  String get orderDate => 'Date de commande';

  @override
  String get orderStatus => 'Statut de la commande';

  @override
  String get paymentMethod => 'Moyen de paiement';

  @override
  String get paymentStatus => 'Statut du paiement';

  @override
  String get trackOrder => 'Suivre ma commande';

  @override
  String get contactSupport => 'Contactez le support si vous pensez qu\'il s\'agit d\'une erreur.';

  @override
  String get termsAndConditions => 'Conditions générales';

  @override
  String get privacyPolicy => 'Politique de confidentialité';

  @override
  String get aboutUs => 'À propos de nous';

  @override
  String get contactUs => 'Contactez-nous';

  @override
  String get faq => 'FAQ';

  @override
  String get help => 'Aide';

  @override
  String get settings => 'Paramètres';

  @override
  String get notifications => 'Notifications';

  @override
  String get language => 'Langue';

  @override
  String get theme => 'Thème';

  @override
  String get version => 'Version';

  @override
  String get rateApp => 'Évaluer l\'application';

  @override
  String get shareApp => 'Partager l\'application';

  @override
  String get followUs => 'Suivez-nous';

  @override
  String get search => 'Rechercher';

  @override
  String get filter => 'Filtrer';

  @override
  String get sort => 'Trier';

  @override
  String get apply => 'Appliquer';

  @override
  String get reset => 'Réinitialiser';

  @override
  String get loading => 'Chargement...';

  @override
  String get noData => 'Aucune donnée';

  @override
  String get retry => 'Réessayer';

  @override
  String get success => 'Succès';

  @override
  String get warning => 'Attention';

  @override
  String get info => 'Information';

  @override
  String get confirm => 'Confirmer';

  @override
  String get yes => 'Oui';

  @override
  String get no => 'Non';

  @override
  String get next => 'Suivant';

  @override
  String get previous => 'Précédent';

  @override
  String get done => 'Terminé';

  @override
  String get submit => 'Envoyer';

  @override
  String get update => 'Mettre à jour';

  @override
  String get create => 'Créer';

  @override
  String get edit => 'Modifier';

  @override
  String get add => 'Ajouter';

  @override
  String get remove => 'Retirer';

  @override
  String get saveChanges => 'Enregistrer les modifications';

  @override
  String get discardChanges => 'Annuler les modifications';

  @override
  String get confirmDeleteAccount => 'Êtes-vous sûr de vouloir supprimer votre compte ? Cette action est irréversible.';

  @override
  String get deleteAccountWarning => 'Attention : La suppression de votre compte entraînera la perte définitive de toutes vos données.';

  @override
  String get accountDeletedSuccess => 'Compte supprimé avec succès';

  @override
  String get accountDeletionFailed => 'Échec de la suppression du compte';

  @override
  String get sessionExpired => 'Session expirée, veuillez vous reconnecter';

  @override
  String get networkError => 'Erreur réseau, vérifiez votre connexion internet';

  @override
  String get serverError => 'Erreur serveur';

  @override
  String get unauthorized => 'Non autorisé, veuillez vous connecter';

  @override
  String get forbidden => 'Vous n\'avez pas la permission d\'accéder à cette ressource';

  @override
  String get notFound => 'Ressource non trouvée';

  @override
  String get validationError => 'Erreur de validation';

  @override
  String get uploadImage => 'Télécharger une image';

  @override
  String get takePhoto => 'Prendre une photo';

  @override
  String get chooseFromGallery => 'Choisir dans la galerie';

  @override
  String get cameraPermissionRequired => 'Permission caméra requise';

  @override
  String get galleryPermissionRequired => 'Permission galerie requise';

  @override
  String get home => 'Accueil';

  @override
  String get events => 'Événements';

  @override
  String get profile => 'Profil';

  @override
  String get comingSoon => 'Bientôt disponible';

  @override
  String get shopUnderMaintenance => 'La boutique est actuellement en maintenance.';

  @override
  String get upcoming => 'À venir';

  @override
  String get past => 'Passés';

  @override
  String get all => 'Tous';

  @override
  String get noEventsAvailable => 'Aucun évènement disponible !';

  @override
  String get closedOn => 'Clôturé le';

  @override
  String get startsOn => 'Débute le';

  @override
  String get closed => 'Clôturé';

  @override
  String get buy => 'Acheter';

  @override
  String get vote => 'Voter';

  @override
  String get myTickets => 'Mes tickets';

  @override
  String get ticket => 'Ticket';

  @override
  String get maxPerOrder => 'Max par commande :';

  @override
  String get buyTickets => 'Acheter des tickets';

  @override
  String get eventNotFound => 'Événement non trouvé !';

  @override
  String get pleaseTryAgainLater => 'Veuillez réessayer plus tard';

  @override
  String get eventClosed => 'Événement clôturé';

  @override
  String get eventClosedMessage => 'Cet événement n\'accepte plus de nouvelles réservations.';

  @override
  String get availableTickets => 'Tickets disponibles';

  @override
  String get selectNumberOfTickets => 'Sélectionnez le nombre de tickets souhaités';

  @override
  String get proceedToPayment => 'Procéder au paiement';

  @override
  String get personalInformation => 'Informations personnelles';

  @override
  String get enterPersonalInfoToFinalizeOrder => 'Veuillez saisir vos informations pour finaliser votre commande';

  @override
  String get fullNameInvalid => 'Nom complet invalide (min. 4 lettres, au moins 2 mots, pas de chiffres)';

  @override
  String get cinRequired => 'Carte d\'identité nationale (CIN) *';

  @override
  String get cinHint => 'Ex: BK122456';

  @override
  String get cinInvalid => 'CIN invalide : doit commencer par 1-2 lettres, suivies d\'au moins 5 chiffres';

  @override
  String get orderNumberMissing => 'Erreur: numéro de commande manquant';

  @override
  String get orderCreationFailed => 'Échec de création de commande';

  @override
  String get orderCreationError => 'Erreur lors de la création de la commande';

  @override
  String get connectionError => 'Erreur de connexion. Veuillez réessayer.';

  @override
  String get categoryRestriction => 'Restriction de catégorie';

  @override
  String get categoryRestrictionMessage => 'Vous ne pouvez acheter qu\'une seule catégorie de billet. Veuillez remettre la quantité de votre billet précédent à 0 pour pouvoir ajouter celui-ci.';

  @override
  String get event => 'évènement';

  @override
  String get forgotPassword => 'Mot de passe oublié ?';

  @override
  String get enterEmailToReceiveCode => 'Entrez votre adresse email pour recevoir un code de réinitialisation.';

  @override
  String get sendCode => 'Envoyer le code';

  @override
  String get enterCodeAndNewPassword => 'Entrez le code reçu par email et votre nouveau mot de passe.';

  @override
  String get resetCode => 'Code de réinitialisation';

  @override
  String get newPassword => 'Nouveau mot de passe';

  @override
  String get confirmPassword => 'Confirmer mot de passe';

  @override
  String get resetPassword => 'Réinitialiser le mot de passe';

  @override
  String get changeEmail => 'Changer d\'email';

  @override
  String get resetCodeInfo => 'Le code de réinitialisation est valide pendant 1 heure. Assurez-vous de vérifier votre boîte de réception et vos spams.';

  @override
  String get emailRequired => 'L\'email est requis';

  @override
  String get invalidEmail => 'Veuillez entrer un email valide';

  @override
  String get resetCodeRequired => 'Le code de réinitialisation est requis';

  @override
  String get resetCodeLength => 'Le code doit contenir 6 chiffres';

  @override
  String get resetCodeDigitsOnly => 'Le code ne doit contenir que des chiffres';

  @override
  String get passwordRequired => 'Le mot de passe est requis';

  @override
  String get confirmPasswordRequired => 'La confirmation du mot de passe est requise';

  @override
  String get passwordsDoNotMatch => 'Les mots de passe ne correspondent pas';

  @override
  String get codeSentToEmail => 'Code envoyé à votre email';

  @override
  String get errorSendingCode => 'Erreur lors de l\'envoi du code';

  @override
  String get passwordResetSuccess => 'Mot de passe réinitialisé avec succès';

  @override
  String get errorResettingPassword => 'Erreur lors de la réinitialisation';

  @override
  String get email => 'email';

  @override
  String get order => 'Commande';

  @override
  String get tickets => 'Tickets';

  @override
  String get noOrdersFound => 'Aucune commande trouvée';

  @override
  String get noOrdersForThisEvent => 'Vous n\'avez pas encore passé de commande pour cet événement.';

  @override
  String get ordersFor => 'Commandes pour';

  @override
  String get myOrders => 'Mes Commandes';

  @override
  String get endedOn => 'Fini le';

  @override
  String get ticketPlural => 'ticket(s)';

  @override
  String get forYou => 'Pour vous';

  @override
  String get transfer => 'Transférer';

  @override
  String get transferPending => 'Transfert en attente';

  @override
  String get transferAccepted => 'Transfert accepté';

  @override
  String get transferRejected => 'Transfert rejeté';

  @override
  String get transferred => 'Transféré';

  @override
  String get registerTitle => 'Inscription';

  @override
  String get emailAddress => 'Adresse email';

  @override
  String get firstName => 'Prénom';

  @override
  String get lastName => 'Nom';

  @override
  String get password => 'Mot de passe';

  @override
  String get registerButton => 'S\'INSCRIRE';

  @override
  String get registrationError => 'Erreur d\'inscription';

  @override
  String get registrationSuccess => 'Inscription réussie !';

  @override
  String get verifyEmailMessage => 'Veuillez vérifier votre email pour activer votre compte avant de vous connecter.';

  @override
  String get registrationErrorGeneric => 'Une erreur s\'est produite lors de l\'inscription.';

  @override
  String get internetConnectionError => 'Problème de connexion internet. Vérifiez votre connexion.';

  @override
  String get loginToAccount => 'Connectez-vous à votre compte';

  @override
  String get loginButton => 'SE CONNECTER';

  @override
  String get guestAccess => 'ACCÉDER À L\'ACCUEIL';

  @override
  String get noAccount => 'Vous n\'avez pas de compte ? ';

  @override
  String get signUp => 'S\'inscrire';

  @override
  String get loginError => 'Erreur de connexion';

  @override
  String get loginSuccess => 'Connexion réussie !';

  @override
  String get invalidServerResponse => 'Réponse invalide du serveur';

  @override
  String get incorrectCredentials => 'Identifiants incorrects';

  @override
  String get details => 'DÉTAILS';

  @override
  String get cannotOpenWebsite => 'Impossible d\'ouvrir le site web';

  @override
  String get productNotFound => 'Produit non trouvé';

  @override
  String get failedToLoadProductDetails => 'Échec du chargement des détails du produit';

  @override
  String get noDescriptionAvailable => 'Aucune description disponible';

  @override
  String get categories => 'Catégories';

  @override
  String get manOfTheMatch => 'HOMME DU MATCH';

  @override
  String get voteManOfTheMatch => 'VOTE HOMME DU MATCH';

  @override
  String get errorLoadingData => 'Erreur lors du chargement des données';

  @override
  String get failedToLoadEventDetails => 'Échec du chargement des détails de l\'événement';

  @override
  String get failedToLoadPlayers => 'Échec du chargement des joueurs';

  @override
  String get loginRequiredToVote => 'Vous devez être connecté pour voter';

  @override
  String get failedToSubmitVote => 'Échec de l\'envoi du vote';

  @override
  String get errorSubmittingVote => 'Erreur lors de l\'envoi du vote';

  @override
  String get alreadyVotedForEvent => 'Vous avez déjà soumis un vote pour cet événement';

  @override
  String get alreadySelectedPlayer => 'Vous avez déjà sélectionné un joueur';

  @override
  String get confirmVote => 'Confirmer votre vote';

  @override
  String get voteFor => 'Voulez-vous voter pour';

  @override
  String get voteConfirmationMessage => 'En confirmant, votre vote sera immédiatement soumis et ne pourra pas être modifié.';

  @override
  String get confirmAndSubmit => 'Confirmer et Soumettre';

  @override
  String get addCommentOptional => 'Ajouter un commentaire (optionnel)';

  @override
  String get yourComment => 'Votre commentaire...';

  @override
  String get skip => 'Passer';

  @override
  String get votedForPlayer => 'Voté';

  @override
  String get voted => 'Voté';

  @override
  String get thankYouForVote => 'Merci pour votre vote !';

  @override
  String get youVotedFor => 'Vous avez voté pour';

  @override
  String get unknown => 'Inconnu';

  @override
  String get unknownPlayer => 'Joueur inconnu';

  @override
  String get nationality => 'Nationalité';

  @override
  String get age => 'Âge';

  @override
  String get notAvailable => 'N/A';

  @override
  String get yearsOld => 'ans';

  @override
  String get votes => 'votes';

  @override
  String get loginToVote => 'Connectez-vous pour voter';

  @override
  String get eventFinishedVotesClosed => 'Événement terminé - Les votes sont clos';

  @override
  String get alreadyVotedForEventMessage => 'Vous avez déjà soumis un vote pour cet événement. Merci pour votre participation !';

  @override
  String get onlyOneVoteAllowed => 'Vous ne pouvez voter que pour un seul joueur.';

  @override
  String get substitutes => 'Remplaçants';

  @override
  String get players => 'joueurs';

  @override
  String get number => 'N°';

  @override
  String get youVoted => 'Vous avez voté';

  @override
  String get seeSubstitutes => 'VOIR LES REMPLAÇANTS';

  @override
  String get alreadyVotedMessage => 'Vous avez déjà soumis un vote pour cet événement. Merci pour votre participation !';

  @override
  String get loginToVoteMessage => 'Connectez-vous pour voter pour votre joueur préféré';

  @override
  String get manOfTheMatchUnavailable => 'Homme du match indisponible';

  @override
  String get manOfTheMatchUnavailableMessage => 'Les données ne sont pas disponibles pour cet événement';

  @override
  String get infoTapPlayer => 'Tapez sur un joueur pour voir ses détails';

  @override
  String get infoVoteFavorite => 'Votez pour votre joueur favori (1 seul vote)';

  @override
  String get infoAddComment => 'Ajoutez un commentaire (optionnel)';

  @override
  String get infoTopThree => 'Les 3 meilleurs sont sur le podium';

  @override
  String get infoSingleVote => 'Vote unique et définitif';

  @override
  String get infoVotingOpen => 'Les votes sont ouverts jusqu\'à la fin du match';

  @override
  String get gotIt => 'Compris';

  @override
  String get ticketPendingAcceptance => 'Ticket en attente d\'acceptation';

  @override
  String get noTicketsAvailable => 'Aucun ticket disponible';

  @override
  String get transferInProgress => 'Transfert en cours...';

  @override
  String get transferredSuccessfullyTo => 'transféré(s) avec succès à';

  @override
  String get transferError => 'Erreur lors du transfert';

  @override
  String get enterRecipientEmail => 'Veuillez renseigner l\'adresse mail de la personne à qui vous souhaitez transférer vos tickets';

  @override
  String get emailExample => 'exemple@mail.com';

  @override
  String get enterValidEmail => 'Veuillez saisir un email valide.';

  @override
  String get userNotFound => 'Utilisateur non trouvé';

  @override
  String get userNotFoundMessage => 'Nous n\'avons pas trouvé l\'utilisateur';

  @override
  String get inviteQuestion => 'Voulez-vous l\'inviter ?';

  @override
  String get invite => 'Inviter';

  @override
  String get invitationSentSuccess => 'Invitation envoyée avec succès';

  @override
  String get invitationError => 'Erreur d\'invitation';

  @override
  String get confirmationSend => 'Confirmation d\'envoi';

  @override
  String get aboutToSend => 'Vous êtes sur le point d\'envoyer';

  @override
  String get irreversibleAction => 'Cette action est irréversible.';

  @override
  String get continueQuestion => 'Voulez-vous continuer ?';

  @override
  String get selected => 'Sélectionné';

  @override
  String get select => 'Sélectionner';

  @override
  String get transferTickets => 'TRANSFÉRER DES TICKETS';

  @override
  String get eventEnded => 'Évènement Terminé';

  @override
  String get qrCodeNotAuthorized => 'L\'accès par QR code n\'est pas autorisé pour cette catégorie de ticket';

  @override
  String get ticketAlreadyUsed => 'Ce ticket a déjà été validé à l\'entrée';

  @override
  String get ticketAlreadyTransferred => 'Ce ticket a déjà été transféré';

  @override
  String get usePhysicalTicket => 'Veuillez accéder avec votre ticket physique';

  @override
  String get qrCodeWillAppearBeforeMatch => 'Le QR Code de votre ticket s\'affichera peu avant le match';

  @override
  String get qrCodeNotAvailableForCategory => 'Le QR Code n\'est pas disponible pour cette catégorie de ticket';

  @override
  String get receivedTransferPending => 'Vous avez reçu un transfert de ticket. Veuillez accepter ou refuser.';

  @override
  String get ticketNotTransferable => 'Ticket non transférable';

  @override
  String get ticketStatus => 'Statut ticket';

  @override
  String get statusNotPrinted => 'Non imprimé';

  @override
  String get statusPrinted => 'Imprimé';

  @override
  String get statusTransferred => 'Transféré';

  @override
  String get statusUsed => 'Déjà utilisé';

  @override
  String get statusUnknown => 'Inconnu';

  @override
  String get eventStartsIn => 'L\'évènement démarre dans :';

  @override
  String get eventOngoing => 'Évènement en cours';

  @override
  String get invalidDate => 'Date invalide';

  @override
  String get days => 'jours';

  @override
  String get hours => 'h';

  @override
  String get min => 'min';

  @override
  String get sec => 's';

  @override
  String get at => 'à';

  @override
  String get gate => 'PORTE';

  @override
  String get access => 'ACCÈS';

  @override
  String get block => 'BLOC';

  @override
  String get seat => 'PLACE';

  @override
  String get category => 'Catégorie';

  @override
  String get used => 'USED';

  @override
  String get acceptTransfer => 'Accepter le transfert';

  @override
  String get rejectTransfer => 'Refuser le transfert';

  @override
  String get transferAcceptedSuccess => 'Transfert accepté avec succès';

  @override
  String get acceptTransferError => 'Erreur lors de l\'acceptation';

  @override
  String get rejectTransferError => 'Erreur lors du rejet';

  @override
  String get noTicketFound => 'Aucun ticket trouvé';

  @override
  String get loadingError => 'Erreur de chargement';

  @override
  String get transferredTicketWillAppearAfterAcceptance => 'Le ticket transféré n\'apparaîtra que lorsque le receveur l\'aura accepté';

  @override
  String get acceptingTransfer => 'Acceptation en cours...';

  @override
  String get rejectingTransfer => 'Rejet en cours...';

  @override
  String get accept => 'ACCEPTER';

  @override
  String get reject => 'REJETER';

  @override
  String get transferInformation => 'Informations de transfert';

  @override
  String get from => 'De';

  @override
  String get numberOfTickets => 'Nombre de tickets';

  @override
  String get unknownError => 'Erreur inconnue';

  @override
  String get transferRejectedSuccess => 'Transfert rejeté avec succès';

  @override
  String get pendingTransferReceived => 'Vous avez reçu un transfert en attente.';

  @override
  String get myTransfers => 'Mes transferts';

  @override
  String get loadingTransfers => 'Chargement de vos transferts...';

  @override
  String get userNotConnected => 'Utilisateur non connecté. Veuillez vous reconnecter.';

  @override
  String get unknownDate => 'Date inconnue';

  @override
  String get statusPending => 'En attente';

  @override
  String get statusAccepted => 'Accepté';

  @override
  String get statusRejected => 'Rejeté';

  @override
  String get noTransfersSent => 'Aucun transfert envoyé';

  @override
  String get noTransfersSentMessage => 'Les tickets que vous avez transférés apparaîtront ici';

  @override
  String get totalTransfers => 'Total des transferts';

  @override
  String get accepted => 'Acceptés';

  @override
  String get pending => 'En attente';

  @override
  String get rejected => 'Rejetés';

  @override
  String get recipient => 'Destinataire';

  @override
  String get winTickets => 'Gagner des tickets';

  @override
  String get noQuizAvailableToday => 'Aucun quiz disponible aujourd\'hui';

  @override
  String get unableToLoadQuizzes => 'Impossible de charger les quiz';

  @override
  String get alreadyParticipated => 'Vous avez déjà participé';

  @override
  String get alreadyParticipatedMessage => 'Vous avez déjà participé à ce quiz.';

  @override
  String get missingInformation => 'Informations manquantes';

  @override
  String get loginToSaveScore => 'Connectez-vous pour enregistrer votre score';

  @override
  String get yourScoreOf => 'Votre score est de';

  @override
  String get hasBeenSaved => 'a été enregistré';

  @override
  String get scoreNotSaved => 'Votre score n\'a pas été enregistré parce que vous avez déja joué';

  @override
  String get easy => 'Facile';

  @override
  String get medium => 'Moyen';

  @override
  String get hard => 'Difficile';

  @override
  String get expert => 'Expert';

  @override
  String get veryGood => 'Très bien';

  @override
  String get notBad => 'Pas mal';

  @override
  String get studyMore => 'Révisez davantage';

  @override
  String get keepGoing => 'Continuez vos efforts';

  @override
  String get winnersList => 'Liste des gagnants';

  @override
  String get youParticipatedInQuiz => 'Vous avez participé au quiz';

  @override
  String get ticketsWillBeTransferred => 'Nous transfererons automatiquement les tickets aux gagnants';

  @override
  String get questions => 'Questions';

  @override
  String get levels => 'Niveaux';

  @override
  String get minutes => 'Minutes';

  @override
  String get secondsPerQuestion => '20 sec par question';

  @override
  String get questionsToTestYourKnowledge => 'questions pour tester vos connaissances';

  @override
  String get sponsor => 'Sponsor';

  @override
  String get thisQuizIsSponsoredBy => 'Ce quiz est sponsorisé par';

  @override
  String get youHaveAlreadyParticipated => 'Vous avez déjà participé à ce quiz';

  @override
  String get startQuiz => 'Commencer le quiz';

  @override
  String get first => '1er';

  @override
  String get second => '2e';

  @override
  String get third => '3e';

  @override
  String get fourth => '4e';

  @override
  String get fifth => '5e';

  @override
  String get th => 'e';

  @override
  String get place => 'place';

  @override
  String get correctAnswer => 'Bonne réponse';

  @override
  String get wrongAnswer => 'Mauvaise réponse';

  @override
  String get results => 'RÉSULTATS';

  @override
  String get errorLoadingOrders => 'Erreur lors du chargement des commandes';

  @override
  String get failedToLoadOrderDetails => 'Échec du chargement des détails de la commande';

  @override
  String get orderDeletedSuccess => 'Commande supprimée avec succès';

  @override
  String get failedToDeleteOrder => 'Échec de la suppression de la commande';

  @override
  String get errorDeletingOrder => 'Erreur lors de la suppression de la commande';

  @override
  String get statusNotProcessed => 'Non traitée';

  @override
  String get statusProcessing => 'En cours de traitement';

  @override
  String get statusProcessed => 'Traitée';

  @override
  String get statusDelivered => 'Livrée';

  @override
  String get statusCancelled => 'Annulée';

  @override
  String get statusNotPaid => 'Non payé';

  @override
  String get statusPaid => 'Payé';

  @override
  String get errorLoadingOrderDetails => 'Erreur lors du chargement des détails de la commande';

  @override
  String get ordersWillAppearHere => 'Vos commandes apparaîtront ici';

  @override
  String get goToStore => 'Aller à la boutique';

  @override
  String get inProgress => 'En cours';

  @override
  String get delivered => 'Livrées';

  @override
  String get items => 'articles';

  @override
  String get viewDetails => 'Voir détails';

  @override
  String get orderDetails => 'Détails de la commande';

  @override
  String get createdOn => 'Créée le';

  @override
  String get paidOn => 'Payé le';

  @override
  String get noItemsFound => 'Aucun article trouvé';

  @override
  String get unknownProduct => 'Produit inconnu';

  @override
  String get unit => 'unité';

  @override
  String get payNow => 'Payer maintenant';

  @override
  String get whatWouldYouLikeToDo => 'Que souhaitez-vous faire ?';

  @override
  String get chooseAnOptionBelow => 'Choisissez une option ci-dessous';

  @override
  String get featureComingSoon => 'Cette fonctionnalité sera bientôt disponible.';

  @override
  String get news => 'Actualités';

  @override
  String get quiz => 'Quiz';

  @override
  String get loginToAccessQuiz => 'Vous devez être connecté pour accéder au quiz.';

  @override
  String get logoutConfirmation => 'Êtes-vous sûr de vouloir vous déconnecter ?';

  @override
  String get paymentSuccess => 'Paiement Réussi';

  @override
  String get paymentSuccessful => 'Paiement réussi !';

  @override
  String get amount => 'Montant';

  @override
  String get paymentType => 'Type de paiement';

  @override
  String get viewMyOrders => 'Voir mes commandes';

  @override
  String get continueShoppingMessage => 'Continuez votre expérience et visitez le store officiel du WAC';

  @override
  String get cmiPayment => 'Paiement Sécurisé';

  @override
  String get connectingToPaymentGateway => 'Connexion à la passerelle de paiement...';

  @override
  String get paymentAcceptedMessage => 'Votre paiement a été accepté avec succès.';

  @override
  String get visitStore => 'Visiter la Boutique';

  @override
  String get browserInitError => 'Erreur d\'initialisation du navigateur';

  @override
  String get browserNotInitialized => 'Navigateur non initialisé';

  @override
  String get unexpectedCmiResponse => 'Réponse inattendue de CMI';

  @override
  String get paymentLoadError => 'Erreur lors du chargement du paiement';

  @override
  String get initializingBrowser => 'Initialisation du navigateur...';

  @override
  String get paymentConfirmed => 'Paiement Confirmé !';

  @override
  String get paymentProcessedSuccess => 'Votre paiement a été traité avec succès';

  @override
  String get orderNumberTitle => 'Numéro de commande';

  @override
  String get orderIdTitle => 'ID de commande';

  @override
  String get amountTitle => 'Montant';

  @override
  String get paymentDate => 'Date de paiement';

  @override
  String get orderProcessedSuccess => 'Votre commande boutique a été traitée avec succès.';

  @override
  String get backToHome => 'Retour à l\'accueil';

  @override
  String get byPmg => 'Par PMG';

  @override
  String get ticketAlreadyScanned => 'Ticket déjà scanné';

  @override
  String get scannedFromOtherDevice => 'Ce ticket a été scanné depuis un autre appareil. veuillez vous connecter avec votre autre appareil';

  @override
  String get scanDate => 'Date de scan';

  @override
  String get scanDoor => 'Porte de scan';

  @override
  String get scanDevice => 'Appareil';

  @override
  String get otherDevice => 'Autre téléphone';

  @override
  String get unknownDoor => 'Porte inconnue';

  @override
  String get shareMyProfile => 'Partager mon profil';

  @override
  String get myProfile => 'Mon profil';

  @override
  String get scanToGetContact => 'Scannez ce code pour obtenir mes coordonnées';

  @override
  String get shareProfile => 'Partager';

  @override
  String shareProfileMessage(String email) {
    return 'Bonjour, pour me transférer des tickets, voici mon profil sur l\'application Wydad Ticketing : $email';
  }

  @override
  String get whatsappNotInstalled => 'WhatsApp n\'est pas installé sur votre appareil';

  @override
  String get user => 'Utilisateur';

  @override
  String get phone => 'Téléphone';

  @override
  String get scanQRCode => 'Scanner un QR code';

  @override
  String get positionQRCodeInFrame => 'Positionnez le QR code dans le cadre';

  @override
  String get invalidEmailFormat => 'Format d\'email invalide';

  @override
  String get userNotInOrganization => 'Cet utilisateur n\'appartient pas à votre organisation';

  @override
  String get errorCheckingEmail => 'Erreur lors de la vérification de l\'email';

  @override
  String get individualTicketInfo => 'Chaque ticket est strictement personnel. Toute personne accompagnée d\'un enfant doit obligatoirement lui acheter un ticket.';

  @override
  String get confirmTransfer => 'Confirmer le transfert';

  @override
  String get to => 'à';

  @override
  String get confirmTransferButton => 'Oui, transférer';

  @override
  String get confirmTransferQuestion => 'Voulez-vous vraiment effectuer ce transfert ?';

  @override
  String get day => 'jour';

  @override
  String get day_plural => 'jours';

  @override
  String get hour => 'heure';

  @override
  String get hour_plural => 'heures';

  @override
  String get minute => 'minute';

  @override
  String get minute_plural => 'minutes';

  @override
  String get justNow => 'à l\'instant';

  @override
  String get emailVerifiedSuccessfully => '✅ Email vérifié avec succès';

  @override
  String get selectForTransfer => 'Sélectionner pour transfert';

  @override
  String get scannedAtBarrier => 'Ticket Scanné au barrage';

  @override
  String get scannedAtDoor => 'Ticket Scanné à la porte';

  @override
  String get updateRequired => 'Mise à jour requise';

  @override
  String get updateRequiredMessage => 'Une nouvelle version de l\'application est disponible. Veuillez mettre à jour pour continuer.';

  @override
  String get updateNow => 'Mettre à jour';

  @override
  String get alreadyConnected => 'Vous êtes déjà connecté sur un autre appareil. ';

  @override
  String get alreadyConnectedMessage => 'Vous êtes déjà connecté sur un autre appareil.';

  @override
  String get disconnectInstructions => 'Pour vous reconnecter, redirigez vous sur le site Wydad.ticketing.ma, puis allez sur mon profil -> sécurité -> Me déconnecter de tout les appareils.';

  @override
  String get checkBackLater => 'Revenez plus tard';

  @override
  String get ongoing => 'En cours';

  @override
  String get cartTitle => 'Panier';

  @override
  String get sizeGuide => 'Guide des tailles';

  @override
  String get deliveryHomeMorocco => 'Livraison à domicile partout au Maroc';

  @override
  String get deliveryAndPayment => 'Livraison et paiement';

  @override
  String get deliveryAddress => 'Adresse de livraison';

  @override
  String get estimatedDelivery => 'Livraison estimée';

  @override
  String get payWith => 'Payer avec';

  @override
  String get balance => 'Solde';

  @override
  String get bankCard => 'Carte bancaire';

  @override
  String get totalInclDelivery => 'Total, livraison incluse';

  @override
  String get payOrder => 'Payer la commande';

  @override
  String get wydadAc => 'WYDAD AC';

  @override
  String get officialTicketing => 'BILLETTERIE OFFICIELLE';

  @override
  String get eventsTitle => 'ÉVÉNEMENTS';

  @override
  String get reserveSeats => 'Réservez vos places et votre abonnement';

  @override
  String get reserve => 'Réserver';

  @override
  String get wydadPay => 'WYDAD PAY';

  @override
  String get walletTagline => 'Alimentez, transférez, payez';

  @override
  String get activate => 'Activer';

  @override
  String get balanceLabel => 'Solde';

  @override
  String get ticketplace => 'TICKETPLACE';

  @override
  String get ticketplaceSub => 'Revente entre supporters';

  @override
  String get storeSub => 'Maillots et produits officiels';

  @override
  String get newsSub => 'Suivez les actualités du club';

  @override
  String get fanZone => 'FAN ZONE';

  @override
  String get fanZoneSub => 'Quiz, votes, homme du match';

  @override
  String get chooseStore => 'Choisir une boutique';

  @override
  String get chooseStoreSubtitle => 'Sélectionnez la boutique officielle Wydad AC';

  @override
  String get kappaSubtitle => 'Boutique officielle Kappa';

  @override
  String get wacBrand => 'WAC BRAND';

  @override
  String get wacBrandSubtitle => 'wacofficialbrand.com';

  @override
  String get ticketplaceLabel => 'Ticketplace';

  @override
  String get howToTopUpQuestion => 'Comment souhaitez-vous recharger votre compte ?';

  @override
  String currentBalanceFormat(String balance) {
    return 'Solde actuel : $balance MAD';
  }

  @override
  String get bankCardMethod => 'Carte bancaire';

  @override
  String get bankCardMethodSubtitle => 'Rechargez avec votre carte bancaire';

  @override
  String get bankTransferMethod => 'Virement bancaire';

  @override
  String get bankTransferMethodSubtitle => 'Rechargez par virement bancaire';

  @override
  String get cashAtAgency => 'Espèces en agence';

  @override
  String get cashAgencyMethodSubtitle => 'Rechargez dans une agence';

  @override
  String get topUpMyAccount => 'Recharger mon compte';

  @override
  String get bankTransferTitle => 'Virement bancaire';

  @override
  String get bankTransferDescription => 'Effectuez un virement vers votre compte Wydad Pay.';

  @override
  String get ribCopied => 'RIB copié';

  @override
  String get copyRib => 'Copier le RIB';

  @override
  String get share => 'Partager';

  @override
  String get shareComingSoon => 'Fonctionnalité de partage bientôt disponible';

  @override
  String get addBankAccount => 'Ajouter un compte bancaire';

  @override
  String get addBankAccountDescription => 'Ajoutez un compte bancaire à votre nom pour effectuer des opérations.';

  @override
  String get accountName => 'Nom du compte';

  @override
  String get accountNameHint => 'Ex. : Mon compte bancaire';

  @override
  String ribWithLength(String length) {
    return 'RIB ($length chiffres)';
  }

  @override
  String get ribHint => 'Saisissez votre RIB';

  @override
  String get associatedPhoneNumber => 'Numéro de téléphone associé';

  @override
  String get phoneNumberHint => 'Ex. : 0612345678';

  @override
  String get accountNameRequired => 'Nom du compte requis';

  @override
  String get ribMustContain24Digits => 'Le RIB doit contenir 24 chiffres';

  @override
  String get phoneNumberRequired => 'Numéro de téléphone requis';

  @override
  String get addFailed => 'Ajout échoué';

  @override
  String get saveBankAccount => 'Enregistrer ce compte';

  @override
  String get deleteAccountConfirmationTitle => 'Supprimer ce compte ?';

  @override
  String deleteAccountConfirmationMessage(String name) {
    return 'Voulez-vous vraiment supprimer le compte « $name » ?';
  }

  @override
  String get deleteFailed => 'Échec de la suppression';

  @override
  String get noBankAccount => 'Aucun compte bancaire enregistré';

  @override
  String get noBankAccountDescription => 'Ajoutez un compte à votre nom pour recevoir des virements et effectuer des retraits.';

  @override
  String get myBankAccounts => 'Mes comptes bancaires';

  @override
  String get defaultAccountName => 'Mon compte';

  @override
  String ribMaskedFormat(String rib) {
    return '•••• $rib';
  }

  @override
  String get myWalletRib => 'Mon RIB Wydad Pay';

  @override
  String get accountHolder => 'Titulaire du compte';

  @override
  String get defaultAccountHolder => 'Titulaire du compte';

  @override
  String get bank => 'Banque';

  @override
  String get defaultBank => 'Banque';

  @override
  String get transferInfo1 => 'Utilisez ce RIB pour effectuer un virement vers votre portefeuille Wydad Pay.';

  @override
  String get transferInfo2 => 'Vérifiez les informations bancaires avant de confirmer votre virement.';

  @override
  String get transferInfo3 => 'Le délai de réception dépend de votre établissement bancaire.';

  @override
  String get walletTransferInvalidPhone => 'Numéro de téléphone invalide';

  @override
  String get walletTransferMinimumAmount => 'Le montant minimum est de 10 MAD';

  @override
  String get walletTransferPinFourDigits => 'Le code PIN doit contenir 4 chiffres';

  @override
  String get walletTransferFailed => 'Le transfert a échoué. Veuillez réessayer.';

  @override
  String get walletTransferSuccess => 'Transfert effectué avec succès';

  @override
  String get walletTransferTitle => 'Transfert d\'argent';

  @override
  String get walletTransferRecipientQuestion => 'À qui souhaitez-vous envoyer de l\'argent ?';

  @override
  String get walletTransferRecipientWalletActive => 'Le bénéficiaire doit disposer d\'un compte Wydad Pay actif.';

  @override
  String get walletTransferPhoneNumber => 'Numéro de téléphone';

  @override
  String get walletTransferContinue => 'Continuer';

  @override
  String get walletTransferAmountToSend => 'Montant à envoyer';

  @override
  String get walletTransferOptionalMessage => 'Message facultatif';

  @override
  String get walletTransferNoteHint => 'Ajouter un message';

  @override
  String get walletTransferYouSend => 'Vous envoyez';

  @override
  String get walletTransferBeneficiary => 'Bénéficiaire';

  @override
  String get walletTransferMessage => 'Message';

  @override
  String get walletTransferEnterPin => 'Saisissez votre code PIN';

  @override
  String get walletTransferConfirm => 'Confirmer le transfert';

  @override
  String get walletTransferCreditSent => 'Votre transfert a bien été envoyé';

  @override
  String get walletTransferDate => 'Date';

  @override
  String get walletTransferPhone => 'Téléphone';

  @override
  String get walletTransferReference => 'Référence';

  @override
  String get walletTransferBackToWallet => 'Retour au portefeuille';

  @override
  String walletTransferToRecipient(String recipient) {
    return 'Transfert vers $recipient';
  }

  @override
  String get walletWithdrawMyWydadPayAccount => 'Mon compte Wydad Pay';

  @override
  String get walletWithdrawBankAccount => 'Compte bancaire';

  @override
  String get walletWithdrawNoBankAccount => 'Aucun compte bancaire enregistré';

  @override
  String get walletWithdrawPinFourDigits => 'Le code PIN doit contenir 4 chiffres';

  @override
  String get walletWithdrawMinimumAmount => 'Le montant minimum est de 50 MAD';

  @override
  String get walletWithdrawInsufficientBalance => 'Solde insuffisant';

  @override
  String get walletWithdrawTransferFailed => 'Le virement a échoué. Veuillez réessayer.';

  @override
  String get walletWithdrawDeleteAccountTitle => 'Supprimer ce compte bancaire ?';

  @override
  String walletWithdrawDeleteAccountMessage(String name) {
    return 'Voulez-vous vraiment supprimer le compte « $name » ?';
  }

  @override
  String get walletWithdrawCancel => 'Annuler';

  @override
  String get walletWithdrawDelete => 'Supprimer';

  @override
  String get walletWithdrawDeleteFailed => 'Échec de la suppression du compte';

  @override
  String get walletWithdrawBankTitle => 'Retrait vers un compte bancaire';

  @override
  String get walletWithdrawDestinationAccount => 'Compte de destination';

  @override
  String get walletWithdrawAddAnotherAccount => 'Ajouter un autre compte';

  @override
  String get walletWithdrawAmount => 'Montant à retirer';

  @override
  String walletWithdrawBalance(String amount) {
    return 'Solde : $amount MAD';
  }

  @override
  String get walletWithdrawEstimatedReception => 'Réception estimée';

  @override
  String get walletWithdrawEnterPin => 'Saisissez votre code PIN';

  @override
  String walletWithdrawButton(String amount) {
    return 'Retirer $amount MAD';
  }

  @override
  String get walletWithdrawInMyName => 'À mon nom';

  @override
  String walletWithdrawRib(String rib) {
    return 'RIB : $rib';
  }

  @override
  String get walletWithdrawDefault => 'Par défaut';

  @override
  String get walletWithdrawEmptyAccounts => 'Aucun compte bancaire disponible';

  @override
  String get walletWithdrawTransferSent => 'Votre demande de retrait a été envoyée';

  @override
  String walletWithdrawToAccount(String name) {
    return 'Vers le compte $name';
  }

  @override
  String get walletWithdrawStatus => 'Statut';

  @override
  String get walletWithdrawProcessing => 'En cours de traitement';

  @override
  String get walletWithdrawDate => 'Date';

  @override
  String get walletWithdrawEstimatedReceptionLabel => 'Délai de réception estimé';

  @override
  String get walletWithdrawEstimatedReceptionValue => 'Selon les délais de traitement bancaire';

  @override
  String get walletWithdrawBackToWallet => 'Retour au portefeuille';

  @override
  String get walletWithdrawCashTitle => 'Retrait en espèces';

  @override
  String get walletWithdrawAmountToWithdraw => 'Montant à retirer';

  @override
  String walletWithdrawCashBalance(String balance) {
    return 'Solde : $balance MAD';
  }

  @override
  String get walletWithdrawCashDescription => 'Retirez votre argent dans une agence Chaabi Cash, Damane Cash ou Tashilat.';

  @override
  String get walletWithdrawFailed => 'Le retrait a échoué. Veuillez réessayer.';

  @override
  String get walletWithdrawConnectionError => 'Erreur de connexion. Veuillez réessayer.';

  @override
  String get walletWithdrawAgencyInstructions => 'Présentez ce code et votre pièce d\'identité nationale au guichet pour récupérer votre argent.';

  @override
  String get walletWithdrawGetCode => 'Obtenir mon code de retrait';

  @override
  String get walletWithdrawCodeInstructions => 'Présentez ce code et votre pièce d\'identité nationale au guichet pour récupérer votre argent.';

  @override
  String get walletWithdrawCodeLabel => 'CODE DE RETRAIT';

  @override
  String get walletWithdrawAmountLabel => 'Montant';

  @override
  String get walletWithdrawBlockedAmountInfo => 'Le montant est réservé sur votre solde. Si vous ne le retirez pas avant son expiration, il sera recrédité sur votre portefeuille.';

  @override
  String get walletWithdrawBackToHome => 'Retour à l\'accueil';

  @override
  String get walletWithdrawChooseMethod => 'Choisissez votre méthode de retrait';

  @override
  String walletWithdrawAvailableBalance(String balance) {
    return 'Solde disponible : $balance MAD';
  }

  @override
  String get walletWithdrawBankSubtitle => 'Recevoir l\'argent sur votre compte bancaire';

  @override
  String get walletWithdrawCashAgency => 'Retrait en espèces';

  @override
  String get walletWithdrawCashSubtitle => 'Retirer l\'argent dans une agence partenaire';

  @override
  String get walletWithdrawTitle => 'Retirer de l\'argent';

  @override
  String get quizLoading => 'Chargement du quiz...';

  @override
  String quizQuestionProgress(String current, String total) {
    return 'Question $current sur $total';
  }

  @override
  String get quizOfTheDay => 'Quiz du jour';

  @override
  String quizQuestionsAboutClub(String count) {
    return '$count questions sur le club';
  }

  @override
  String quizQuestionsCount(String count) {
    return '$count questions';
  }

  @override
  String get quizRewards => 'Récompenses';

  @override
  String get quizQuestionsLabel => 'Questions';

  @override
  String get quizPerQuestion => 'Par question';

  @override
  String get quizDuration => 'Durée';

  @override
  String get quizSeconds => 'secondes';

  @override
  String quizMinutes(String count) {
    return '$count minutes';
  }

  @override
  String get quizCorrectAnswerLabel => 'Bonne réponse';

  @override
  String get quizYourAnswerLabel => 'Votre réponse';

  @override
  String get quizAnswerQuickly => 'Répondez rapidement !';

  @override
  String get quizGoodAnswers => 'Bonnes réponses';

  @override
  String quizPoints(String points) {
    return '$points points';
  }

  @override
  String get quizParticipatingInDraw => 'Vous participez au tirage au sort';

  @override
  String get quizDefaultReward => 'Récompense du quiz';

  @override
  String get quizBackHome => 'Retour à l\'accueil';

  @override
  String quizScoreSaved(String score, String total) {
    return 'Votre score de $score/$total a été enregistré';
  }

  @override
  String get quizTomorrowAt => 'Prochain quiz demain à';

  @override
  String quizCorrectAnswerExplanation(String answer) {
    return 'La bonne réponse est : $answer';
  }

  @override
  String get myAccount => 'Mon compte';

  @override
  String get defaultAccountType => 'Compte';

  @override
  String get namePlaceholder => 'Nom complet';

  @override
  String get verified => 'Vérifié';

  @override
  String get accountType => 'Type de compte';

  @override
  String get accountLevel => 'Niveau du compte';

  @override
  String accountLevelWithValue(String level) {
    return 'Niveau $level';
  }

  @override
  String get accountLimit => 'Plafond';

  @override
  String get identityVerification => 'Vérification d\'identité';

  @override
  String get kycPhoneVerified => 'Téléphone vérifié';

  @override
  String get kycPersonalInfo => 'Informations personnelles';

  @override
  String get kycAddress => 'Adresse';

  @override
  String get kycCin => 'CIN';

  @override
  String get kycSelfie => 'Selfie';

  @override
  String get changePin => 'Changer le code PIN';

  @override
  String get logoutWalletSession => 'Se déconnecter du portefeuille';

  @override
  String get walletSessionClosed => 'Session du portefeuille fermée';

  @override
  String get addAccountInMyName => 'Ajouter un compte à mon nom';

  @override
  String get addAccountSubtitle => 'Ajoutez un compte bancaire à votre nom pour effectuer vos opérations en toute simplicité.';

  @override
  String get accountNameLabel => 'Nom du compte';

  @override
  String get ribLabel => 'RIB (numéro de compte bancaire)';

  @override
  String get useWalletPhone => 'Utiliser le numéro de téléphone du portefeuille';

  @override
  String get associatedPhoneLabel => 'Numéro de téléphone associé';

  @override
  String get phoneHintShort => '6 12 34 56 78';

  @override
  String get ribWarning => 'Vérifiez bien votre RIB avant l\'enregistrement. Il ne pourra plus être modifié par la suite.';

  @override
  String get saveThisAccount => 'Enregistrer ce compte';

  @override
  String get newBankAccount => 'Nouveau compte bancaire';

  @override
  String get ribMustBe24Digits => 'Le RIB doit contenir 24 chiffres';

  @override
  String get addBeneficiaryFailed => 'Échec de l\'ajout du compte';

  @override
  String get receivePayment => 'Recevoir un paiement';

  @override
  String get accountManagement => 'Gestion du compte';

  @override
  String get payBill => 'Payer une facture';

  @override
  String get payMerchant => 'Payer un commerçant';

  @override
  String get giftCards => 'Cartes cadeaux';

  @override
  String get myCards => 'Mes cartes';

  @override
  String get availableSection => 'Disponibles';

  @override
  String get soonSection => 'Bientôt disponibles';

  @override
  String get soonLabel => 'BIENTÔT';

  @override
  String comingSoonMessage(String label) {
    return '$label bientôt disponible';
  }

  @override
  String get allServices => 'Tous les services';

  @override
  String get mobileRecharge => 'Recharge mobile';

  @override
  String get topUp => 'Recharger';

  @override
  String get transferAction => 'Transférer';

  @override
  String get withdraw => 'Retirer';

  @override
  String get history => 'Historique';

  @override
  String get myWalletAccounts => 'Mes comptes portefeuille';

  @override
  String get eachAccountLinkedToPhone => 'Chaque compte est lié à un numéro de téléphone.';

  @override
  String get phoneMaskPlaceholder => '•••• •••• ••';

  @override
  String accountHolderBalance(String holder, String balance) {
    return '$holder · $balance MAD';
  }

  @override
  String get holder => 'Titulaire';

  @override
  String get balancePlaceholder => '—';

  @override
  String get accountAddSoon => 'L\'ajout d\'un autre compte sera bientôt disponible';

  @override
  String get addWalletAccount => 'Ajouter un compte portefeuille';

  @override
  String get historyTitle => 'Historique';

  @override
  String get today => 'Aujourd\'hui';

  @override
  String get filterRecharges => 'Recharges';

  @override
  String get filterSent => 'Envoyés';

  @override
  String get filterReceived => 'Reçus';

  @override
  String get filterCashOut => 'Retraits';

  @override
  String get noTransactions => 'Aucune transaction';

  @override
  String get levelLabel => 'Niveau';

  @override
  String get subscriptionComingSoonMessage => 'L\'abonnement Wydad Pay sera bientôt disponible. Restez à l\'écoute !';

  @override
  String get digitalWallet => 'PORTEFEUILLE NUMÉRIQUE';

  @override
  String get verifiedBadge => 'VÉRIFIÉ';

  @override
  String get availableBalanceLabel => 'Solde disponible';

  @override
  String get moreAction => 'Plus';

  @override
  String get latestOperations => 'Dernières opérations';

  @override
  String get seeAll => 'Voir tout';

  @override
  String get noOperation => 'Aucune opération';

  @override
  String get subscriptionLabel => 'ABONNEMENT';

  @override
  String get season2026_27 => 'Saison 2026/27';

  @override
  String get supporterNamePlaceholder => 'Nom du supporter';

  @override
  String get tribuneInfoPlaceholder => 'Tribune • Place';

  @override
  String get showQRAccess => 'Afficher l\'accès QR';

  @override
  String get nextMatch => 'Prochain match';

  @override
  String get resellMatch => 'Revendre le match';

  @override
  String get subscriptionDetails => 'Détails de l\'abonnement';

  @override
  String get renewSubscription => 'Renouveler l\'abonnement';

  @override
  String get amountToDeposit => 'Montant à déposer';

  @override
  String get cashAgencyDescription => 'Dépôt en espèces en agence';

  @override
  String get minAmount50 => 'Le montant minimum est de 50 MAD';

  @override
  String get operationFailedContactSupport => 'Opération échouée. Veuillez contacter le support.';

  @override
  String get connectionErrorRetry => 'Erreur de connexion. Veuillez réessayer.';

  @override
  String get cashAgencyInfo => 'Présentez ce code et votre pièce d\'identité dans une agence partenaire (Chaabi Cash, Damane Cash, Tashilat) pour finaliser le dépôt.';

  @override
  String get getMyDepositCode => 'Obtenir mon code de dépôt';

  @override
  String get presentCodeAndCin => 'Présentez ce code et votre pièce d\'identité nationale au guichet.';

  @override
  String get depositCodeLabel => 'CODE DE DÉPÔT';

  @override
  String get amountLabel => 'Montant';

  @override
  String get balanceWillBeCredited => 'Le montant sera crédité sur votre solde dès que le dépôt sera vérifié.';

  @override
  String get cardsLoadFailed => 'Échec du chargement des cartes';

  @override
  String get amountBetween50And1000 => 'Le montant doit être compris entre 50 et 1000 MAD';

  @override
  String get loadingCardsInProgress => 'Chargement des cartes...';

  @override
  String get noSavedCard => 'Aucune carte enregistrée';

  @override
  String get pleaseSelectCard => 'Veuillez sélectionner une carte';

  @override
  String get invalidCvv => 'CVV invalide';

  @override
  String get genericErrorContactSupport => 'Une erreur s\'est produite. Veuillez contacter le support.';

  @override
  String get paymentCancelledOrFailed => 'Paiement annulé ou échoué';

  @override
  String get updatingBalance => 'Mise à jour du solde...';

  @override
  String get rechargeAction => 'Recharger';

  @override
  String get topUpYourWalletAmount => 'Rechargez votre portefeuille';

  @override
  String get transactionLimitLevel1 => 'Plafond de transaction : 1000 MAD (Niveau 1)';

  @override
  String get totalToPay => 'Total à payer';

  @override
  String get loadingCards => 'Chargement des cartes...';

  @override
  String get retryLoadCards => 'Réessayer le chargement des cartes';

  @override
  String get noCardRefresh => 'Aucune carte. Appuyez pour actualiser';

  @override
  String get paymentCard => 'Carte de paiement';

  @override
  String selectCardToPay(String amount) {
    return 'Sélectionnez la carte pour payer $amount MAD';
  }

  @override
  String get noSavedCards => 'Aucune carte enregistrée';

  @override
  String get addCardFromProfile => 'Ajoutez une carte depuis votre profil';

  @override
  String get refresh => 'Actualiser';

  @override
  String get cardDefault => 'Carte';

  @override
  String get maskedPanPlaceholder => '•••• •••• •••• ••••';

  @override
  String get confirmationTitle => 'Confirmation du paiement';

  @override
  String get enterCvvPrompt => 'Entrez le CVV de votre carte';

  @override
  String get cvvHint => 'CVV';

  @override
  String get rechargeDone => 'Recharge effectuée !';

  @override
  String get rechargeSuccessMessage => 'Votre portefeuille a été rechargé avec succès.';

  @override
  String get rechargedAmount => 'Montant rechargé';

  @override
  String get newBalance => 'Nouveau solde';

  @override
  String get later => 'Plus tard';

  @override
  String get createYourAccount => 'Créez votre compte';

  @override
  String get registerSubtitle => 'Rejoignez la communauté Wydad et accédez à toutes les fonctionnalités';

  @override
  String get emailHint => 'votre@email.com';

  @override
  String get phoneVerificationNote => 'Un code de vérification sera envoyé à ce numéro';

  @override
  String get passwordLabel => 'Mot de passe';

  @override
  String get passwordMinHint => 'Minimum 6 caractères';

  @override
  String get passwordStrengthHint => 'Utilisez lettres, chiffres et symboles pour un mot de passe fort';

  @override
  String get confirmPasswordLabel => 'Confirmer le mot de passe';

  @override
  String get confirmPasswordHint => 'Retapez votre mot de passe';

  @override
  String get acceptTermsText => 'J\'accepte les conditions générales';

  @override
  String get acceptTermsRequired => 'Vous devez accepter les conditions générales';

  @override
  String get createMyAccount => 'Créer mon compte';

  @override
  String get alreadyRegistered => 'Déjà inscrit ? ';

  @override
  String get loginLink => 'Se connecter';

  @override
  String get welcomeBack => 'Bon retour';

  @override
  String get loginSubtitle => 'Connectez-vous pour accéder à vos tickets et votre portefeuille';

  @override
  String get passwordHintLogin => 'Entrez votre mot de passe';

  @override
  String get noAccountYet => 'Pas encore de compte ? ';

  @override
  String get createAccountLink => 'S\'inscrire';

  @override
  String get onboardingSlide1Title => 'Tous vos tickets au même endroit';

  @override
  String get onboardingSlide1Text => 'Achetez, transférez et gérez vos tickets des matchs du Wydad directement depuis l\'application.';

  @override
  String get onboardingSlide2Title => 'Wydad Pay, votre portefeuille numérique';

  @override
  String get onboardingSlide2Text => 'Rechargez, transférez et payez facilement avec votre portefeuille Wydad Pay sécurisé.';

  @override
  String get onboardingSlide3Title => 'Vivez l\'expérience Wydad';

  @override
  String get onboardingSlide3Text => 'Votez pour votre homme du match, jouez aux quiz et gagnez des prix exclusifs.';

  @override
  String get alreadyHaveAccount => 'J\'ai déjà un compte';

  @override
  String get continueWithoutAccount => 'Continuer sans compte';

  @override
  String get mockTicketplace => 'TICKETPLACE';

  @override
  String get mockResale => 'Revente entre supporters';

  @override
  String get mockFrom => 'Dès';

  @override
  String get mockFanZone => 'FAN ZONE';

  @override
  String get mockManOfMatch => 'Homme du match';

  @override
  String get mockLiveVote => 'VOTE EN DIRECT';

  @override
  String get mockTicket => 'TICKET';

  @override
  String get mockPremium => 'PREMIUM';

  @override
  String get mockStadium => 'Stade';

  @override
  String get mockGateSeat => 'Porte A · Place 24';

  @override
  String get mockSubscription => 'ABONNEMENT';

  @override
  String get mockSeason => 'Saison 2026/27';

  @override
  String get mockWydadPay => 'WYDAD PAY';

  @override
  String get mockAvailableBalance => 'Solde disponible';

  @override
  String get mockTopUp => 'Recharger';

  @override
  String get mockTransfer => 'Transférer';

  @override
  String get mockWithdraw => 'Retirer';

  @override
  String get mockMore => 'Plus';

  @override
  String get mockMatchPlayer => 'Homme du match';

  @override
  String get mockLive => 'EN DIRECT';

  @override
  String get mockQuizOfDay => 'Quiz du jour';

  @override
  String get mockWinTickets => 'Gagnez des tickets';

  @override
  String get chooseCategory => 'Choisir une catégorie';

  @override
  String quantityRequestedExceedsStock(String requested, String available) {
    return 'Demandé : $requested, disponible : $available';
  }

  @override
  String get productUnavailable => 'Produit indisponible';

  @override
  String get maillotsOfficiel => 'MAILLOT OFFICIEL';

  @override
  String get visaMastercard3ds => 'Visa / Mastercard · 3D Secure';

  @override
  String get wydadPayLabel => 'Wydad Pay';

  @override
  String get stadiumName => 'Stade Mohammed V';

  @override
  String get transfersButton => 'Transferts';

  @override
  String get matchPlaceholder => 'Match';

  @override
  String pendingTransferLabel(String count) {
    return 'Transferts en attente ($count)';
  }

  @override
  String get senderPlaceholder => 'Supporter';

  @override
  String receivedTicketFrom(String name) {
    return 'Ticket reçu de $name';
  }

  @override
  String get inPendingLabel => 'En attente';

  @override
  String get transferAcceptInfo => 'Acceptez le transfert pour recevoir le ticket dans votre compte.';

  @override
  String get refuse => 'Refuser';

  @override
  String myOrdersSection(String count) {
    return 'Mes commandes ($count)';
  }

  @override
  String get paidLabel => 'Payé';

  @override
  String get receivedLabel => 'Reçu';

  @override
  String get transferredLabel => 'Transféré';

  @override
  String get walletLabel => 'Wydad Pay';

  @override
  String paidOnPayment(String date, String method) {
    return 'Payé le $date · via $method';
  }

  @override
  String get ticketFallback => 'Ticket';

  @override
  String get validLabel => 'Valide';

  @override
  String ticketNumberLabel(String number) {
    return 'N°$number';
  }

  @override
  String get billetterie => 'BILLETTERIE';

  @override
  String get maxPerAccount => 'max par compte';

  @override
  String get available => 'Disponible';

  @override
  String get soldOut => 'Épuisé';

  @override
  String get fewSeatsLeft => 'Peu de places restantes';

  @override
  String get paymentMethodLabel => 'Moyen de paiement';

  @override
  String get insufficientBalance => 'Solde insuffisant';

  @override
  String get pinCodeLabel => 'Code PIN';

  @override
  String get pinCodeHint => 'Code PIN à 4 chiffres';

  @override
  String get cardBankLabel => 'Carte bancaire';

  @override
  String get payByCard => 'Payer en toute sécurité par carte';

  @override
  String get pinRequired => 'Veuillez saisir votre code PIN à 4 chiffres';

  @override
  String get genericErrorMsg => 'Une erreur s\'est produite. Veuillez réessayer.';

  @override
  String get processingTitle => 'Traitement du paiement...';

  @override
  String get processingSubtitle => 'Veuillez patienter un instant';

  @override
  String get paymentSuccessTitle => 'Paiement réussi';

  @override
  String get paymentSuccessMessage => 'Votre paiement a été traité avec succès.';

  @override
  String get backToEvents => 'Retour aux événements';

  @override
  String get myInfoSection => 'MES INFORMATIONS';

  @override
  String get passwordSection => 'MOT DE PASSE';

  @override
  String get supporterWac => 'Supporter du WAC';

  @override
  String get cinHintFull => 'Ex : BK123456';

  @override
  String get newPasswordHintMin => 'Minimum 8 caractères, 1 majuscule, 1 minuscule, 1 chiffre';

  @override
  String get inProgressSection => 'EN COURS';

  @override
  String get previousSection => 'PRÉCÉDENTES';

  @override
  String get myOrdersTitle => 'Mes commandes';

  @override
  String get orderLabel => 'Commande';

  @override
  String itemsCount(String count) {
    return '$count article(s)';
  }

  @override
  String get passedOn => 'Passée le';

  @override
  String get deliveryExpected => 'Livraison estimée';

  @override
  String get carrier => 'Transporteur';

  @override
  String get carrierName => 'Wydad Express';

  @override
  String get deliveredStatus => 'Livré';

  @override
  String get stepConfirmed => 'Confirmée';

  @override
  String get stepPrepared => 'Préparée';

  @override
  String get stepShipped => 'Expédiée';

  @override
  String get stepDelivered => 'Livrée';

  @override
  String get statusLabel => 'Statut';

  @override
  String get paymentLabel => 'Paiement';

  @override
  String get deliveryInfoSection => 'INFOS LIVRAISON';

  @override
  String get daysShort => 'j';

  @override
  String get hoursShort => 'h';

  @override
  String get transferTicketTitle => 'Transférer le ticket';

  @override
  String get transferTicketPrompt => 'Saisissez l\'email du destinataire';

  @override
  String get errorCustomerId => 'Erreur : ID client manquant';

  @override
  String get transferDone => 'Transfert effectué';

  @override
  String get categoryLabel => 'Catégorie';

  @override
  String get ticketDetailTitle => 'Détails du ticket';

  @override
  String get ticketStatusLabel => 'Statut du ticket';

  @override
  String get transferTicket => 'Transférer';

  @override
  String get wallet => 'Portefeuille';

  @override
  String get referenceLabel => 'Référence';

  @override
  String get maintenanceTitle => 'Maintenance en cours';

  @override
  String get maintenanceMessage => 'L\'application est actuellement en maintenance. Veuillez réessayer plus tard.';

  @override
  String get updateRequiredTitle => 'Mise à jour requise';

  @override
  String get updateOpenStore => 'Ouverture du store...';

  @override
  String get supportUnavailableTitle => 'Support indisponible';

  @override
  String get supportUnavailableMessage => 'Le service client n\'est pas disponible pour le moment. Veuillez réessayer plus tard.';

  @override
  String get transferTicketsButton => 'Transférer des billets';

  @override
  String get receivedTicketsSection => 'Billets reçus';

  @override
  String get receivedFrom => 'Reçu de';

  @override
  String get transferTicketsTitle => 'Transférer des billets';

  @override
  String get selectTicketsHint => 'Cochez les billets à envoyer, un par un ou toute une commande d\'un coup.';

  @override
  String get selectAll => 'Tout sélectionner';

  @override
  String get deselectAll => 'Tout désélectionner';

  @override
  String get unavailable => 'Indisponible';

  @override
  String get selectionLabel => 'Sélection';

  @override
  String get continueLabel => 'Continuer';

  @override
  String get selectAtLeastOneTicket => 'Sélectionnez au moins un billet';

  @override
  String get unselectableNotice => 'Les billets déjà transférés ou en revente ne peuvent pas être sélectionnés.';

  @override
  String get qrWillAppear => 'Le QR code s\'affichera 3 h avant le match';

  @override
  String get availableIn => 'Disponible dans';

  @override
  String get kickoffIn => 'Coup d\'envoi dans';

  @override
  String get matchStarted => 'Match commencé';

  @override
  String get presentCodeAtEntrance => 'Présentez ce code à l\'entrée. Luminosité augmentée automatiquement.';

  @override
  String get transferExplanation => 'Transfert gratuit à un proche. Une fois envoyé, il ne peut plus être annulé : seul le destinataire peut l\'accepter ou le refuser.';

  @override
  String get ticketsToTransfer => 'Billets à transférer';

  @override
  String get recipientEmail => 'E-mail du destinataire';

  @override
  String get or => 'ou';

  @override
  String get scanProfileQR => 'Scanner le QR code de son profil';

  @override
  String get youWillSend => 'Vous allez envoyer';

  @override
  String get irreversibleWarning => 'Action irréversible. Une fois envoyés, vous ne pourrez plus annuler ce transfert. Seul le destinataire pourra l\'accepter ou le refuser.';

  @override
  String get transferHistory => 'Historique des transferts';

  @override
  String get sent => 'Envoyés';

  @override
  String get received => 'Reçus';

  @override
  String get noTransfers => 'Aucun transfert';

  @override
  String get transferHistoryExplanation => 'Un transfert reste « en attente » tant que le destinataire n\'a pas répondu. Lui seul peut l\'accepter ou le refuser : un transfert envoyé ne peut pas être annulé. Une fois accepté, le billet est réémis à son nom et l\'ancien QR code n\'est plus valable. S\'il est refusé, le billet vous revient.';

  @override
  String get ticketSingularLower => 'billet';

  @override
  String get saleOpenLabel => 'VENTE OUVERTE';

  @override
  String get saleClosedLabel => 'VENTE FERMÉE';

  @override
  String get readMore => 'Lire l\'actu';

  @override
  String get allEvents => 'Tous les événements';

  @override
  String get allNews => 'Actualités';

  @override
  String get wpPhoneNumber => 'Numéro de téléphone';

  @override
  String get wpAll => 'Tout';

  @override
  String get wpCopy => 'Copier';

  @override
  String get wpShare => 'Partager';

  @override
  String get wpPinCode => 'Code PIN';

  @override
  String get wpEnterPinToValidate => 'Saisissez votre code PIN pour valider ';

  @override
  String get wpForgotPinQ => 'Code PIN oublié ?';

  @override
  String get wpErrServer => 'Le serveur ne répond pas. Réessayez.';

  @override
  String get wpErrNetwork => 'Connexion impossible. Vérifiez votre réseau.';

  @override
  String get wpErrLoad => 'Chargement impossible.';

  @override
  String get wpErrOperation => 'Opération impossible.';

  @override
  String get wpErrDelete => 'Suppression impossible.';

  @override
  String get wpErrCreate => 'La création du wallet a échoué.';

  @override
  String get wpErrOtp => 'Code invalide ou expiré.';

  @override
  String get wpErrSetPin => 'Le code PIN n’a pas pu être enregistré.';

  @override
  String get wpErrLogin => 'Connexion impossible.';

  @override
  String get wpErrSendCode => 'Le code n’a pas pu être envoyé.';

  @override
  String get wpErrResetPin => 'Le code PIN n’a pas pu être réinitialisé.';

  @override
  String get wpErrChangePin => 'Le code PIN n’a pas pu être modifié.';

  @override
  String get wpErrLogout => 'Déconnexion impossible.';

  @override
  String get wpErrClose => 'Le wallet ne peut pas être clôturé.';

  @override
  String get wpErrCardTopup => 'L’alimentation par carte a échoué.';

  @override
  String get wpErrReference => 'La référence n’a pas pu être générée.';

  @override
  String get wpErrRecipient => 'Destinataire introuvable.';

  @override
  String get wpErrNumberNotFound => 'Ce numéro n\'existe pas.';

  @override
  String get wpErrSend => 'L’envoi a échoué.';

  @override
  String get wpErrTransferImpossible => 'Virement impossible.';

  @override
  String get wpErrTransfer => 'Le virement a échoué.';

  @override
  String get wpErrWithdrawCode => 'Le code de retrait n’a pas pu être généré.';

  @override
  String get wpErrAddAccount => 'Le compte n’a pas pu être ajouté.';

  @override
  String get wpErrKyc => 'Vérification indisponible.';

  @override
  String get wpErrStatus => 'Statut indisponible.';

  @override
  String get wpErrUpgrade => 'La mise à niveau a échoué.';

  @override
  String get wpEnterAmount => 'Saisissez un montant.';

  @override
  String wpMinAmount(String tpMad) {
    return 'Montant minimum : $tpMad.';
  }

  @override
  String wpLimitPerOpLevel(String tpMad, String level) {
    return 'Plafond par opération : $tpMad (niveau $level).';
  }

  @override
  String wpInsufficientBalance(String tpMad) {
    return 'Solde insuffisant : vous avez $tpMad.';
  }

  @override
  String get wpOpResale => 'Revente Ticketplace';

  @override
  String get wpTickets => 'Billets';

  @override
  String get wpTopup => 'Recharge';

  @override
  String get wpSend => 'Envoi';

  @override
  String get wpReceived => 'Reçu';

  @override
  String get wpWithdrawToBank => 'Retrait vers ma banque';

  @override
  String get wpCashWithdrawal => 'Retrait en espèces';

  @override
  String get wpMobileTopup => 'Recharge mobile';

  @override
  String get wpWacTicketing => 'Billetterie WAC';

  @override
  String get wpWalletTopup => 'Recharge du wallet';

  @override
  String get wpBankTransfer => 'Virement bancaire';

  @override
  String get wpAgentCode => 'Code agent';

  @override
  String get wpPending => 'En cours';

  @override
  String get wpFailed => 'Échoué';

  @override
  String get wpResaleCredit => 'Crédit de revente';

  @override
  String get wpTicketPayment => 'Paiement billetterie';

  @override
  String get wpReception => 'Réception';

  @override
  String get wpWithdrawal => 'Retrait';

  @override
  String get wpToday => 'Aujourd’hui';

  @override
  String get wpYesterday => 'Hier';

  @override
  String wpPinWrongLeft(String left) {
    return 'Code PIN incorrect. $left essai(s) restant(s).';
  }

  @override
  String get wpPinWrong => 'Code PIN incorrect.';

  @override
  String get wpLockedLong => 'Votre wallet est temporairement bloqué après plusieurs codes erronés. Réinitialisez votre code PIN.';

  @override
  String get wpPinWillBeAsked => 'Votre code PIN vous sera demandé.';

  @override
  String get wpBackToWallet => 'Retour au Wallet';

  @override
  String get wpReceiptTitle => 'Reçu Wydad Pay';

  @override
  String get wpShareReceipt => 'Informer le destinataire';

  @override
  String get wpDownloadReceipt => 'Télécharger le reçu';

  @override
  String get wpCodesMismatch => 'Les deux codes ne correspondent pas. Recommencez.';

  @override
  String get wpPinReset => 'Code PIN réinitialisé.';

  @override
  String get wpForgotPin => 'Code PIN oublié';

  @override
  String get wpSmsCode => 'Code reçu par SMS';

  @override
  String wpEnterCodeSentTo(String wpMaskPhone) {
    return 'Saisissez le code à 6 chiffres envoyé au $wpMaskPhone.';
  }

  @override
  String wpEnterCodeSentToPretty(String wpPrettyPhone) {
    return 'Saisissez le code à 6 chiffres envoyé au $wpPrettyPhone.';
  }

  @override
  String get wpEnterSmsCode => 'Saisissez le code à 6 chiffres reçu par SMS.';

  @override
  String get wpResendCode => 'Renvoyer le code';

  @override
  String get wpContinue => 'Continuer';

  @override
  String get wpNewCodeCaps => 'NOUVEAU CODE';

  @override
  String get wpNewPin => 'Nouveau code PIN';

  @override
  String get wpConfirmCode => 'Confirmez le code';

  @override
  String get wpAvoidSimple => 'Évitez les suites simples comme 1234';

  @override
  String get wpEnterAgain => 'Saisissez-le une seconde fois';

  @override
  String get wpAvoidSame => 'Évitez 4 chiffres identiques (ex. 1111).';

  @override
  String get wpAvoidSequence => 'Évitez une suite de chiffres (ex. 1234).';

  @override
  String get wpWelcomeTitle => 'Bienvenue sur Wydad Pay';

  @override
  String get wpWelcomeText => 'Payez vos billets et le Store, recevez l’argent de vos reventes et envoyez du crédit à vos proches.';

  @override
  String get wpSignIn => 'Se connecter';

  @override
  String get wpHaveAccount => 'J’ai déjà un compte Wydad Pay';

  @override
  String get wpCreateAccount => 'Créer un compte';

  @override
  String get wpQuickSignup => 'Inscription rapide et gratuite en 1 minute';

  @override
  String get wpPerkPay => 'Paiement en un geste, validé par votre code PIN.';

  @override
  String get wpPerkResale => 'L’argent de vos reventes Ticketplace arrive sur votre solde.';

  @override
  String get wpMobileNumber => 'Numéro mobile';

  @override
  String get wpFirstName => 'Prénom';

  @override
  String get wpLastName => 'Nom';

  @override
  String get wpCinNumber => 'Numéro de CIN';

  @override
  String get wpCreateMyWallet => 'Créer mon Wydad Pay';

  @override
  String get wpStep1of4 => 'ÉTAPE 1 SUR 4';

  @override
  String get wpCreateYourWallet => 'Créer votre wallet';

  @override
  String get wpFillDetails => 'Renseignez vos coordonnées pour activer votre compte.';

  @override
  String get wpCinHint => 'Ex. : BK123456';

  @override
  String get wpPhoneIdNote => 'Ce numéro de téléphone devient l’identifiant de votre wallet : c’est sur ce numéro que vos proches vous envoient de l’argent.';

  @override
  String get wpContinueSignup => 'Continuer l’inscription';

  @override
  String get wpAlreadyRegistered => 'Déjà inscrit ? ';

  @override
  String get wpNewCodeSent => 'Un nouveau code a été envoyé.';

  @override
  String get wpStep2of4 => 'ÉTAPE 2 SUR 4';

  @override
  String get wpEditMyInfo => 'Modifier mes informations';

  @override
  String get wpVerify => 'Vérifier';

  @override
  String get wpReady => 'Votre Wydad Pay est prêt. Alimentez-le pour payer vos billets.';

  @override
  String get wpLastStep => 'DERNIÈRE ÉTAPE';

  @override
  String wpStepXof4(String confirm43) {
    return 'ÉTAPE $confirm43 SUR 4';
  }

  @override
  String get wpCreatePin => 'Créez votre code PIN';

  @override
  String get wpPinUsage => 'Il sera demandé pour valider vos opérations';

  @override
  String wpConnectedTo(String wpMaskPhone) {
    return 'Connecté au wallet $wpMaskPhone.';
  }

  @override
  String get wpLockedShort => 'Wallet temporairement bloqué. Utilisez « Code PIN oublié ? ».';

  @override
  String get wpVerificationCaps => 'VÉRIFICATION';

  @override
  String get wpYourPin => 'Votre code PIN';

  @override
  String wpEnterPinOf(String wpMaskPhone) {
    return 'Saisissez le code PIN de votre Wydad Pay $wpMaskPhone';
  }

  @override
  String get wpLoginTitle => 'Connexion à votre wallet';

  @override
  String get wpLoginSub => 'Saisissez le numéro de téléphone lié à votre Wydad Pay.';

  @override
  String get wpNoWalletYet => 'Pas encore de wallet ? ';

  @override
  String get wpTopUp => 'Alimenter';

  @override
  String get wpHowTopup => 'Comment souhaitez-vous alimenter votre Wydad Pay ?';

  @override
  String get wpBankCard => 'Carte bancaire';

  @override
  String get wpInstantCards => 'Immédiat · Visa, Mastercard';

  @override
  String get wpFromYourBank => 'Depuis votre banque, vers le RIB du wallet';

  @override
  String get wpCashAtAgency => 'Espèces en agence';

  @override
  String wpLimitAtLevel(String tpMad, String level) {
    return 'Plafond par opération : $tpMad au niveau $level.';
  }

  @override
  String wpAvailableBalanceX(String tpMad) {
    return 'Solde disponible : $tpMad';
  }

  @override
  String wpLimitPerOpLevel2(String tpMad, String level) {
    return 'Plafond par opération : $tpMad (niveau $level)';
  }

  @override
  String get wpByCard => 'Par carte bancaire';

  @override
  String get wpAmountToTopup => 'Montant à alimenter';

  @override
  String get wpPayWith => 'Payer avec';

  @override
  String get wpCards3ds => 'Visa, Mastercard · paiement sécurisé 3D Secure';

  @override
  String get wpCardNextStep => 'Saisissez votre carte ou choisissez une carte enregistrée à l’étape suivante.';

  @override
  String get wpPaymentCancelled => 'Le paiement a été annulé ou refusé par votre banque.';

  @override
  String wpCardEnding(String substring) {
    return 'Carte •••• $substring';
  }

  @override
  String get wpTopupDone => 'Recharge effectuée';

  @override
  String wpNewBalanceX(String tpMad) {
    return 'Nouveau solde : $tpMad';
  }

  @override
  String get wpDate => 'Date';

  @override
  String get wpMethod => 'Moyen';

  @override
  String get wpReference => 'Référence';

  @override
  String get wpFees => 'Frais';

  @override
  String get wpTotalToTopup => 'Total à alimenter';

  @override
  String get wpMyCards => 'Mes cartes';

  @override
  String wpExpiresOn(String ccardExpiryDate) {
    return 'Expire le $ccardExpiryDate';
  }

  @override
  String get wpNewCard => 'Nouvelle carte';

  @override
  String get wpEnterAnotherCard => 'Saisir une autre carte';

  @override
  String get wpCardNumber => 'Numéro de carte';

  @override
  String get wpExpiry => 'Expiration';

  @override
  String get wpSecure3ds => 'Paiement sécurisé 3D Secure · Visa · Mastercard';

  @override
  String get wpConfirmTopup => 'Confirmer et alimenter';

  @override
  String get wpEditAmount => 'Modifier le montant';

  @override
  String get wpPartnerInstitution => 'Établissement de paiement partenaire';

  @override
  String get wpByBankTransfer => 'Par virement bancaire';

  @override
  String get wpRibTopupText => 'Faites un virement depuis votre banque vers le RIB de votre wallet. Votre solde est crédité dès réception.';

  @override
  String get wpDelayByBank => 'Délai de réception selon votre banque.';

  @override
  String get wpTransferOwnName => 'Le virement doit venir d’un compte à votre nom.';

  @override
  String get wpNotifiedCredited => 'Vous êtes notifié dès que le montant est crédité.';

  @override
  String get wpMyWalletRibCaps => 'RIB DE MON WALLET';

  @override
  String get wpRibPending => 'RIB en cours d’attribution';

  @override
  String get wpRibCopied => 'RIB copié';

  @override
  String wpRibShare(String fullName, String wpPrettyRib) {
    return 'RIB de mon Wydad Pay ($fullName) : $wpPrettyRib';
  }

  @override
  String get wpPaymentRefCaps => 'RÉFÉRENCE DE PAIEMENT';

  @override
  String get wpShowRefPay => 'Présentez cette référence en agence et réglez ';

  @override
  String get wpInCash => ' en espèces.';

  @override
  String get wpValidUntil => 'Valable jusqu’au';

  @override
  String get wpAcceptedAgencies => 'Agences acceptées';

  @override
  String get wpAmountToPay => 'Montant à payer';

  @override
  String get wpCreditedOnAgencyPay => 'Votre solde est crédité dès le paiement en agence. Vous recevez une notification.';

  @override
  String get wpAmountToDeposit => 'Montant à déposer';

  @override
  String get wpDepositAtAgency => 'Déposez ce montant en espèces dans une agence ';

  @override
  String get wpWithRefYouGet => ', avec la référence que vous allez recevoir.';

  @override
  String get wpGetMyReference => 'Obtenir ma référence';

  @override
  String get wpOr => ' ou ';

  @override
  String get wpRefCopied => 'Référence copiée';

  @override
  String get wpTransferVerb => 'Transférer';

  @override
  String get wpWhoSendMoney => 'À qui voulez-vous envoyer de l’argent ?';

  @override
  String get wpByPhone => 'Par numéro de téléphone';

  @override
  String get wpInstantToWallet => 'Instantané, vers un autre Wydad Pay';

  @override
  String get wpByRib => 'Par RIB';

  @override
  String get wpTransferToBankAccount => 'Virement vers un compte bancaire';

  @override
  String get wpSendCredit => 'Envoyer du crédit';

  @override
  String get wpSendToWhom => 'À qui envoyer ?';

  @override
  String get wpRecipientActive => 'Le destinataire doit avoir un Wydad Pay actif.';

  @override
  String get wpRecent => 'Récents';

  @override
  String get wpConfirmSend => 'Confirmer l’envoi';

  @override
  String get wpYouSend => 'Vous envoyez';

  @override
  String get wpSendWarn => 'Un envoi confirmé ne peut pas être annulé. Vérifiez bien le destinataire.';

  @override
  String get wpRecipient => 'Destinataire';

  @override
  String get wpPhone => 'Téléphone';

  @override
  String get wpMessage => 'Message';

  @override
  String get wpFree => 'Gratuit';

  @override
  String get wpBalanceAfterSend => 'Solde après envoi';

  @override
  String get wpCreditSent => 'Crédit envoyé';

  @override
  String get wpNewBalance => 'Nouveau solde';

  @override
  String get wpNewRecipient => 'Nouveau destinataire';

  @override
  String get wpAmountToSend => 'Montant à envoyer';

  @override
  String get wpMessageOptional => 'Message (facultatif)';

  @override
  String get wpMessageHint => 'Ex. : ta place pour samedi';

  @override
  String get wpConfirmTransfer => 'Confirmer le virement';

  @override
  String get wpYouTransfer => 'Vous virez';

  @override
  String get wpTransferWarn => 'Vérifiez bien le nom et le RIB : un virement confirmé ne peut pas être annulé.';

  @override
  String get wpBeneficiary => 'Bénéficiaire';

  @override
  String get wpEstimatedReceipt => 'Réception estimée';

  @override
  String get wpDependsOnBank => 'Selon la banque';

  @override
  String get wpBalanceAfterTransfer => 'Solde après virement';

  @override
  String get wpTransferSent => 'Virement envoyé';

  @override
  String get wpStatus => 'Statut';

  @override
  String get wpProcessing => 'En cours de traitement';

  @override
  String get wpRibTransferTitle => 'Virement par RIB';

  @override
  String get wpBeneficiaryName => 'Nom du bénéficiaire';

  @override
  String get wpFullNameHint => 'Nom et prénom';

  @override
  String get wpRib24 => 'RIB (24 chiffres)';

  @override
  String wpDigitsOf24(String n) {
    return '$n chiffre(s) sur 24';
  }

  @override
  String wpDigitsOf24b(String length) {
    return '$length chiffre(s) sur 24';
  }

  @override
  String get wpEnter24Digits => 'Saisissez les 24 chiffres du RIB.';

  @override
  String get wpAmountToTransfer => 'Montant à virer';

  @override
  String get wpReviewTransfer => 'Vérifier le virement';

  @override
  String get wpWithdrawVerb => 'Retirer';

  @override
  String get wpAvailableBalanceColon => 'Solde disponible : ';

  @override
  String get wpToMyBankAccount => 'Vers mon compte bancaire';

  @override
  String get wpTransferToOwnAccount => 'Virement sur un compte à votre nom';

  @override
  String get wpCashAtAgent => 'En espèces chez un agent';

  @override
  String get wpAddOwnAccount => 'Ajouter un compte à mon nom';

  @override
  String get wpAccountHolder => 'Titulaire du compte';

  @override
  String get wpSaveAccount => 'Enregistrer le compte';

  @override
  String get wpConfirmWithdraw => 'Confirmer le retrait';

  @override
  String get wpYouWithdraw => 'Vous retirez';

  @override
  String wpWithdrawX(String tpMad) {
    return 'Retirer $tpMad';
  }

  @override
  String get wpTo => 'Vers';

  @override
  String get wpDependsOnYourBank => 'Selon votre banque';

  @override
  String get wpBalanceAfterWithdraw => 'Solde après retrait';

  @override
  String get wpWithdrawRequested => 'Retrait demandé';

  @override
  String get wpToYourBankAccount => 'vers votre compte bancaire';

  @override
  String get wpDestinationAccount => 'Compte de destination';

  @override
  String get wpDefaultCaps => 'PAR DÉFAUT';

  @override
  String get wpAddMyBankAccount => 'Ajouter mon compte bancaire';

  @override
  String get wpAddAnotherOwnAccount => 'Ajouter un autre compte à mon nom';

  @override
  String get wpAmountToWithdraw => 'Montant à retirer';

  @override
  String get wpGetMyCode => 'Obtenir mon code';

  @override
  String get wpAgencies => 'Agences';

  @override
  String get wpCodeValidity => 'Validité du code';

  @override
  String get wpWithdrawCodeCaps => 'CODE DE RETRAIT';

  @override
  String get wpShowCodeCin => 'Présentez ce code et votre CIN au guichet pour récupérer ';

  @override
  String get wpAmountBlocked => 'Montant bloqué';

  @override
  String get wpBlockedNote => 'Le montant est bloqué sur votre solde. Sans retrait avant l’expiration, il vous est rendu.';

  @override
  String get wpWithdrawAtAgency => 'Retirez vos espèces dans une agence ';

  @override
  String get wpWithCodeYouGet => ', avec le code que vous allez recevoir.';

  @override
  String get wpGetWithdrawCode => 'Obtenir mon code de retrait';

  @override
  String get wpCard => 'Carte';

  @override
  String get wpMyAccount => 'Mon compte';

  @override
  String get wpCompleted => 'Terminé';

  @override
  String get wpSwitchWalletQ => 'Changer de wallet ?';

  @override
  String get wpSwitchText1 => 'Vous allez être déconnecté du wallet ';

  @override
  String get wpSwitchText2 => '. Vous pourrez ensuite vous connecter à un autre compte avec son numéro et son code PIN.';

  @override
  String get wpSignOutAndSwitch => 'Me déconnecter et changer';

  @override
  String get wpCancel => 'Annuler';

  @override
  String get wpCloseWalletQ => 'Clôturer mon wallet ?';

  @override
  String get wpWithdrawFirst => 'Retirez d’abord votre solde (';

  @override
  String get wpCloseFinal => 'La clôture est définitive : votre compte et vos services de paiement seront désactivés.';

  @override
  String get wpWithdrawMyBalance => 'Retirer mon solde';

  @override
  String get wpClosePermanently => 'Clôturer définitivement';

  @override
  String get wpAccountManagement => 'Gestion de compte';

  @override
  String get wpMyWydadPay => 'Mon Wydad Pay';

  @override
  String get wpMyInfo => 'Mes informations';

  @override
  String get wpInfoFromCreation => 'Renseignées à la création du wallet.';

  @override
  String get wpLimitUpgrade => 'Mise à niveau du plafond';

  @override
  String get wpLimitUpgradeText => 'Passez de 1 000 MAD à 4 000 MAD ou 20 000 MAD grâce à la vérification biométrique de votre identité.';

  @override
  String get wpUpgradeVerb => 'Mettre à niveau';

  @override
  String wpLevelReviewCaps(String level) {
    return 'NIVEAU $level · VÉRIF. EN COURS';
  }

  @override
  String wpLevelCaps(String level) {
    return 'NIVEAU $level';
  }

  @override
  String get wpSecretPin => 'Code PIN secret';

  @override
  String get wpChangePinText => 'Modifiez votre code PIN à 4 chiffres, utilisé pour sécuriser et confirmer vos opérations.';

  @override
  String get wpChangePinBtn => 'Modifier le code PIN';

  @override
  String get wpPinChanged => 'Votre code PIN a été modifié.';

  @override
  String get wpSavedCards => 'Cartes enregistrées';

  @override
  String get wpSavedCardsText => 'Consultez et supprimez les cartes bancaires enregistrées pour vos recharges.';

  @override
  String get wpManageCards => 'Gérer mes cartes';

  @override
  String get wpSwitchWallet => 'Changer de wallet';

  @override
  String get wpSwitchWalletText => 'Déconnectez-vous de ce wallet pour vous connecter à un autre compte Wydad Pay.';

  @override
  String get wpWalletClosure => 'Clôture du wallet';

  @override
  String get wpWalletClosureText => 'Fermez définitivement votre compte Wydad Pay. Votre solde doit être retiré au préalable.';

  @override
  String get wpCloseMyWallet => 'Clôturer mon wallet';

  @override
  String get wpLevel1Req => 'Numéro de téléphone et CIN';

  @override
  String get wpLevel2Req => 'Vérification biométrique : CIN + selfie';

  @override
  String get wpLevel3Req => 'Vérification biométrique complète';

  @override
  String get wpKycLinkMissing => 'Le lien de vérification n’a pas été reçu. Réessayez.';

  @override
  String wpNowLevel(String target) {
    return 'Bravo ! Vous êtes maintenant au niveau $target.';
  }

  @override
  String get wpKycSent => 'Vérification envoyée. Nous vous notifions dès qu’elle est validée.';

  @override
  String get wpUpgrade => 'Mise à niveau';

  @override
  String get wpRaiseLimit => 'Augmentez votre plafond';

  @override
  String get wpLimitByLevel => 'Plafond par opération selon le niveau de vérification de votre identité.';

  @override
  String get wpCurrent => 'Actuel';

  @override
  String get wpPerOperation => 'par opération';

  @override
  String get wpDocsEncrypted => 'Vos documents sont chiffrés et servent uniquement à vérifier votre identité.';

  @override
  String get wpMaxLevel => 'Niveau maximum atteint';

  @override
  String get wpVerificationPending => 'Vérification en cours';

  @override
  String wpGoToLevel(String level1) {
    return 'Passer au niveau $level1';
  }

  @override
  String get wpIdVerification => 'Vérification d’identité';

  @override
  String get wpKycDone => 'J’ai terminé la vérification';

  @override
  String get wpPinDifferent => 'Choisissez un code différent de l’actuel.';

  @override
  String get wpLockedTooMany => 'Wallet bloqué après trop de tentatives. Réinitialisez votre code PIN.';

  @override
  String wpCurrentPinWrong(String remainingAttempts) {
    return 'Code PIN actuel incorrect. $remainingAttempts tentative(s) restante(s).';
  }

  @override
  String get wpEnter4DigitPin => 'Saisissez votre code PIN à 4 chiffres';

  @override
  String get wpCurrentPin => 'Code PIN actuel';

  @override
  String get wpChangeMyPin => 'Changer mon code PIN';

  @override
  String wpStepXof3(String step) {
    return 'ÉTAPE $step SUR 3';
  }

  @override
  String get wpDeleteCardQ => 'Supprimer cette carte ?';

  @override
  String wpCardWillBeRemoved(String cardschemeCarte, String cardmaskedPan) {
    return '$cardschemeCarte $cardmaskedPan ne sera plus proposée pour vos recharges.';
  }

  @override
  String wpCardWillBeRemoved2(String cardscheme, String cardmaskedPan) {
    return '$cardscheme $cardmaskedPan ne sera plus proposée pour vos recharges.';
  }

  @override
  String get wpDeleteCard => 'Supprimer la carte';

  @override
  String get wpCardDeleted => 'Carte supprimée.';

  @override
  String get wpSavedCardsSub => 'Cartes bancaires enregistrées pour vos recharges.';

  @override
  String get wpNoSavedCard => 'Aucune carte enregistrée';

  @override
  String get wpEnterCardNextTopup => 'Vous saisirez votre carte lors de votre prochaine recharge.';

  @override
  String wpExpiresOn2(String cardcardExpiryDate) {
    return 'Expire le $cardcardExpiryDate';
  }

  @override
  String get wpDelete => 'Supprimer';

  @override
  String get wpCardNotStored => 'Le numéro complet de la carte n’est jamais conservé dans l’app.';

  @override
  String get wpChoosePinToFinish => 'Choisissez votre code PIN pour terminer l’activation.';

  @override
  String get wpLatestOpsCaps => 'DERNIÈRES OPÉRATIONS';

  @override
  String get wpSeeAll => 'Tout voir ›';

  @override
  String get wpNoOperation => 'Aucune opération';

  @override
  String get wpTopupToStart => 'Alimentez votre wallet pour commencer.';

  @override
  String get wpAvailableBalanceCaps => 'SOLDE DISPONIBLE';

  @override
  String wpLevelLimit(String level, String tpMad) {
    return 'Niveau $level · plafond $tpMad ›';
  }

  @override
  String get wpMore => 'Plus';

  @override
  String get wpTopups => 'Recharges';

  @override
  String get wpSends => 'Envois';

  @override
  String get wpReceivedPl => 'Reçus';

  @override
  String get wpWithdrawals => 'Retraits';

  @override
  String get wpHistory => 'Historique';

  @override
  String get wpTotalInCaps => 'TOTAL ENTRÉES';

  @override
  String get wpTotalOutCaps => 'TOTAL SORTIES';

  @override
  String get wpNoOpOfType => 'Aucune opération de ce type pour le moment.';

  @override
  String get wpLabel => 'Libellé';

  @override
  String get wpDetail => 'Détail';

  @override
  String get wpResaleNote => 'Prix de vente moins les frais de revente (5 %). Le détail est dans « Mes annonces » de la Ticketplace.';

  @override
  String get wpTicketsNote => 'Vos billets sont dans « Mes billets » du match, depuis Événements.';

  @override
  String get wpReportProblem => 'Signaler un problème';

  @override
  String wpComplaintBody(String receipt) {
    return 'Réclamation Wydad Pay\n$receipt';
  }

  @override
  String get wpComplaint => 'Réclamation Wydad Pay';

  @override
  String get wpTransferInitiated => 'Virement initié';

  @override
  String get wpBankProcessing => 'En traitement par la banque';

  @override
  String get wpReceivedOnAccount => 'Reçu sur votre compte';

  @override
  String get wpCardTransferCash => 'Carte, virement ou espèces';

  @override
  String get wpToNumberOrRib => 'Vers un numéro ou un RIB';

  @override
  String get wpToBankOrAgent => 'Vers ma banque ou chez un agent';

  @override
  String get wpReceive => 'Recevoir';

  @override
  String get wpByPhoneOrRib => 'Par numéro de téléphone ou RIB';

  @override
  String get wpAllYourOps => 'Toutes vos opérations';

  @override
  String get wpLevelPinInfo => 'Niveau, code PIN, informations';

  @override
  String get wpPayBill => 'Payer une facture';

  @override
  String get wpPayMerchant => 'Payer un commerçant';

  @override
  String get wpGiftCards => 'Cartes-cadeaux';

  @override
  String get wpAllServices => 'Tous les services';

  @override
  String get wpReceivePayment => 'Recevoir un paiement';

  @override
  String get wpSoonCaps => 'BIENTÔT';

  @override
  String wpSoonAvailable(String s1) {
    return '$s1 : bientôt disponible dans votre Wallet.';
  }

  @override
  String get wpReceiveText => 'Pour vous payer, donnez à vos proches le numéro de téléphone lié à votre wallet ou son RIB.';

  @override
  String get wpMyNumber => 'Mon numéro';

  @override
  String get wpMyRib => 'Mon RIB';

  @override
  String get wpMyWalletNumberCaps => 'NUMÉRO DE MON WALLET';

  @override
  String get wpNumberCopied => 'Numéro copié';

  @override
  String wpSendMeMoney(String wpPrettyPhone) {
    return 'Envoie-moi de l’argent sur mon Wydad Pay : $wpPrettyPhone';
  }

  @override
  String get wpReceivePhoneNote => 'Instantané depuis un autre Wydad Pay : l’envoyeur choisit « Transférer › Par numéro de téléphone ».';

  @override
  String get wpReceiveRibNote => 'Depuis n’importe quelle banque, par virement. Délai selon la banque de l’envoyeur.';

  @override
  String get wpNotifiedMoneyArrives => 'Vous êtes notifié dès que l’argent arrive sur votre solde.';

  @override
  String wpOpsRange(String v, String v2, String total) {
    return 'Opérations $v à $v2 sur $total';
  }

  @override
  String wpCardWillBeRemoved3(String wpCard, String cardmaskedPan) {
    return '$wpCard $cardmaskedPan ne sera plus proposée pour vos recharges.';
  }

  @override
  String get wpOperation => 'Opération';

  @override
  String get wpLevel1 => 'Niveau 1';

  @override
  String get wpLevel2 => 'Niveau 2';

  @override
  String get wpLevel3 => 'Niveau 3';

  @override
  String get tpAll => 'Tout';

  @override
  String get tpFootball => 'Football';

  @override
  String get tpBasketball => 'Basketball';

  @override
  String get tpEvents => 'Événements';

  @override
  String get tpEventTypeCaps => 'TYPE D’ÉVÉNEMENT';

  @override
  String get tpTicketing => 'Billetterie';

  @override
  String get tpTickets => 'Billets';

  @override
  String get tpPrice => 'Prix';

  @override
  String get tpReview => 'Vérification';

  @override
  String get tpPinCode => 'Code PIN';

  @override
  String get tpEnterPinToPay => 'Saisissez votre code PIN pour payer ';

  @override
  String get tpWithWydadPay => ' avec Wydad Pay.';

  @override
  String get tpNothingDebited => 'Rien n’est débité avant validation.';

  @override
  String get tpRemoveOfferQ => 'Retirer l’offre ?';

  @override
  String get tpRemoveOfferText => 'Votre offre ne sera plus visible sur la Ticketplace. Vos billets redeviennent valables immédiatement et leur QR code s’affiche à nouveau.';

  @override
  String get tpRemoveOffer => 'Retirer l’offre';

  @override
  String get tpKeepOffer => 'Garder l’offre';

  @override
  String get tpRemoveOfferFailed => 'Impossible de retirer l’offre (déjà vendue ou réservée).';

  @override
  String get tpEnterValidAmount => 'Saisissez un montant valide.';

  @override
  String tpMinimumX(String tpMad) {
    return 'Minimum $tpMad.';
  }

  @override
  String tpMaximumX(String tpMad) {
    return 'Maximum $tpMad (2 × le prix payé).';
  }

  @override
  String get tpEditPrice => 'Modifier le prix';

  @override
  String tpBetweenXY(String tpMad, String tpMad2) {
    return 'entre $tpMad et $tpMad2';
  }

  @override
  String get tpServiceFee5 => 'Frais de service (5 %)';

  @override
  String get tpYouWillReceive => 'Vous recevrez';

  @override
  String get tpSavePrice => 'Enregistrer le prix';

  @override
  String get tpEditImpossible => 'Modification impossible : retirez l’offre puis remettez vos billets en vente.';

  @override
  String get tpEditFailed => 'Impossible de modifier l’offre.';

  @override
  String get tpRepublishFailed => 'L’offre a été retirée mais la republication a échoué.';

  @override
  String get tpResellTickets => 'Revendre des billets';

  @override
  String get tpNeedWalletTitle => 'Il vous faut un Wydad Pay pour revendre';

  @override
  String get tpNeedWalletText => 'L’argent de vos ventes est versé sur votre Wydad Pay. Vous n’en avez pas encore : créez-le, puis reprenez votre revente.';

  @override
  String get tpPaidOnSale => 'Versement dès la vente';

  @override
  String get tpPaidOnSaleText => 'Le montant est crédité dès qu’un supporter achète vos billets.';

  @override
  String get tpUsableEverywhere => 'Utilisable partout dans l’app';

  @override
  String get tpUsableEverywhereText => 'Billets, Store, recharge mobile, ou retrait vers votre banque.';

  @override
  String get tpPinSecured => 'Sécurisé par code PIN';

  @override
  String get tpPinSecuredText => 'Chaque opération sortante est validée par votre code.';

  @override
  String get tpOpensCreation => 'Ouvre la création du wallet, puis vous ramène ici.';

  @override
  String get tpLater => 'Plus tard';

  @override
  String get tpMatchesOnResale => 'Matchs en revente';

  @override
  String tpNMatches(String length) {
    return '$length match(s)';
  }

  @override
  String get tpNoMatchOnResale => 'Aucun match en revente pour le moment.';

  @override
  String get tpNoMatchTypeOnResale => 'Aucun match de ce type en revente pour le moment.';

  @override
  String get tpOfficialResale => 'Revente officielle';

  @override
  String get tpHeroTitle => 'Vous avez manqué la vente, pas le match !';

  @override
  String get tpHeroText => 'Des supporters revendent leurs billets, à prix encadré et en toute sécurité.';

  @override
  String get tpSeeOffersDown => 'Voir les offres ↓';

  @override
  String get tpMyListings => 'Mes annonces';

  @override
  String get tpCheckedTickets => 'Billets contrôlés';

  @override
  String get tpSecureTransfer => 'Transfert sécurisé';

  @override
  String get tpProtectedPayment => 'Paiement encadré';

  @override
  String get tpSeeOffers => 'Voir les offres';

  @override
  String tpResaleUntil(String close) {
    return 'Revente jusqu’au $close';
  }

  @override
  String get tpSupporter => 'Supporter';

  @override
  String get tpASupporter => 'un supporter';

  @override
  String get tpSortRecent => 'Plus récentes';

  @override
  String get tpSortPriceAsc => 'Prix croissant';

  @override
  String get tpSortPriceDesc => 'Prix décroissant';

  @override
  String get tpFilterSort => 'Filtrer et trier';

  @override
  String get tpSortByCaps => 'TRIER PAR';

  @override
  String get tpCategoryCaps => 'CATÉGORIE';

  @override
  String get tpAllFem => 'Toutes';

  @override
  String get tpTicketCountCaps => 'NOMBRE DE BILLETS';

  @override
  String get tpAllMasc => 'Tous';

  @override
  String get tpMaxBudgetCaps => 'BUDGET MAXIMUM (OFFRE ENTIÈRE)';

  @override
  String get tpNoLimit => 'Sans limite';

  @override
  String tpShowNOffers(String length) {
    return 'Afficher $length offre(s)';
  }

  @override
  String get tpReset => 'Réinitialiser';

  @override
  String get tpOfferDetails => 'Détails de l’offre';

  @override
  String get tpMatch => 'Match';

  @override
  String get tpCategory => 'Catégorie';

  @override
  String get tpAccess => 'Accès';

  @override
  String get tpTicketCount => 'Nombre de billets';

  @override
  String get tpSeller => 'Vendeur';

  @override
  String tpSellerVerified(String tpSupporter) {
    return '$tpSupporter · vérifié';
  }

  @override
  String get tpOfferPrice => 'Prix de l’offre';

  @override
  String get tpServiceFee7 => 'Frais de service (7 %)';

  @override
  String get tpTotalAmount => 'Montant total';

  @override
  String get tpWholeOfferNote => 'L’offre est achetée en entier. Les billets sont réémis à votre nom, ceux du vendeur sont désactivés.';

  @override
  String get tpBuy => 'Acheter';

  @override
  String tpResaleOpenUntil(String close) {
    return 'Revente ouverte jusqu’au $close';
  }

  @override
  String get tpNoOfferForMatch => 'Aucune offre pour ce match pour le moment.';

  @override
  String get tpNoOfferFilters => 'Aucune offre ne correspond à vos filtres.';

  @override
  String get tpResetFilters => 'Réinitialiser les filtres';

  @override
  String get tpFilters => 'Filtres';

  @override
  String tpNOffers(String count) {
    return '$count offres';
  }

  @override
  String tpNOffer(String count) {
    return '$count offre';
  }

  @override
  String tpBySeller(String tpASupporter) {
    return 'par $tpASupporter';
  }

  @override
  String tpPerTicket(String tpMad) {
    return '$tpMad / billet';
  }

  @override
  String get tpOneTicket => '1 billet';

  @override
  String tpOffersRange(String v, String v2, String total) {
    return 'Offres $v à $v2 sur $total';
  }

  @override
  String get tpRedirectBank => 'Vous allez être redirigé vers la page de paiement sécurisé de la banque pour régler ';

  @override
  String get tpContinueToPayment => 'Continuer vers le paiement';

  @override
  String get tpPaymentFailedRetry => 'Le paiement n’a pas abouti. Réessayez.';

  @override
  String get tpPaymentNotConfirmed => 'Le paiement n’a pas été confirmé.';

  @override
  String get tpCardOrderFailed => 'Impossible de créer la commande pour le paiement par carte.';

  @override
  String tpErrorOccurred(String e) {
    return 'Une erreur est survenue : $e';
  }

  @override
  String get tpPaymentFailed => 'Paiement non abouti';

  @override
  String get tpSummaryPayment => 'Récapitulatif et paiement';

  @override
  String get tpOfferNotFound => 'Offre introuvable';

  @override
  String get tpReservationExpired => 'Réservation expirée : l’offre est de nouveau disponible.';

  @override
  String get tpReservedFor => 'Offre réservée pour vous pendant ';

  @override
  String get tpYourOrder => 'Votre commande';

  @override
  String get tpIssuedAfterPayment => 'Les billets sont émis à votre nom après le paiement. Ceux du vendeur sont désactivés.';

  @override
  String get tpPaymentMethod => 'Moyen de paiement';

  @override
  String get tpLoadingBalance => 'Chargement du solde…';

  @override
  String get tpWalletNotActive => 'Wydad Pay non activé';

  @override
  String get tpCardsSecure => 'Visa, Mastercard · paiement sécurisé';

  @override
  String tpInsufficientMissing(String tpMad) {
    return 'Solde insuffisant : il manque $tpMad. Alimentez votre Wydad Pay ou payez par carte.';
  }

  @override
  String get tpAcceptTerms => 'J’accepte les conditions de la Ticketplace. Les billets achetés en revente ne sont ni échangés ni remboursés.';

  @override
  String tpPayX(String tpMad) {
    return 'Payer $tpMad';
  }

  @override
  String get tpBackToOffers => 'Retour aux offres';

  @override
  String get tpPaymentConfirmed => 'Paiement confirmé';

  @override
  String tpTicketsInYourName(String n, String cat) {
    return 'Vos $n billets $cat sont à votre nom. Retrouvez-les dans « Mes billets » de ce match.';
  }

  @override
  String tpTicketInYourName(String cat) {
    return 'Votre billet $cat est à votre nom. Retrouvez-le dans « Mes billets » de ce match.';
  }

  @override
  String get tpOrder => 'Commande';

  @override
  String get tpPaidWith => 'Payé avec';

  @override
  String get tpSeeMyTickets => 'Voir mes billets';

  @override
  String get tpBackToTicketplace => 'Retour à la Ticketplace';

  @override
  String tpNewPriceSaved(String tpMad) {
    return 'Nouveau prix enregistré : $tpMad.';
  }

  @override
  String get tpOfferRemoved => 'Offre retirée. Vos billets sont de nouveau valables.';

  @override
  String get tpMyListingsSub => 'Les billets que vous revendez sur la Ticketplace.';

  @override
  String tpActiveN(String length) {
    return 'En cours ($length)';
  }

  @override
  String tpEndedN(String length) {
    return 'Terminées ($length)';
  }

  @override
  String get tpNoActiveListing => 'Aucune annonce en cours';

  @override
  String get tpNoEndedListing => 'Aucune annonce terminée';

  @override
  String get tpHowToResell => 'Pour revendre des billets, ouvrez « Mes billets » depuis la vignette de votre match, dans Billetterie.';

  @override
  String get tpGoToTicketing => 'Aller à la Billetterie';

  @override
  String get tpReserved => 'Réservée';

  @override
  String tpListedOn(String d) {
    return 'Mise en vente le $d';
  }

  @override
  String get tpSoldPaid => 'Vendue · payée';

  @override
  String tpSoldOn(String d) {
    return 'Vendue le $d';
  }

  @override
  String get tpRemoved => 'Retirée';

  @override
  String tpRemovedOn(String d) {
    return 'Retirée le $d';
  }

  @override
  String get tpExpired => 'Expirée';

  @override
  String tpNoBuyerRemovedOn(String d) {
    return 'Sans acheteur, retirée le $d';
  }

  @override
  String get tpOnSale => 'En vente';

  @override
  String tpAutoRemoveOn(String replaceAll) {
    return 'retrait auto. le $replaceAll';
  }

  @override
  String get tpRemove => 'Retirer';

  @override
  String get tpSeeOrder => 'Voir la commande ›';

  @override
  String get tpBeingPaid => 'Un supporter est en train de payer votre offre. Elle ne peut pas être modifiée pendant ce temps (10 min maximum).';

  @override
  String tpTicketNName(String i1, String ticketName) {
    return 'Billet $i1 · $ticketName';
  }

  @override
  String tpTicketN(String i1) {
    return 'Billet $i1';
  }

  @override
  String tpMinPricePl(String tpMad) {
    return 'Le montant ne peut pas être inférieur à $tpMad, le prix payé pour ces billets.';
  }

  @override
  String tpMinPriceSg(String tpMad) {
    return 'Le montant ne peut pas être inférieur à $tpMad, le prix payé pour ce billet.';
  }

  @override
  String tpMaxPrice(String tpMad) {
    return 'Le montant ne peut pas dépasser $tpMad, soit 2 fois le prix payé.';
  }

  @override
  String get tpListingFailed => 'La mise en vente a échoué. Réessayez.';

  @override
  String tpContinueWithN(String n) {
    return 'Continuer avec $n billets';
  }

  @override
  String get tpContinueWith1 => 'Continuer avec 1 billet';

  @override
  String get tpChooseAtLeastOne => 'Choisissez au moins un billet';

  @override
  String get tpPutOnSale => 'Mettre en vente';

  @override
  String get tpSeeMyOrder => 'Voir ma commande';

  @override
  String get tpWhichTickets => 'Quels billets voulez-vous revendre ?';

  @override
  String tpOrderX(String orderRef) {
    return 'Commande $orderRef';
  }

  @override
  String get tpTicketsToResell => 'Billets à revendre';

  @override
  String get tpOneOfferNote => 'Les billets choisis forment une seule offre, achetée en entier.';

  @override
  String get tpPricePaid => 'Prix payé';

  @override
  String get tpMaximum => 'Maximum';

  @override
  String get tpAtWhatPrice => 'À quel prix ?';

  @override
  String tpOriginalPriceNCaps(String n) {
    return 'PRIX D’ORIGINE · $n BILLETS';
  }

  @override
  String get tpOriginalPrice1Caps => 'PRIX D’ORIGINE · 1 BILLET';

  @override
  String get tpMaxAllowedCaps => 'MONTANT MAXIMUM AUTORISÉ';

  @override
  String get tpOfferTotal => 'Montant total de l’offre';

  @override
  String get tpBetween => 'Entre ';

  @override
  String get tpAnd => ' et ';

  @override
  String tpForTheseN(String n) {
    return ' pour ces $n billets.';
  }

  @override
  String get tpForThisTicket => ' pour ce billet.';

  @override
  String get tpWhatYouGet => 'Ce que vous recevez';

  @override
  String tpServiceFeeX(String feePct) {
    return 'Frais de service ($feePct)';
  }

  @override
  String get tpYouGetAfterResale => 'Vous recevrez après la revente';

  @override
  String get tpPricePerTicket => 'Prix par billet';

  @override
  String get tpBlockedDuringSale => 'Pendant la vente, ces billets sont bloqués : QR code masqué, transfert impossible.';

  @override
  String tpNoBuyerAt(String close) {
    return 'Sans acheteur le $close (2 h avant le coup d’envoi), l’offre est retirée et mes billets redeviennent valables.';
  }

  @override
  String get tpNoBuyer2h => 'Sans acheteur 2 h avant le coup d’envoi, l’offre est retirée et mes billets redeviennent valables.';

  @override
  String get tpCheckYourOffer => 'Vérifiez votre offre';

  @override
  String get tpSeats => 'Places';

  @override
  String tpNTicketsOnSale(String n) {
    return 'Vos $n billets sont en vente';
  }

  @override
  String get tpTicketOnSale => 'Votre billet est en vente';

  @override
  String get tpOfferVisible => 'Votre offre est visible sur la Ticketplace. Vous recevrez une notification dès qu’un supporter l’achète.';

  @override
  String get tpAutoRemoval => 'Retrait automatique';

  @override
  String get btNoCardStored => '. Aucune carte n’est enregistrée.';

  @override
  String get btOrderFailed => 'La commande n’a pas pu être créée. Réessayez.';

  @override
  String get btServerCheckTickets => 'Le serveur ne répond pas. Vérifiez « Mes billets » avant de réessayer.';

  @override
  String btTopupX(String tpMad) {
    return 'Alimenter $tpMad';
  }

  @override
  String get btBackToMatches => 'Retour aux matchs';

  @override
  String get btBuyTickets => 'Acheter des billets';

  @override
  String get btMatchLoadFailed => 'Impossible de charger ce match.';

  @override
  String get btRetry => 'Réessayer';

  @override
  String get btChooseCategory => 'Choisissez votre catégorie';

  @override
  String get btNoCategory => 'Aucune catégorie en vente pour ce match.';

  @override
  String get btSoldOut => 'Complet';

  @override
  String get btFewSeats => 'Quelques places';

  @override
  String get btAvailable => 'Disponible';

  @override
  String btMaxPerFan(String maxQty) {
    return '$maxQty maximum par supporter et par match';
  }

  @override
  String get btPayment => 'Paiement';

  @override
  String get btUnitPrice => 'Prix unitaire';

  @override
  String get btTotalToPay => 'Total à payer';

  @override
  String get btCreateWalletOneTap => 'Créez votre Wydad Pay pour payer en un geste.';

  @override
  String get btCreate => 'Créer';

  @override
  String btMissingOnWallet(String tpMad) {
    return 'Il manque $tpMad sur votre Wydad Pay.';
  }

  @override
  String get btCashReservedNote => 'Vos billets sont réservés le temps de payer en agence. Sans paiement dans le délai indiqué, la réservation est annulée.';

  @override
  String get btCashPayment => 'Paiement en espèces';

  @override
  String get btYourPaymentRefCaps => 'VOTRE RÉFÉRENCE DE PAIEMENT';

  @override
  String get btShowRefAgency => 'Présentez cette référence en agence Chaabi Cash ou Damane Cash avec ';

  @override
  String get btReservedUntil => 'Billets réservés jusqu’au ';

  @override
  String get btToPayAtAgency => 'À payer en agence';

  @override
  String btTicketCatCaps(String toUpperCase) {
    return 'BILLET · $toUpperCase';
  }

  @override
  String get btConfirmed => 'Confirmé';

  @override
  String get btBooked => 'C’est réservé !';

  @override
  String btNTicketsInMyTickets(String qty) {
    return 'Vos $qty billets sont dans « Mes billets ». Le QR code s’activera avant le coup d’envoi.';
  }

  @override
  String get btTicketInMyTickets => 'Votre billet est dans « Mes billets ». Le QR code s’activera avant le coup d’envoi.';

  @override
  String get btTicketForSomeone => 'Un billet est pour un proche ?';

  @override
  String get btTransferIt => 'Transférez-le, il le recevra dans son app.';

  @override
  String get btNoMatchType => 'Aucun match de ce type pour le moment.';

  @override
  String get btUpcomingMatches => 'Prochains matchs';

  @override
  String get btPastMatches => 'Matchs passés';

  @override
  String get btBook => 'Réserver';

  @override
  String get btClosed => 'Fermé';

  @override
  String get btTransfers => 'Transferts';

  @override
  String btGateX(String porte) {
    return 'Porte $porte';
  }

  @override
  String btBlockX(String bloc) {
    return 'Bloc $bloc';
  }

  @override
  String btRowX(String rang) {
    return 'Rang $rang';
  }

  @override
  String btSeatX(String place) {
    return 'Place $place';
  }

  @override
  String get btTransferAccepted => 'Transfert accepté : les billets sont à votre nom.';

  @override
  String get btTransferRejected => 'Transfert refusé.';

  @override
  String get btYourFanId => 'Votre Fan ID';

  @override
  String get btFanIdRequired => 'Ce match exige un Fan ID pour accepter des billets.';

  @override
  String get btAcceptTransfer => 'Accepter le transfert';

  @override
  String get btMyTicketsCaps => 'MES BILLETS';

  @override
  String get btChooseTicketsNext => 'Vous choisissez les billets à l’étape suivante.';

  @override
  String get btBoughtOnTicketplace => 'Acheté sur la Ticketplace';

  @override
  String btOrderRef(String ref) {
    return 'Commande $ref';
  }

  @override
  String btTicketNName(String indexOf, String ticketName) {
    return 'Billet $indexOf · $ticketName';
  }

  @override
  String btTicketN(String indexOf) {
    return 'Billet $indexOf';
  }

  @override
  String get btOnResale => 'En revente';

  @override
  String btOrderRefCaps(String ref) {
    return 'COMMANDE $ref';
  }

  @override
  String get btChooseTicketsPriceNext => 'Vous choisissez les billets et le prix à l’étape suivante.';

  @override
  String btOnSaleNCaps(String n) {
    return 'EN VENTE SUR LA TICKETPLACE · $n BILLETS';
  }

  @override
  String get btOnSale1Caps => 'EN VENTE SUR LA TICKETPLACE · 1 BILLET';

  @override
  String get btSalePriceCaps => 'PRIX DE VENTE';

  @override
  String get btYouWillReceiveCaps => 'VOUS RECEVREZ';

  @override
  String get btBeingPaid => 'Un supporter est en train de payer votre offre. Elle ne peut pas être modifiée pendant ce temps.';

  @override
  String btAutoRemoveAt(String close) {
    return 'Retrait automatique le $close sans acheteur. Vos billets redeviendront alors valables.';
  }

  @override
  String get btAutoRemove2h => 'Retrait automatique 2 h avant le match sans acheteur. Vos billets redeviendront alors valables.';

  @override
  String get btCannotResellBought => 'Billets achetés sur la Ticketplace : ils ne peuvent pas être revendus.';

  @override
  String get btResaleClosed => 'La revente est fermée pour ce match (elle se termine 2 h avant le coup d’envoi).';

  @override
  String get btSeeTicket => 'Voir le billet ›';

  @override
  String get trToLine => ' à\n';

  @override
  String get trInvalidEmail => 'Adresse email invalide.';

  @override
  String get trNotToYourself => 'Vous ne pouvez pas vous transférer des billets à vous-même.';

  @override
  String get trCannotVerifyEmail => 'Impossible de vérifier cet email.';

  @override
  String get trNotRegistered => 'Ce supporter n’est pas inscrit sur l’application du club.';

  @override
  String get trInviteFailed => 'L’invitation n’a pas pu être envoyée.';

  @override
  String get trTransferFailed => 'Le transfert a échoué.';

  @override
  String get trCannotCancel => 'Impossible d’annuler ce transfert.';

  @override
  String get trCannotAccept => 'Impossible d’accepter ce transfert.';

  @override
  String get trCannotReject => 'Impossible de refuser ce transfert.';

  @override
  String trOrderX(String startsWith) {
    return 'Commande $startsWith';
  }

  @override
  String trBlockX(String secteur) {
    return 'Bloc $secteur';
  }

  @override
  String trTicketNCat(String counter, String cat) {
    return 'Billet $counter · $cat';
  }

  @override
  String trTicketN(String counter) {
    return 'Billet $counter';
  }

  @override
  String get trNoAccountEmail => 'Aucun compte Wydad n’utilise cet email.';

  @override
  String get trConfirmQ => 'Confirmer le transfert ?';

  @override
  String get trYouWillSend => 'Vous allez envoyer ';

  @override
  String trNTickets(String n) {
    return '$n billets';
  }

  @override
  String get trIrreversible => 'Action irréversible. ';

  @override
  String get trOnceSent => 'Une fois envoyés, vous ne pourrez plus annuler ce transfert. Seul le destinataire pourra l\'accepter ou le refuser.';

  @override
  String get trConfirm => 'Confirmer le transfert';

  @override
  String trSeatLine(String dataporte, String datasecteur, String dataplace) {
    return 'Porte $dataporte · Bloc $datasecteur · Place $dataplace';
  }

  @override
  String get trTransferTickets => 'Transférer des billets';

  @override
  String get trFreeNote => 'Transfert gratuit à un proche. Une fois envoyé, il ne peut plus être annulé : seul le destinataire peut l\'accepter ou le refuser.';

  @override
  String get trTicketsToTransfer => 'Billets à transférer';

  @override
  String get trEdit => 'Modifier';

  @override
  String get trRecipientEmail => 'E-mail du destinataire';

  @override
  String get trEmailHint => 'exemple@mail.com';

  @override
  String trRecipientVerifiedX(String recipientName) {
    return 'Destinataire vérifié : $recipientName';
  }

  @override
  String get trRecipientVerified => 'Destinataire vérifié';

  @override
  String get trScanQr => 'Scanner le QR code de son profil';

  @override
  String get trSelectTicket => 'Sélectionnez un billet';

  @override
  String trTransferN(String n) {
    return 'Transférer $n billets';
  }

  @override
  String get trTransfer1 => 'Transférer 1 billet';

  @override
  String get trUnknownDate => 'Date inconnue';

  @override
  String get trPendingStatus => 'En attente';

  @override
  String get trAccepted => 'Accepté';

  @override
  String get trRejected => 'Rejeté';

  @override
  String get trUnknown => 'Inconnu';

  @override
  String get trDetails => 'Détails du transfert';

  @override
  String get trEventCaps => 'ÉVÉNEMENT';

  @override
  String get trInfoCaps => 'INFORMATIONS DU TRANSFERT';

  @override
  String get trDate => 'Date du transfert';

  @override
  String get trTicketCount => 'Nombre de tickets';

  @override
  String trTransferredCaps(String length) {
    return 'TICKETS TRANSFÉRÉS · $length';
  }

  @override
  String get trUnknownNumber => 'N° inconnu';

  @override
  String trSeatLine2(String porte, String secteur, String place) {
    return 'Porte $porte • Secteur $secteur • Place $place';
  }

  @override
  String get trMustRegisterFirst => ' - L\'utilisateur doit s\'inscrire d\'abord';

  @override
  String trServerError(String statusCode) {
    return 'Erreur serveur: $statusCode';
  }

  @override
  String homeVersionLine(String currentAppVersion, String versionRequired) {
    return 'Version actuelle: $currentAppVersion  •  Requise: $versionRequired';
  }

  @override
  String get homeSeeAll => 'Voir tout';

  @override
  String get homeNews => 'Actus';

  @override
  String get homeWalletTagline => 'Payer · Transférer · Recharger';

  @override
  String get home24OffersCaps => '24 OFFRES';

  @override
  String get homeStand => 'Tribune';

  @override
  String get homePitch => 'Pelouse';

  @override
  String get homeNew2627 => 'NOUVEAU 26/27';

  @override
  String get homeKappaJerseys => 'Maillots officiels Kappa';

  @override
  String get homeVipTicketCaps => 'TICKET VIP À GAGNER';

  @override
  String get homeQuizVoteCaps => 'QUIZ · VOTE HOMME DU MATCH';

  @override
  String get homeBrandText => 'La collection lifestyle sur wacofficialbrand.com';

  @override
  String get homeSaleOpenCaps => 'VENTE OUVERTE';

  @override
  String get homeSaleClosedCaps => 'VENTE FERMÉE';

  @override
  String get homeNewsOfficialCaps => 'ACTUS · PAGE OFFICIELLE';

  @override
  String get homeSeeNews => 'Voir les actualités';

  @override
  String get homeVisitPage => 'Visiter la page';

  @override
  String get homeClose => 'Fermer';

  @override
  String get nwLink => 'Lien';

  @override
  String get nwRefresh => 'Actualiser';

  @override
  String get nwOpenInBrowser => 'Ouvrir dans le navigateur';

  @override
  String get nwExternalLink => 'Lien externe';

  @override
  String get nwVideoLoadError => 'Erreur de chargement vidéo';

  @override
  String get nwVideo => 'Vidéo';

  @override
  String get nwCannotLoadVideo => 'Impossible de charger la vidéo';

  @override
  String get nwNoVideo => 'Aucune vidéo disponible';

  @override
  String get nwFullscreen => 'Plein écran';

  @override
  String get nwLoadingVideo => 'Chargement de la vidéo...';

  @override
  String get nwNoDescription => 'Aucune description';

  @override
  String nwErrorCode(String statusCode) {
    return 'Erreur: $statusCode';
  }

  @override
  String nwErrorX(String e) {
    return 'Erreur: $e';
  }

  @override
  String nwYears(String y) {
    return '$y ans';
  }

  @override
  String nwYear(String y) {
    return '$y an';
  }

  @override
  String nwMonths(String v) {
    return '$v mois';
  }

  @override
  String nwDays(String inDays) {
    return '$inDays jours';
  }

  @override
  String nwDay(String inDays) {
    return '$inDays jour';
  }

  @override
  String get nwJustNow => 'à l\'instant';

  @override
  String get nwWydadNews => 'Actualités Wydad';

  @override
  String get nwSearchNews => 'Rechercher dans les actualités...';

  @override
  String get nwLoadError => 'Erreur de chargement';

  @override
  String get nwCannotLoadNews => 'Impossible de charger les actualités';

  @override
  String get nwNoNews => 'Aucune actualité trouvée';

  @override
  String nwNoResultFor(String searchQuery) {
    return 'Aucun résultat pour \"$searchQuery\"';
  }

  @override
  String get nwNoPostsYet => 'La page Wydad n\'a pas encore publié d\'actualités';

  @override
  String get nwClearSearch => 'Effacer la recherche';

  @override
  String get nwNewsItem => 'Actualité';

  @override
  String get nwOfficialPage => 'Page officielle Wydad';

  @override
  String get nwPhotos => 'Photos';

  @override
  String get nwSeeOnFacebook => 'Voir sur Facebook';

  @override
  String get qzQuiz => 'Quiz';

  @override
  String qzCorrectAnswerX(String qcorrectAnswer) {
    return 'Bonne réponse : $qcorrectAnswer';
  }

  @override
  String get qzLoading => 'Chargement du quiz...';

  @override
  String qzQuestionXofY(String currentQuestionIndex1, String length) {
    return 'Question $currentQuestionIndex1 / $length';
  }

  @override
  String get qzToday => 'Quiz du jour';

  @override
  String qzNQuestionsClub(String length) {
    return '$length questions sur le club';
  }

  @override
  String qzNQuestions(String length) {
    return '$length questions';
  }

  @override
  String get qzRewards => 'Récompenses';

  @override
  String get qzQuestions => 'Questions';

  @override
  String get qzPerQuestion => 'Par question';

  @override
  String get qzDuration => 'Durée';

  @override
  String get qzCorrectAnswer => 'Bonne réponse';

  @override
  String get qzYourAnswer => 'Votre réponse';

  @override
  String get qzAnswerFast => 'Répondez vite : plus vous êtes rapide, plus vous gagnez de points.';

  @override
  String get qzCorrectAnswers => 'bonnes réponses';

  @override
  String qzPlusPoints(String score30) {
    return '+$score30 points';
  }

  @override
  String get qzInDraw => 'Vous participez au tirage';

  @override
  String get qz2Tickets => '2 billets pour le prochain match';

  @override
  String get qzBackHome => 'Retour à l\'accueil';

  @override
  String qzScoreSaved(String yourScoreOf, String score, String length) {
    return 'Score enregistré · $yourScoreOf $score/$length';
  }

  @override
  String get qzNewTomorrow => 'Nouveau quiz demain à 12:00';

  @override
  String get cbCustomer => 'Client';

  @override
  String get cbServiceUnavailable => 'Service momentanément indisponible.';

  @override
  String get cbConnectionError => 'Erreur de connexion. Vérifiez votre réseau.';

  @override
  String get cbGreeting => 'Je suis le conseiller de PMG ticketing, veuillez me décrire votre problème.';

  @override
  String get cbSendFailed => 'Impossible d\'envoyer le message.';

  @override
  String get cbAdvisorUnavailable => 'Conseiller indisponible';

  @override
  String get cbHours => 'Nos conseillers sont disponibles de 9h à 23h. Veuillez réessayer pendant les heures d\'ouverture.';

  @override
  String get cbEnded => 'Conversation terminée';

  @override
  String get cbEndedText => 'Le conseiller a mis fin à la conversation. Merci de votre visite.';

  @override
  String get cbAdvisor => 'Conseiller';

  @override
  String get cbAssistant => 'Assistant';

  @override
  String get cbOnline => 'En ligne';

  @override
  String get cbWriteMessage => 'Écrivez un message...';

  @override
  String get bqMainPartner => 'Partenaire principal';

  @override
  String get bqOfficialPartner => 'Partenaire officiel';

  @override
  String get bqOfficialBrand => 'Marque officielle';

  @override
  String get bqOfficialKit => 'Équipementier officiel · Official WAC Store';

  @override
  String bqLeavingApp(String nom) {
    return 'Vous allez quitter l\'application WAC pour ouvrir le site de $nom.';
  }

  @override
  String bqSiteUnavailable(String nom) {
    return 'Le site de $nom n\'est pas encore disponible.';
  }

  @override
  String get bqOpenSite => 'Ouvrir le site';

  @override
  String get bqStayInApp => 'Rester sur l\'application';

  @override
  String get bqWelcome => 'Bienvenue dans le Store du Wydad. Retrouvez les boutiques officielles du club et les offres de nos partenaires.';

  @override
  String get bqWacStoresCaps => 'WAC STORES';

  @override
  String get bqIconView => 'Affichage en icônes';

  @override
  String get bqBannerView => 'Affichage en bannières';

  @override
  String get bqOurPartnersCaps => 'NOS PARTENAIRES';

  @override
  String get bqPartnersLoadFailed => 'Impossible de charger les partenaires.';

  @override
  String get smSeatDetails => 'Détails de la place';

  @override
  String get smNumber => 'Numéro';

  @override
  String get smBuySeat => 'Acheter cette place';

  @override
  String get smSeatReserved => 'Cette place est réservée';

  @override
  String get smSeatUnavailable => 'Cette place n\'est pas disponible';

  @override
  String get smSold => 'Vendue';

  @override
  String get smSelected => 'Sélectionnée';

  @override
  String smSeatAdded(String label) {
    return 'Place $label ajoutée au panier';
  }

  @override
  String get smChooseSeat => 'Choisissez votre place';

  @override
  String get epNamePlaceholder => '[PRÉNOM NOM]';

  @override
  String get prSlide1Title => 'Vos matchs, en poche';

  @override
  String get prSlide1Text => 'Billets, revente et QR code au même endroit.';

  @override
  String get prSlide2Title => 'Payez tout, partout';

  @override
  String get prSlide2Text => 'Rechargez, transférez et payez en un geste.';

  @override
  String get prSlide3Title => 'Vivez chaque match';

  @override
  String get prSlide3Text => 'Votez, jouez et gagnez des billets.';

  @override
  String get prSkip => 'Passer';

  @override
  String get prNext => 'Suivant';

  @override
  String get prHaveAccount => 'J\'ai déjà un compte';

  @override
  String get prContinueNoAccount => 'Continuer sans compte';

  @override
  String get fmGoalkeeper => 'Gardien de but';

  @override
  String get fmMorocco => 'Maroc';

  @override
  String get fmCenterBack => 'Défenseur central';

  @override
  String get fmNetherlands => 'Pays-Bas';

  @override
  String get fmBrazil => 'Brésil';

  @override
  String get fmLeftBack => 'Arrière gauche';

  @override
  String get fmRightBack => 'Arrière droit';

  @override
  String get fmDefMid => 'Milieu défensif';

  @override
  String get fmCenterMid => 'Milieu central';

  @override
  String get fmLeftWing => 'Ailier gauche';

  @override
  String get fmRightWing => 'Ailier droit';

  @override
  String get fmStriker => 'Avant-centre';

  @override
  String get fmLineupCaps => 'COMPOSITION D\'ÉQUIPE';

  @override
  String get fmSubstitute => 'Remplaçant';

  @override
  String get fmUnknownPlayer => 'Joueur inconnu';

  @override
  String get fmNationality => 'Nationalité';

  @override
  String get fmAge => 'Âge';

  @override
  String fmAgeYears(String player) {
    return '$player ans';
  }

  @override
  String get fmRate => 'Noter';

  @override
  String get fmReplace => 'Remplacer';

  @override
  String get fpPaymentFailed => 'Paiement échoué';

  @override
  String get fpPaymentFailedExcl => 'Paiement échoué !';

  @override
  String get fpPaymentErrorText => 'Une erreur s\'est produite lors du paiement. Veuillez réessayer.';

  @override
  String get fpBackToEvents => 'Retour aux événements';

  @override
  String get thEvent => 'Événement';

  @override
  String get ldLoading => 'Chargement...';

  @override
  String fmAgeYears2(String playerage) {
    return '$playerage ans';
  }

  @override
  String get mnPlayer => 'Joueur';

  @override
  String get swShowCode => 'Présentez ce code à l\'entrée. Luminosité augmentée automatiquement.';

  @override
  String swKickoffDH(String inDays, String remainder) {
    return 'Coup d\'envoi dans $inDays j $remainder h';
  }

  @override
  String swKickoffHM(String inHours, String remainder) {
    return 'Coup d\'envoi dans $inHours h $remainder';
  }

  @override
  String swKickoffM(String inMinutes) {
    return 'Coup d\'envoi dans $inMinutes min';
  }

  @override
  String get swKickoffSoon => 'Coup d\'envoi imminent';

  @override
  String swHolder(String holder) {
    return '$holder · Titulaire';
  }

  @override
  String swAvailableIn(String remaining) {
    return 'Disponible dans $remaining';
  }

  @override
  String get swAccessCaps => 'ACCÈS';

  @override
  String swTicketXofY(String currentIndex1, String total) {
    return 'Billet $currentIndex1 / $total';
  }

  @override
  String get swIndividualTicket => 'Chaque billet est individuel et donne accès à une seule personne. Chaque enfant accompagné doit avoir son propre billet.';

  @override
  String swResellN(String length) {
    return 'Revendre $length';
  }

  @override
  String get swResell => 'Revendre';

  @override
  String get swResaleClosed => 'La revente est fermée (moins de 2h avant le match).';

  @override
  String get swNowOnSale => 'Vos billets sont maintenant en vente sur la Ticketplace !';

  @override
  String get swMon => 'Lun.';

  @override
  String get swTue => 'Mar.';

  @override
  String get swWed => 'Mer.';

  @override
  String get swThu => 'Jeu.';

  @override
  String get swFri => 'Ven.';

  @override
  String get swSat => 'Sam.';

  @override
  String get swSun => 'Dim.';

  @override
  String swCountDHM(String days, String hours, String minutes) {
    return '${days}j ${hours}h ${minutes}min';
  }

  @override
  String swCountHM(String hours, String minutes) {
    return '${hours}h ${minutes}min';
  }

  @override
  String swCountMS(String minutes, String seconds) {
    return '${minutes}min ${seconds}s';
  }

  @override
  String get swNothingToResell => 'Aucun billet de cette commande ne peut être revendu.';

  @override
  String get pfErrLoad => 'Impossible de charger votre profil.';

  @override
  String get pfErrSave => 'Vos informations n’ont pas pu être enregistrées.';

  @override
  String get pfErrLogoutOthers => 'Les autres appareils n’ont pas pu être déconnectés.';

  @override
  String get pfErrDelete => 'La suppression du compte a échoué.';

  @override
  String get pfAppLanguage => 'Langue de l’app';

  @override
  String get pfLangArabic => 'Langue : العربية. L’app passe en affichage de droite à gauche.';

  @override
  String pfLangX(String value) {
    return 'Langue : $value.';
  }

  @override
  String get pfArabicRtl => 'En arabe, toute l’app s’affiche de droite à gauche.';

  @override
  String get pfLogoutQ => 'Se déconnecter ?';

  @override
  String get pfLogoutText => 'Vos billets restent sur votre compte. Pour les afficher le jour du match, reconnectez-vous avec votre e-mail et votre mot de passe.';

  @override
  String get pfSignMeOut => 'Me déconnecter';

  @override
  String get pfTermsSoon => 'Les conditions d’utilisation seront bientôt disponibles dans l’app.';

  @override
  String get pfProfile => 'Profil';

  @override
  String get pfFanWac => 'Supporter · WAC';

  @override
  String get pfShareProfile => 'Partager mon profil';

  @override
  String get pfInfoSub => 'Nom, téléphone, CIN, mot de passe';

  @override
  String get pfSecurity => 'Sécurité';

  @override
  String get pfSecuritySub => 'Appareil connecté, déconnexion des autres appareils';

  @override
  String get pfPreferences => 'Préférences';

  @override
  String get pfNotifications => 'Notifications';

  @override
  String get pfPushWhatsapp => 'Push et WhatsApp';

  @override
  String get pfLanguage => 'Langue';

  @override
  String get pfHelp => 'Aide';

  @override
  String get pfHelpContact => 'Aide et contact';

  @override
  String get pfHelpSub => 'Questions fréquentes, WhatsApp, e-mail';

  @override
  String get pfTerms => 'Conditions et confidentialité';

  @override
  String get pfLogout => 'Se déconnecter';

  @override
  String get pfAppWac => 'App WAC';

  @override
  String pfAppVersion(String version) {
    return 'App WAC · version $version';
  }

  @override
  String pfIdX(String id) {
    return 'ID · WAC-$id';
  }

  @override
  String get pfQrText => 'Faites scanner ce code par un proche pour qu’il vous transfère un billet. Vous devrez ensuite accepter le transfert.';

  @override
  String pfShareIdText(String mail) {
    return 'Bonjour, pour m\'envoyer des tickets via l\'application Wydad Ticketing, merci d\'utiliser l\'adresse e-mail suivante : $mail';
  }

  @override
  String get pfShareId => 'Partager mon identifiant';

  @override
  String get pfEnterFirstName => 'Saisissez votre prénom.';

  @override
  String get pfEnterLastName => 'Saisissez votre nom.';

  @override
  String get pfMoroccanNumber => 'Numéro marocain à 9 chiffres.';

  @override
  String get pfCinFormat => 'Format attendu : 1 ou 2 lettres puis des chiffres, ex. BK123456.';

  @override
  String get pfEnterCurrentPw => 'Saisissez votre mot de passe actuel.';

  @override
  String get pfPwRules => 'Au moins 8 caractères, avec une majuscule et un chiffre.';

  @override
  String get pfPwDifferent => 'Choisissez un mot de passe différent de l’actuel.';

  @override
  String get pfSavedWithPw => 'Informations et mot de passe enregistrés.';

  @override
  String get pfSaved => 'Informations enregistrées.';

  @override
  String get pfEmailLocked => 'L’e-mail ne peut pas être modifié. ';

  @override
  String get pfContactSupport => 'Contacter le support';

  @override
  String get pfIdCardNumber => 'Numéro de carte d’identité';

  @override
  String get pfPassword => 'Mot de passe';

  @override
  String get pfCurrentPassword => 'Mot de passe actuel';

  @override
  String get pfNewPassword => 'Nouveau mot de passe';

  @override
  String get pf8Chars => '8 caractères minimum';

  @override
  String get pfLeaveEmpty => 'Laissez ces champs vides si vous ne changez pas de mot de passe.';

  @override
  String get pfSave => 'Enregistrer';

  @override
  String get pfDeleteQ => 'Supprimer mon compte ?';

  @override
  String get pfDeleteText => 'La suppression est définitive. Vos billets à venir et vos annonces sur la Ticketplace seront perdus. Votre Wydad Pay doit être clôturé séparément.';

  @override
  String get pfPwToConfirm => 'Entrez votre mot de passe pour confirmer';

  @override
  String get pfDeletePermanently => 'Supprimer définitivement';

  @override
  String get pfEnterPwToConfirm => 'Saisissez votre mot de passe pour confirmer.';

  @override
  String get pfSecurityIntro => 'Gérez la sécurité de votre compte et vos sessions actives.';

  @override
  String get pfOneDevice1 => 'Votre compte ne peut être connecté que sur ';

  @override
  String get pfOneDevice2 => 'un seul téléphone à la fois';

  @override
  String get pfOneDevice3 => '. Une connexion sur un autre téléphone déconnecte celui-ci.';

  @override
  String get pfConnectedDevice => 'Appareil connecté';

  @override
  String get pfThisDevice => 'Cet appareil';

  @override
  String pfDeviceThis(String device) {
    return '$device · cet appareil';
  }

  @override
  String get pfActiveSession => 'Session active';

  @override
  String pfConnectedSince(String since) {
    return 'Connecté depuis le $since';
  }

  @override
  String get pfLogoutOthersTitle => 'Déconnexion des autres appareils';

  @override
  String get pfLogoutOthersText => 'Met fin à toutes vos sessions actives sur d’autres téléphones et navigateurs.';

  @override
  String get pfOthersClosed => 'Toutes les autres sessions ont été fermées.';

  @override
  String get pfLogoutOthersBtn => 'Déconnecter les autres appareils';

  @override
  String get pfChangePw => 'Changer mon mot de passe';

  @override
  String get pfChangePwSub => 'Mot de passe actuel puis nouveau';

  @override
  String get pfDeleteAccount => 'Supprimer mon compte';

  @override
  String get pfChannels => 'Canaux';

  @override
  String get pfPush => 'Notifications push';

  @override
  String get pfOnThisPhone => 'Sur ce téléphone';

  @override
  String get pfWhatsapp => 'WhatsApp';

  @override
  String get pfWaSub => 'Ouverture des billetteries uniquement';

  @override
  String get pfNotifyMeOf => 'Je veux être prévenu de';

  @override
  String get pfSaleOpenings => 'Ouverture des billetteries';

  @override
  String get pfAsSoonOnSale => 'Dès qu’un match est en vente';

  @override
  String get pfMatchDay => 'Rappels jour de match';

  @override
  String get pfMatchDaySub => 'QR code disponible, ouverture des portes';

  @override
  String get pfTpSub => 'Vos ventes et vos achats';

  @override
  String get pfPaySub => 'Opérations sur votre wallet';

  @override
  String get pfNews => 'Actualités';

  @override
  String get pfNewsSub => 'Les grandes infos du club';

  @override
  String get pfFzSub => 'Quiz, votes et concours';

  @override
  String get pfFaq1Q => 'Comment acheter un billet ?';

  @override
  String get pfFaq1A => 'Dans Événements, touchez « Réserver » sur la vignette du match, choisissez la catégorie et le nombre de billets (4 maximum par match), puis payez par Wydad Pay, carte ou en agence.';

  @override
  String get pfFaq2Q => 'Comment revendre un billet ?';

  @override
  String get pfFaq2A => 'Ouvrez « Mes billets » sur la vignette du match, choisissez la commande puis « Revendre des billets ». Il vous faut un Wydad Pay : l’argent y est versé dès la vente.';

  @override
  String get pfFaq3Q => 'Comment recevoir un billet d’un proche ?';

  @override
  String get pfFaq3A => 'Dans Profil, touchez « Partager mon profil » et faites scanner votre QR code. Vous acceptez ensuite le transfert.';

  @override
  String get pfFaq4Q => 'Je suis déconnecté : mon compte est ouvert sur un autre téléphone';

  @override
  String get pfFaq4A => 'Un compte ne peut être connecté que sur un seul téléphone. Reconnectez-vous ; si ce n’était pas vous, changez votre mot de passe dans Sécurité.';

  @override
  String get pfFaq5Q => 'J’ai oublié mon mot de passe';

  @override
  String get pfFaq5A => 'Sur l’écran de connexion, touchez « Mot de passe oublié ? » : un code de réinitialisation est envoyé à votre e-mail.';

  @override
  String get pfContactSoon => 'Ce contact sera bientôt disponible. Utilisez l’assistant en attendant.';

  @override
  String get pfReplyDaytime => 'Réponse en journée';

  @override
  String get pfWithin48h => 'Sous 48 h';

  @override
  String get pfImmediate => 'Immédiat';

  @override
  String get pfFaq => 'Questions fréquentes';

  @override
  String get pfAlreadyTitle => 'Vous êtes déjà connecté sur un autre téléphone';

  @override
  String get pfAlreadyText => 'Votre compte ne peut être ouvert que sur un seul téléphone à la fois.';

  @override
  String get pfAlreadyNote => 'Déconnectez-vous sur l’autre téléphone (Profil › Se déconnecter), puis réessayez ici. Vous n’avez plus l’autre téléphone ? Réinitialisez votre mot de passe.';

  @override
  String get pfRetryLogin => 'Réessayer la connexion';

  @override
  String get pfForgotPw => 'Mot de passe oublié ?';

  @override
  String get pfSignedOutTitle => 'Vous avez été déconnecté';

  @override
  String get pfSignedOutText => 'Votre compte a été ouvert sur un autre téléphone, ou votre session a expiré.';

  @override
  String get pfNotYou => 'Ce n’était pas vous ? Reconnectez-vous puis changez votre mot de passe : cela déconnectera l’autre téléphone.';

  @override
  String get pfSignInAgain => 'Me reconnecter';

  @override
  String get tpSeeEvents => 'Voir les événements';

  @override
  String get pfTermsSub => 'CGU et CGV, données personnelles';

  @override
  String get pfFaq4Q2 => 'Mon compte est ouvert sur un autre téléphone, que faire ?';

  @override
  String get pfFaq4A2 => 'Votre compte ne peut être connecté que sur un seul téléphone à la fois. Pour vous reconnecter : ouvrez Profil, puis Sécurité (sur l’app ou sur le site), saisissez votre mot de passe et touchez « Déconnecter les autres appareils ». Vous pouvez ensuite vous connecter sur ce téléphone. À noter : vous pouvez rester connecté en même temps sur le site et sur l’app.';

  @override
  String get pfCguPreamble => 'Préambule';

  @override
  String get pfCguP0 => 'Les services de billetterie de l’application officielle du Wydad Athletic Club (« l’Application ») sont fournis par Play Management Group. En créant un compte, vous acceptez les présentes conditions. Le fait de valider un paiement vaut acceptation irrévocable de ces conditions pour la commande concernée.';

  @override
  String get pfCgu1 => '1 – Dispositions générales';

  @override
  String get pfCgu1a => '1-1 Parties. Le Wydad Athletic Club (WAC) – Section Football, société anonyme, Avenue des Sports, Casablanca. Play Management Group (PMG), société de droit marocain, RC Casablanca n° 553419, rue Soumaya, résidence Shehrazade 3, 5e étage, n° 22, Palmiers, Casablanca. PMG agit comme intermédiaire du WAC pour la vente : ces conditions portent sur la vente et les services de l’Application, non sur l’organisation des matchs.';

  @override
  String get pfCgu1b => '1-2 Objet. Définir les droits et obligations des parties pour l’utilisation de l’Application et l’achat à distance de billets et d’abonnements du WAC.';

  @override
  String get pfCgu1c => '1-3 Modification. PMG et le WAC peuvent modifier ces conditions à tout moment ; le Membre en est informé dans l’Application. Les conditions applicables sont celles en vigueur à la date de la commande. La nullité d’une clause n’entraîne pas celle des autres.';

  @override
  String get pfCgu2 => '2 – Compte';

  @override
  String get pfCgu2a => '2-1 Création. L’achat, la revente, les transferts et Wydad Pay nécessitent un compte. Sans compte, l’Application permet de consulter les actualités, le calendrier et le Store. Le Membre fournit un prénom et un nom conformes à sa pièce d’identité, car les billets sont nominatifs. L’adresse e-mail sert d’identifiant et ne peut être modifiée que par le support.';

  @override
  String get pfCgu2b => '2-2 Un seul téléphone. Un compte ne peut être connecté que sur un seul téléphone à la fois, mais peut l’être en même temps sur l’Application et sur le site. Pour changer de téléphone, le Membre se déconnecte des autres appareils depuis Profil > Sécurité, avec son mot de passe.';

  @override
  String get pfCgu2c => '2-3 Sécurité. Le Membre garde son mot de passe secret. Toute opération faite depuis son compte est réputée faite par lui.';

  @override
  String get pfCgu2d => '2-4 Suppression et suspension. Le Membre peut supprimer son compte depuis Profil > Sécurité ; ses billets à venir et annonces en cours sont alors perdus. PMG et le WAC peuvent suspendre un compte en cas de fraude, de revente hors Ticketplace ou de non-respect des présentes conditions.';

  @override
  String get pfCgu3 => '3 – Billetterie';

  @override
  String get pfCgu3a => '3-1 Commande. La commande est ferme dès la confirmation du paiement, notifiée dans l’Application et par e-mail. Un Membre détient au maximum 4 billets par match, transferts et Ticketplace compris. PMG et le WAC peuvent refuser une commande pour motif légitime, notamment des quantités anormales. En cas de paiement en espèces en agence, les billets sont réservés 2 heures.';

  @override
  String get pfCgu3b => '3-2 Billet. Le billet est nominatif et disponible uniquement dans l’Application. Son QR code s’active 3 heures avant le coup d’envoi et se renouvelle régulièrement : une capture d’écran ne permet pas d’entrer. Un billet ne donne accès qu’une fois ; toute sortie est définitive.';

  @override
  String get pfCgu3c => '3-3 Accès au stade. Une pièce d’identité correspondant au nom du billet peut être demandée. Le Membre respecte le règlement du WAC, les règles de la FRMF, de la LNFP et de la CAF et les consignes de sécurité. Les mineurs non accompagnés de leur tuteur ne sont pas admis.';

  @override
  String get pfCgu3d => '3-4 Annulation et remboursement. Pas de droit de rétractation. Un billet n’est ni repris, ni échangé, ni remboursé, y compris en cas de perte du téléphone, sauf annulation du match. Dans ce cas, seul le prix du billet est remboursé à son détenteur, sur le moyen de paiement utilisé ou sur Wydad Pay, dans un délai maximum de 30 jours après la date prévue. Le Membre est prévenu de toute annulation ou modification par notification et e-mail.';

  @override
  String get pfCgu3e => '3-5 Force majeure. Le WAC n’est pas responsable en cas de force majeure ou de fait d’un tiers : intempéries, grèves, changement de réglementation, suspension de terrain, décision d’une autorité, indisponibilité du stade.';

  @override
  String get pfCgu4 => '4 – Abonnement';

  @override
  String get pfCgu4a => 'La carte d’abonnement, disponible dans le Wallet de l’Application, donne accès aux matchs à domicile du WAC en Botola Pro Inwi pour la saison concernée. Elle est strictement personnelle et suppose que l’identité et l’adresse du souscripteur soient connues. Toute fraude ou atteinte aux règles de sécurité entraîne la résiliation de l’abonnement, sans remboursement et sans préjudice de poursuites. Le WAC peut adapter l’usage des abonnements pour des événements exceptionnels, sans indemnité.';

  @override
  String get pfCgu5 => '5 – Transferts et Ticketplace';

  @override
  String get pfCgu5a => '5-1 Revente. Toute revente de billet en dehors de la Ticketplace est interdite ; un billet revendu ailleurs peut être annulé sans remboursement.';

  @override
  String get pfCgu5b => '5-2 Transfert. Un billet peut être transféré gratuitement à un autre Membre, qui doit l’accepter avant le coup d’envoi ; à défaut, il revient à l’expéditeur, qui peut annuler tant que le transfert n’est pas accepté. Une fois accepté, un nouveau billet est émis au nom du destinataire.';

  @override
  String get pfCgu5c => '5-3 Ticketplace. Service officiel de revente entre Membres, réservé aux billets achetés en billetterie officielle :';

  @override
  String get pfCgu5d => '• le vendeur doit avoir un Wydad Pay, sur lequel le produit de la vente est versé ;';

  @override
  String get pfCgu5e => '• le prix est compris entre le prix payé et deux fois ce prix ;';

  @override
  String get pfCgu5f => '• frais de service : 5 % déduits pour le vendeur, 7 % ajoutés pour l’acheteur ;';

  @override
  String get pfCgu5g => '• l’acheteur dispose de 10 minutes pour payer ; les offres non vendues sont retirées 2 heures avant le match ;';

  @override
  String get pfCgu5h => '• un billet acheté sur la Ticketplace ne peut pas être revendu.';

  @override
  String get pfCgu6 => '6 – Wydad Pay';

  @override
  String get pfCgu6a => 'Wydad Pay est un portefeuille électronique proposé avec Chari Money, établissement de paiement agréé, selon ses propres conditions générales acceptées à l’ouverture du wallet. Le wallet est lié au numéro de téléphone du Membre ; toute opération sortante est validée par un code PIN. Les plafonds par opération dépendent du niveau de vérification : 1 000, 4 000 ou 20 000 MAD.';

  @override
  String get pfCgu7 => '7 – Store, Fan Zone et notifications';

  @override
  String get pfCgu7a => '7-1 Store. Les boutiques du Store sont gérées directement par nos partenaires, selon leurs propres conditions. Pour toute réclamation, le Membre contacte directement la boutique concernée.';

  @override
  String get pfCgu7b => '7-2 Fan Zone. Les jeux sont gratuits et sans obligation d’achat. Les lots sont attribués selon le règlement de chaque jeu et ne peuvent être ni échangés ni revendus.';

  @override
  String get pfCgu7c => '7-3 Notifications. Avec l’accord du Membre, l’Application envoie des notifications push et WhatsApp, modifiables dans Profil > Notifications.';

  @override
  String get pfCgu8 => '8 – Prix, paiement et réclamations';

  @override
  String get pfCgu8a => '8-1 Prix. En dirhams, toutes taxes comprises ; le prix confirmé à la commande est définitif.';

  @override
  String get pfCgu8b => '8-2 Paiement. Par Wydad Pay, carte bancaire ou espèces en agence. Les paiements par carte sont sécurisés par le Centre Monétique Interbancaire (CMI). Le Membre garantit être autorisé à utiliser le moyen de paiement choisi.';

  @override
  String get pfCgu8c => '8-3 Réclamations. Service client : contact@wydadticketing.com, ou Profil > Aide et contact. Toute erreur sur un billet est signalée dans les 48 heures.';

  @override
  String get pfCgu8d => '8-4 Droit applicable. Droit marocain ; tout litige est soumis au tribunal compétent.';

  @override
  String get pfCgu9 => '9 – Données personnelles';

  @override
  String get pfCgu9a => 'Les données collectées (identité, e-mail, téléphone, commandes, billets, transferts, reventes, préférences, appareil connecté) servent à gérer le compte, associer chaque billet à son détenteur, traiter paiements et remboursements, prévenir la fraude et informer le Membre. Elles sont destinées au WAC et à PMG, et transmises aux prestataires techniques et de paiement uniquement pour l’exécution des services.';

  @override
  String get pfCgu9b => 'Conformément à la loi 09-08, vous disposez d’un droit d’accès, de rectification et d’opposition au traitement de vos données personnelles, à exercer depuis Profil > Mes informations ou à contact@wydadticketing.com. Ce traitement a fait l’objet d’une déclaration auprès de la CNDP sous le numéro D-GC-1279/2025.';

  @override
  String get pfCgu9c => 'L’Application utilise des identifiants techniques pour la session, la sécurité et la mesure de son fonctionnement. Les identifiants publicitaires du téléphone ne sont utilisés qu’avec l’accord du Membre.';

  @override
  String get pfTermsPdfSoon => 'La version PDF des conditions sera bientôt disponible.';

  @override
  String get pfTermsTitle => 'Conditions générales d’utilisation et de vente';

  @override
  String get pfTermsDate => 'En vigueur au 22/11/2026';

  @override
  String get pfTermsQuestion => 'Une question ? contact@wydadticketing.com';

  @override
  String get pfWaMessage => 'Je vous contacte depuis l’application Wydad Ticketing.';

  @override
  String get tpBaasFailed => 'Le paiement par carte a échoué.';

  @override
  String get tpBaasCard => 'Carte bancaire Chari';

  @override
  String get tpBaasCardSub => 'Visa, Mastercard · 3D Secure · cartes enregistrées';

  @override
  String get tpBaas3ds => 'Vérification 3D Secure';

  @override
  String get tpNoPaymentMethod => 'Aucun moyen de paiement n\'est disponible pour le moment.';

  @override
  String get bqKappaSoon => 'La boutique Kappa sera bientôt disponible dans l\'application. Restez à l\'écoute !';

  @override
  String get fzSubtitle => 'Jouez, votez et tentez de gagner vos places.';

  @override
  String get fzLive => 'EN DIRECT';

  @override
  String get fzVoteOpen => 'Vote ouvert';

  @override
  String get fzMotmTitle => 'Homme du match';

  @override
  String get fzMotmBadge => 'APRÈS CHAQUE MATCH';

  @override
  String get fzMotmSub => 'Élisez le meilleur joueur du match';

  @override
  String get fzVoteNow => 'Voter maintenant';

  @override
  String get fzSeeResults => 'Voir les résultats';

  @override
  String get fzVote => 'Voter';

  @override
  String get fzQuizTitle => 'Quiz du jour';

  @override
  String get fzQuizBadge => 'TESTEZ-VOUS';

  @override
  String get fzQuizSub => 'Des questions sur le club';

  @override
  String get fzPlay => 'Jouer';

  @override
  String get fzPotmTitle => 'Joueur du mois';

  @override
  String fzPotmBadge(String month) {
    return 'VOTE · $month';
  }

  @override
  String get fzPotmSub => 'Votez pour votre joueur du mois';

  @override
  String get fzPotmSoon => 'Le vote du joueur du mois arrive très bientôt dans l\'application.';

  @override
  String get fzMoreTitle => 'D\'autres jeux arrivent';

  @override
  String get fzMoreSub => 'Pronostics, défis, concours… restez connecté pour ne rien rater.';

  @override
  String fzUnavailable(String game) {
    return '$game n\'est pas disponible pour le moment. Revenez bientôt !';
  }

  @override
  String get fzNoMatchVote => 'Aucun vote n\'est ouvert pour le moment. Le vote de l\'homme du match s\'ouvre pendant chaque match du Wydad.';

  @override
  String tpMatchesRange(String v, String v2, String total) {
    return 'Matchs $v à $v2 sur $total';
  }

  @override
  String get tpBaasNoSavedCard => 'Aucune carte enregistrée sur votre compte. Saisissez votre carte : elle sera enregistrée après le premier paiement réussi.';

  @override
  String get hmDiscover => 'Découvrir';

  @override
  String get hmOfficialPageCaps => '· PAGE OFFICIELLE';

  @override
  String get hmSeeArticle => 'Voir l\'actualité';

  @override
  String get nwFeaturedCaps => 'À LA UNE';

  @override
  String get nwFacebookCaps => 'SUR FACEBOOK';

  @override
  String get nwOfficialCaps => 'ACTU OFFICIELLE';

  @override
  String get tkEventEndedMsg => 'Cet événement est terminé : vous ne pouvez plus revendre ni transférer ces billets.';

  @override
  String get hmEventEndedCaps => 'ÉVÉNEMENT TERMINÉ';

  @override
  String get obSelectHint => 'Cochez des billets pour les transférer ou les revendre';

  @override
  String obSelectedCount(String n) {
    return '$n billet(s) sélectionné(s)';
  }

  @override
  String get obNotTransferable => 'Certains billets sélectionnés ne peuvent pas être transférés.';

  @override
  String get obNotResellable => 'Certains billets sélectionnés ne peuvent pas être revendus.';

  @override
  String get obResellSameCategory => 'Sélectionnez des billets d\'une même catégorie pour les revendre.';

  @override
  String obCannotResellX(String ticket, String reason) {
    return '$ticket ne peut pas être revendu : $reason';
  }

  @override
  String get obReasonEnded => 'l\'événement est terminé.';

  @override
  String get obReasonClosed => 'la revente est fermée (moins de 2 h avant le match).';

  @override
  String get obReasonTicketplace => 'il a été acheté sur la Ticketplace.';

  @override
  String get obReasonSentTransfer => 'vous l\'avez transféré à une autre personne.';

  @override
  String get obReasonOnResale => 'il est déjà en revente.';

  @override
  String get obReasonPrinted => 'il a déjà été imprimé.';

  @override
  String get obReasonUsed => 'il a déjà été utilisé.';

  @override
  String get obReasonTransferPending => 'un transfert est en attente pour ce billet.';

  @override
  String get obReasonTransferRejected => 'son transfert a été refusé.';

  @override
  String get obReasonInvalid => 'ce billet n\'est pas valide.';

  @override
  String wpTransferShareMsg(String amount, String date, String time, String sender) {
    return 'Salut 👋\nJe viens de t\'envoyer $amount sur ton wallet Wydad Pay.\nLe montant est déjà disponible sur ton compte.\n📅 $date à $time\n— $sender\nOuvre Wydad Pay sur l’application Wydad Ticketing.';
  }

  @override
  String get hmHighlightsTitle => 'WAC HIGHLIGHTS';

  @override
  String get hmBook => 'Réserver';

  @override
  String get smPlacementNumbered => 'PLACEMENT NUMÉROTÉ';

  @override
  String smChooseSeatsTitle(String name) {
    return 'Choisir mes sièges : $name';
  }

  @override
  String get smTapBlockToZoom => 'Touchez un bloc pour zoomer';

  @override
  String get smTapAvailableSeats => 'Touchez les sièges disponibles';

  @override
  String get smSeatsChosen => 'Sièges choisis';

  @override
  String get smAvailable => 'Disponible';

  @override
  String get smYourSelection => 'Votre sélection';

  @override
  String get smAlreadyReserved => 'Déjà réservé';

  @override
  String smSelectUpTo(String n) {
    return 'Sélectionnez jusqu’à $n sièges.';
  }

  @override
  String smMaxSeats(String n) {
    return 'Maximum $n sièges par achat. Retirez-en un pour changer.';
  }

  @override
  String get smValidateSeats => 'Valider mes sièges →';

  @override
  String get smChooseSeatsOnMap => 'Choisir mes sièges sur le plan';

  @override
  String get smEditSeats => 'Modifier mes sièges';

  @override
  String get smLoadingMap => 'Chargement du plan…';

  @override
  String get smMapError => 'Impossible de charger le plan des sièges. Réessayez.';

  @override
  String get smSoldOut => 'Complet';

  @override
  String get smUnavailable => 'Indisponible';

  @override
  String get smSalesClosed => 'Vente fermée';

  @override
  String get saleClosedMessage => 'La vente des billets est fermée pour cet événement.';

  @override
  String get smYourCategory => 'Votre catégorie';

  @override
  String get smChooseHint => 'Choisissez dans la liste ou directement sur le plan.';

  @override
  String get smSeats => 'Sièges';

  @override
  String get smTotal => 'Total';

  @override
  String get smValidateSelection => 'Valider ma sélection →';

  @override
  String get smNoSeats => 'Aucun siège disponible sur ce plan.';

  @override
  String smRemoveSeat(String label) {
    return 'Retirer le siège $label';
  }

  @override
  String get smStadiumMap => 'PLAN DU STADE';

  @override
  String get smTapZone => 'Touchez une zone pour la choisir';

  @override
  String get wpSortBy => 'Trier par';

  @override
  String get wpSortNewest => 'Plus récentes';

  @override
  String get wpSortOldest => 'Plus anciennes';

  @override
  String get wpSortAmountDesc => 'Montant décroissant';

  @override
  String get wpSortAmountAsc => 'Montant croissant';

  @override
  String get wpSortCredits => 'Entrées d\'abord';

  @override
  String get wpSortDebits => 'Sorties d\'abord';

  @override
  String get wpSearchOps => 'Rechercher par nom, numéro…';

  @override
  String get wpNoOpMatch => 'Aucune opération ne correspond à votre recherche.';

  @override
  String get wpSortTopups => 'Recharges';

  @override
  String get wpSortGains => 'Gains';

  @override
  String get wpSortResale => 'Revente';

  @override
  String get hmPressAgainToExit => 'Appuyez encore une fois pour quitter';

  @override
  String get tkScannedAtEntry => 'Ce ticket a été scanné à l\'entrée';

  @override
  String get tkPhysicalOnly => 'Veuillez accéder avec votre ticket physique';

  @override
  String get tkPhysicalOnlyHint => 'Le QR code n\'est pas accepté pour cette catégorie : imprimez votre billet ou présentez votre ticket physique à l\'entrée.';

  @override
  String get cmiPrintReceipt => 'Imprimer le reçu';

  @override
  String get btVisitStore => 'Visiter la Boutique';

  @override
  String get btSeeMyTickets => 'Voir mes billets';

  @override
  String kyCurrentLimit(String limit) {
    return 'Ton plafond actuel : $limit';
  }

  @override
  String get kyChooseLevel => 'Pour augmenter le plafond de ton compte, choisis le niveau que tu souhaites';

  @override
  String kyLevelTitle(String level, String limit) {
    return 'Niveau $level : $limit';
  }

  @override
  String kyUpTo(String limit) {
    return 'Tu pourras avoir jusqu\'à $limit dans ton compte';
  }

  @override
  String get kyReq2 => 'CIN + Selfie biométrique (ShareID)';

  @override
  String get kyReq3 => 'CIN + Justificatif de domicile';

  @override
  String get kyReq4 => 'Dossier complet + Revenus';

  @override
  String get kyTime2 => '~2 min';

  @override
  String get kyTime3 => '~24h';

  @override
  String get kyTime4 => 'Sur dossier';

  @override
  String get kyCurrentBadge => 'Niveau actuel';

  @override
  String get kyValidated => 'Validé';

  @override
  String get kyNeedL3 => 'Niveau 3 requis';

  @override
  String get kyHowTo => 'Comment upgrader mon compte ?';

  @override
  String get kyGuideTitle => 'Guide des niveaux et justificatifs :';

  @override
  String get kyGuide2 => 'Niveau 2 (4 000 DH) : vérification biométrique automatisée via ShareID (scan de la CIN recto/verso et selfie en direct en moins de 2 minutes).';

  @override
  String get kyGuide3 => 'Niveau 3 (20 000 DH) : vérification biométrique accompagnée d\'un justificatif de domicile de moins de 3 mois (facture eau, électricité, téléphone ou certificat).';

  @override
  String get kyGuide4 => 'Niveau 4 (100 000 DH) : plafond maximal légal Bank Al-Maghrib. Requiert un compte Niveau 3 préalable et des justificatifs de revenus (bulletin de paie, avis d\'imposition ou bilan).';

  @override
  String get kyStart => 'Commencer';

  @override
  String get kyConnecting => 'Connexion ShareID…';

  @override
  String get kyInReviewTitle => 'Examen en cours';

  @override
  String get kyInReviewText => 'Une demande de mise à niveau est déjà en cours d\'examen par nos équipes. Vous serez notifié dès sa validation.';

  @override
  String get kyMaxTitle => 'Niveau maximal atteint';

  @override
  String get kyMaxText => 'Félicitations ! Votre compte bénéficie déjà du plafond maximal (Niveau 4 : 100 000 DH).';

  @override
  String get kyL4NeedsL3 => 'Le Niveau 4 nécessite que votre compte soit d\'abord validé au Niveau 3.';

  @override
  String get kySuccessTitle => 'Vérification réussie !';

  @override
  String get kyApplying => 'Application de la mise à niveau de votre compte…';

  @override
  String get kyInProgress => 'Vérification en cours… Gardez cette page ouverte.';

  @override
  String get kySubmitted => 'Demande de mise à niveau soumise avec succès.';

  @override
  String get kyErrPrepare => 'Erreur lors de la préparation de la vérification';

  @override
  String get kyRetry => 'Réessayer';

  @override
  String wpTopupOverCap(String room, String level, String cap) {
    return 'Montant trop élevé : avec votre solde actuel, vous pouvez alimenter au maximum $room (plafond niveau $level : $cap).';
  }

  @override
  String wpTopupRoomHelper(String room, String level, String cap) {
    return 'Vous pouvez alimenter jusqu\'à $room · plafond niveau $level : $cap';
  }

  @override
  String wpTopupCapReached(String level, String cap) {
    return 'Plafond du niveau $level atteint ($cap). Mettez à niveau votre compte pour alimenter davantage.';
  }

  @override
  String get kyTryLater => 'Service indisponible. Veuillez réessayer plus tard.';

  @override
  String tpCashplusSub(String fee) {
    return 'Espèces en agence CashPlus · frais $fee %';
  }

  @override
  String get btCashplusNote => 'Le code CashPlus et les instructions sont envoyés à l\'adresse e-mail de votre compte. Réglez le montant en agence sous 16 heures ; les billets seront émis après encaissement.';

  @override
  String btCashplusShare(String ref, String amount) {
    return 'Référence de paiement CashPlus : $ref\nMontant à régler : $amount';
  }

  @override
  String btAgencyShare(String ref, String amount) {
    return 'Référence de paiement en agence : $ref\nMontant à régler : $amount';
  }

  @override
  String get btRefCopied => 'Référence copiée';

  @override
  String get wpChariRefCaps => 'RÉFÉRENCE CHARI';

  @override
  String get wpChariRefCopied => 'Référence Chari copiée';

  @override
  String get wpChariWithdrawCode => 'Code de retrait Chari';

  @override
  String get wpWithdrawCodeCopied => 'Code de retrait copié';

  @override
  String get obReasonReceivedTransfer => 'il a été reçu par transfert : les billets issus d\'un transfert ne peuvent pas être revendus.';

  @override
  String get swTransferNoResell => 'Les billets issus d\'un transfert ne peuvent pas être revendus.';

  @override
  String wpResaleNoteX(String pct) {
    return 'Prix de vente moins les frais de revente ($pct). Le détail est dans « Mes annonces » de la Ticketplace.';
  }

  @override
  String homeHelloX(String name) {
    return 'Bonjour $name';
  }

  @override
  String get homeHello => 'Bonjour,';

  @override
  String get wpTopupClosed => 'On ne peut plus alimenter son compte pour le moment.';

  @override
  String wpTopupOrgLeft(String left) {
    return 'Plus que $left disponibles pour alimenter votre wallet.';
  }

  @override
  String get wlLockedTitle => 'Wydad Pay verrouillé';

  @override
  String get wlLockedText => 'Confirmez votre identité avec votre empreinte, Face ID ou le code de votre téléphone pour accéder à votre wallet.';

  @override
  String get wlUnlock => 'Déverrouiller';

  @override
  String get wlPromptTitle => 'Accéder à Wydad Pay';

  @override
  String get wlPromptSub => 'Confirmez votre identité';

  @override
  String get wlSettingTitle => 'Verrouillage du wallet';

  @override
  String get wlSettingText => 'Empreinte, Face ID ou code du téléphone demandé à chaque ouverture du wallet.';

  @override
  String get wlUnavailable => 'Ajoutez une empreinte, Face ID ou un code de verrouillage sur votre téléphone pour utiliser cette option.';

  @override
  String get wlEnabled => 'Verrouillage du wallet activé';

  @override
  String get wlDisabled => 'Verrouillage du wallet désactivé';

  @override
  String get wlSection => 'Sécurité du wallet';

  @override
  String get trAuthTitle => 'Transférer des billets';

  @override
  String get ntTitle => 'Notifications';

  @override
  String get ntEmpty => 'Aucune notification pour le moment';

  @override
  String get ntEmptySub => 'Les annonces de matchs, billets et Wydad Pay apparaîtront ici.';

  @override
  String get ntMarkAllRead => 'Tout marquer comme lu';

  @override
  String get ntClear => 'Tout effacer';

  @override
  String get ntClearQ => 'Effacer toutes les notifications ?';

  @override
  String get ntCancel => 'Annuler';

  @override
  String get hmMenu => 'Menu';

  @override
  String get hmAssistance => 'Assistance';

  @override
  String get hmChangeLanguage => 'Changer de langue';

  @override
  String get ntOpen => 'Ouvrir';

  @override
  String get ntPermissionDenied => 'Notifications refusées par le téléphone. Autorisez-les dans les paramètres de l\'appli.';

  @override
  String get wnTitle => 'Chants des Winners 2005';

  @override
  String get wnSub => 'Écoutez les chants du virage sur votre plateforme préférée.';

  @override
  String wnListenOn(String app) {
    return 'Écouter sur $app';
  }

  @override
  String get wnBanner => 'Les chants des Winners';

  @override
  String get wnPlaylist => 'Les chants';

  @override
  String get wnNowPlaying => 'En lecture';

  @override
  String get wnLoadError => 'Impossible de charger le contenu pour le moment.';

  @override
  String get wnOpenYoutube => 'Ouvrir dans YouTube';

  @override
  String get wnAlsoOn => 'Aussi sur';

  @override
  String get wpAuthTitle => 'Confirmer l\'opération';

  @override
  String get ytLatestVideos => 'Dernières vidéos';

  @override
  String get homeCreateWallet => 'Créer mon wallet';

  @override
  String get netOffTitle => 'Pas de connexion internet';

  @override
  String get netOffMsg => 'Veuillez activer votre connexion internet (Wi-Fi ou données mobiles), puis réessayer.';

  @override
  String get netOffHome => 'Retour à l\'accueil';

  @override
  String get netOffWaiting => 'L\'application reprendra automatiquement dès le retour d\'internet.';

  @override
  String get tpEditKeptOldPrice => 'Le nouveau prix n’a pas pu être enregistré : votre annonce a été remise en vente à l’ancien prix.';

  @override
  String get tpRepublishFailed2 => 'Le prix n’a pas pu être modifié et l’annonce n’a pas pu être remise en vente. Vos billets sont de nouveau disponibles dans « Mes billets ».';

  @override
  String get btCashplusRefCaps => 'RÉFÉRENCE CASHPLUS';

  @override
  String get btCashplusRefCopied => 'Référence CashPlus copiée';

  @override
  String get wpTransferReceived => 'Transfert reçu';

  @override
  String wpTransferReceivedFrom(String name) {
    return 'Transfert reçu de $name';
  }

  @override
  String get obReasonQrShown => 'Le QR code est affiché : la revente et le transfert ne sont plus possibles.';

  @override
  String get scanOtherTicketDevice => 'Pour accéder aux billets restants, utilisez le téléphone ayant servi au premier scan.';

  @override
  String get scanOtherTicketTitle => 'Commande associée à un autre téléphone';
}
