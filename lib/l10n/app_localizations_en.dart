// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get editProfileTitle => 'Edit Profile';

  @override
  String get firstNameLabel => 'First Name';

  @override
  String get alreadyscannedinotherdevice => 'In an other Mobile device';

  @override
  String get firstNameRequired => 'First name is required';

  @override
  String get firstNameLettersOnly => 'First name must contain only letters';

  @override
  String get firstNameMinLength => 'First name must be at least 2 characters';

  @override
  String get lastNameLabel => 'Last Name';

  @override
  String get lastNameRequired => 'Last name is required';

  @override
  String get lastNameLettersOnly => 'Last name must contain only letters';

  @override
  String get lastNameMinLength => 'Last name must be at least 2 characters';

  @override
  String get emailLabel => 'Email';

  @override
  String get phoneLabel => 'Phone';

  @override
  String get phoneRequired => 'Phone number is required';

  @override
  String get phoneInvalid => 'Phone number must start with 6 or 7 and contain 9 digits';

  @override
  String get phoneHint => '6 12 34 56 78';

  @override
  String get cinLabel => 'ID Card Number';

  @override
  String get cinMinLength => 'Minimum 5 characters';

  @override
  String get currentPasswordLabel => 'Current Password';

  @override
  String get currentPasswordRequired => 'Current password is required to change password';

  @override
  String get newPasswordLabel => 'New Password';

  @override
  String get passwordMinLength => 'Password must be at least 6 characters';

  @override
  String get passwordRequirements => 'Password must contain at least one lowercase letter, one uppercase letter, and one number';

  @override
  String get cancel => 'Cancel';

  @override
  String get save => 'Save';

  @override
  String get deleteAccount => 'Delete Account';

  @override
  String get errorLoadingProfile => 'Error loading profile';

  @override
  String get profileUpdatedSuccess => 'Profile updated successfully';

  @override
  String get updateProfileFailed => 'Failed to update profile';

  @override
  String get errorUpdatingProfile => 'Error updating profile';

  @override
  String get emailCannotBeChanged => 'Email cannot be changed. Contact support for any email address modification.';

  @override
  String get emailCannotBeChangedShort => 'Email cannot be changed';

  @override
  String get lightMode => 'Light Mode';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get french => 'Français';

  @override
  String get arabic => 'عربي';

  @override
  String get english => 'English';

  @override
  String get logout => 'Logout';

  @override
  String enterYour(String label) {
    return 'Enter your $label';
  }

  @override
  String get allCategories => 'All Categories';

  @override
  String get allSizes => 'All Sizes';

  @override
  String get seeMyOrders => 'See my orders';

  @override
  String get store => 'Store';

  @override
  String get storeTitle => 'STORE';

  @override
  String get outOfStock => 'Out of stock';

  @override
  String get addToCart => 'Add to cart';

  @override
  String get viewCart => 'View cart';

  @override
  String get noProductsFound => 'No products found';

  @override
  String get productAddedToCart => 'Product added to cart';

  @override
  String get orderSummary => 'Order Summary';

  @override
  String get verifyItemsBeforeContinuing => 'Verify selected items before continuing:';

  @override
  String get cartIsEmpty => 'Your cart is empty';

  @override
  String get size => 'Size';

  @override
  String get sizeLabel => 'Size:';

  @override
  String get quantity => 'Quantity';

  @override
  String get productsTotal => 'Products total';

  @override
  String get modify => 'Modify';

  @override
  String get continueText => 'Continue';

  @override
  String get deliveryInformation => 'Delivery information';

  @override
  String get fullNameHint => 'Your full name';

  @override
  String get fullAddress => 'Full address';

  @override
  String get addressHint => 'Street, City, Postal code...';

  @override
  String get deliveryType => 'Delivery type';

  @override
  String get casablanca => 'Casablanca';

  @override
  String get otherCities => 'Other cities';

  @override
  String get productsSubtotal => 'Products subtotal';

  @override
  String get deliveryFee => 'Delivery fee';

  @override
  String get total => 'Total';

  @override
  String get back => 'Back';

  @override
  String get finalOrderSummary => 'Final order summary';

  @override
  String get orderedItems => 'Ordered items';

  @override
  String get verifyOrderInfo => 'Please verify all information before confirming your order.';

  @override
  String get pay => 'Pay';

  @override
  String get orderConfirmed => 'Order confirmed!';

  @override
  String get orderSuccessMessage => 'Your order has been placed successfully. You will receive a call to confirm delivery.';

  @override
  String get close => 'Close';

  @override
  String get error => 'Error';

  @override
  String get ok => 'OK';

  @override
  String get unavailableProducts => 'Unavailable products';

  @override
  String get loginRequired => 'Login required';

  @override
  String get loginToAccess => 'Log in to access this feature.';

  @override
  String get login => 'Login';

  @override
  String get noAccountSignUp => 'Don\'t have an account? Sign up';

  @override
  String get productDetails => 'Product Details';

  @override
  String get description => 'Description';

  @override
  String get availableSizes => 'Available sizes';

  @override
  String get fullNameRequired => 'Full name *';

  @override
  String get fullNameLettersOnly => 'Full name must contain only letters';

  @override
  String get fullNameMinLength => 'Full name must be at least 2 characters';

  @override
  String get addressRequired => 'Delivery address is required';

  @override
  String get addressMinLength => 'Address must be more detailed (at least 10 characters)';

  @override
  String get errorLoadingProductDetails => 'Error loading product details';

  @override
  String get confirmDelete => 'Confirm deletion';

  @override
  String get confirmRemoveProduct => 'Do you really want to remove this product from the cart?';

  @override
  String get delete => 'Delete';

  @override
  String get productImage => 'Product image';

  @override
  String get totalAmount => 'Total amount';

  @override
  String get fees => 'Fees';

  @override
  String get delivery => 'Delivery';

  @override
  String get selectSize => 'Select size';

  @override
  String get selectQuantity => 'Select quantity';

  @override
  String get price => 'Price';

  @override
  String get subtotal => 'Subtotal';

  @override
  String get orderNumber => 'Order number';

  @override
  String get orderDate => 'Order date';

  @override
  String get orderStatus => 'Order status';

  @override
  String get paymentMethod => 'Payment method';

  @override
  String get paymentStatus => 'Payment status';

  @override
  String get trackOrder => 'Track order';

  @override
  String get contactSupport => 'Contact support if you think this is an error.';

  @override
  String get termsAndConditions => 'Terms and conditions';

  @override
  String get privacyPolicy => 'Privacy policy';

  @override
  String get aboutUs => 'About us';

  @override
  String get contactUs => 'Contact us';

  @override
  String get faq => 'FAQ';

  @override
  String get help => 'Help';

  @override
  String get settings => 'Settings';

  @override
  String get notifications => 'Notifications';

  @override
  String get language => 'Language';

  @override
  String get theme => 'Theme';

  @override
  String get version => 'Version';

  @override
  String get rateApp => 'Rate app';

  @override
  String get shareApp => 'Share app';

  @override
  String get followUs => 'Follow us';

  @override
  String get search => 'Search';

  @override
  String get filter => 'Filter';

  @override
  String get sort => 'Sort';

  @override
  String get apply => 'Apply';

  @override
  String get reset => 'Reset';

  @override
  String get loading => 'Loading...';

  @override
  String get noData => 'No data';

  @override
  String get retry => 'Retry';

  @override
  String get success => 'Success';

  @override
  String get warning => 'Warning';

  @override
  String get info => 'Info';

  @override
  String get confirm => 'Confirm';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get next => 'Next';

  @override
  String get previous => 'Previous';

  @override
  String get done => 'Done';

  @override
  String get submit => 'Submit';

  @override
  String get update => 'Update';

  @override
  String get create => 'Create';

  @override
  String get edit => 'Edit';

  @override
  String get add => 'Add';

  @override
  String get remove => 'Remove';

  @override
  String get saveChanges => 'Save changes';

  @override
  String get discardChanges => 'Discard changes';

  @override
  String get confirmDeleteAccount => 'Are you sure you want to delete your account? This action cannot be undone.';

  @override
  String get deleteAccountWarning => 'Warning: Deleting your account will permanently lose all your data.';

  @override
  String get accountDeletedSuccess => 'Account deleted successfully';

  @override
  String get accountDeletionFailed => 'Account deletion failed';

  @override
  String get sessionExpired => 'Session expired, please login again';

  @override
  String get networkError => 'Network error, please check your internet connection';

  @override
  String get serverError => 'Server error';

  @override
  String get unauthorized => 'Unauthorized, please login';

  @override
  String get forbidden => 'You don\'t have permission to access this resource';

  @override
  String get notFound => 'Resource not found';

  @override
  String get validationError => 'Validation error';

  @override
  String get uploadImage => 'Upload image';

  @override
  String get takePhoto => 'Take photo';

  @override
  String get chooseFromGallery => 'Choose from gallery';

  @override
  String get cameraPermissionRequired => 'Camera permission required';

  @override
  String get galleryPermissionRequired => 'Gallery permission required';

  @override
  String get home => 'Home';

  @override
  String get events => 'Events';

  @override
  String get profile => 'Profile';

  @override
  String get comingSoon => 'Coming Soon';

  @override
  String get shopUnderMaintenance => 'The shop is currently under maintenance.';

  @override
  String get upcoming => 'Coming';

  @override
  String get past => 'Past';

  @override
  String get all => 'All';

  @override
  String get noEventsAvailable => 'No events available!';

  @override
  String get closedOn => 'Closed on';

  @override
  String get startsOn => 'Starts on';

  @override
  String get closed => 'Closed';

  @override
  String get buy => 'Buy';

  @override
  String get vote => 'Vote';

  @override
  String get myTickets => 'My Tickets';

  @override
  String get ticket => 'Ticket';

  @override
  String get maxPerOrder => 'Max per order:';

  @override
  String get buyTickets => 'Buy Tickets';

  @override
  String get eventNotFound => 'Event not found!';

  @override
  String get pleaseTryAgainLater => 'Please try again later';

  @override
  String get eventClosed => 'Event Closed';

  @override
  String get eventClosedMessage => 'This event is no longer accepting new reservations.';

  @override
  String get availableTickets => 'Available Tickets';

  @override
  String get selectNumberOfTickets => 'Select the number of tickets you want';

  @override
  String get proceedToPayment => 'Proceed to payment';

  @override
  String get personalInformation => 'Personal Information';

  @override
  String get enterPersonalInfoToFinalizeOrder => 'Please enter your information to finalize your order';

  @override
  String get fullNameInvalid => 'Invalid full name (min. 4 letters, at least 2 words, no numbers)';

  @override
  String get cinRequired => 'National ID Card (CIN) *';

  @override
  String get cinHint => 'Ex: BK122456';

  @override
  String get cinInvalid => 'Invalid CIN: must start with 1-2 letters, followed by at least 5 digits';

  @override
  String get orderNumberMissing => 'Error: missing order number';

  @override
  String get orderCreationFailed => 'Order creation failed';

  @override
  String get orderCreationError => 'Error creating order';

  @override
  String get connectionError => 'Connection error. Please try again.';

  @override
  String get categoryRestriction => 'Category Restriction';

  @override
  String get categoryRestrictionMessage => 'You can only purchase one ticket category. Please reset the quantity of your previous ticket to 0 to add this one.';

  @override
  String get event => 'event';

  @override
  String get forgotPassword => 'Forgot password?';

  @override
  String get enterEmailToReceiveCode => 'Enter your email address to receive a reset code.';

  @override
  String get sendCode => 'Send Code';

  @override
  String get enterCodeAndNewPassword => 'Enter the code received by email and your new password.';

  @override
  String get resetCode => 'Reset Code';

  @override
  String get newPassword => 'New Password';

  @override
  String get confirmPassword => 'Confirm password';

  @override
  String get resetPassword => 'Reset Password';

  @override
  String get changeEmail => 'Change email';

  @override
  String get resetCodeInfo => 'The reset code is valid for 1 hour. Make sure to check your inbox and spam folder.';

  @override
  String get emailRequired => 'Email is required';

  @override
  String get invalidEmail => 'Please enter a valid email address';

  @override
  String get resetCodeRequired => 'Reset code is required';

  @override
  String get resetCodeLength => 'The code must contain 6 digits';

  @override
  String get resetCodeDigitsOnly => 'The code must contain only digits';

  @override
  String get passwordRequired => 'Password is required';

  @override
  String get confirmPasswordRequired => 'Password confirmation is required';

  @override
  String get passwordsDoNotMatch => 'Passwords do not match';

  @override
  String get codeSentToEmail => 'Code sent to your email';

  @override
  String get errorSendingCode => 'Error sending code';

  @override
  String get passwordResetSuccess => 'Password reset successfully';

  @override
  String get errorResettingPassword => 'Error resetting password';

  @override
  String get email => 'email';

  @override
  String get order => 'Order';

  @override
  String get tickets => 'Tickets';

  @override
  String get noOrdersFound => 'No orders found';

  @override
  String get noOrdersForThisEvent => 'You haven\'t placed any orders for this event yet.';

  @override
  String get ordersFor => 'Orders for';

  @override
  String get myOrders => 'My Orders';

  @override
  String get endedOn => 'Ended on';

  @override
  String get ticketPlural => 'ticket(s)';

  @override
  String get forYou => 'For you';

  @override
  String get transfer => 'Transfer';

  @override
  String get transferPending => 'Transfer pending';

  @override
  String get transferAccepted => 'Transfer accepted';

  @override
  String get transferRejected => 'Transfer rejected';

  @override
  String get transferred => 'Transferred';

  @override
  String get registerTitle => 'Register';

  @override
  String get emailAddress => 'Email address';

  @override
  String get firstName => 'First name';

  @override
  String get lastName => 'Last name';

  @override
  String get password => 'Password';

  @override
  String get registerButton => 'REGISTER';

  @override
  String get registrationError => 'Registration Error';

  @override
  String get registrationSuccess => 'Registration successful!';

  @override
  String get verifyEmailMessage => 'Please check your email to activate your account before logging in.';

  @override
  String get registrationErrorGeneric => 'An error occurred during registration.';

  @override
  String get internetConnectionError => 'Internet connection problem. Please check your connection.';

  @override
  String get loginToAccount => 'Login to your account';

  @override
  String get loginButton => 'LOGIN';

  @override
  String get guestAccess => 'ACCESS AS GUEST';

  @override
  String get noAccount => 'Don\'t have an account? ';

  @override
  String get signUp => 'Sign up';

  @override
  String get loginError => 'Login Error';

  @override
  String get loginSuccess => 'Login successful!';

  @override
  String get invalidServerResponse => 'Invalid server response';

  @override
  String get incorrectCredentials => 'Incorrect credentials';

  @override
  String get details => 'DETAILS';

  @override
  String get cannotOpenWebsite => 'Unable to open website';

  @override
  String get productNotFound => 'Product not found';

  @override
  String get failedToLoadProductDetails => 'Failed to load product details';

  @override
  String get noDescriptionAvailable => 'No description available';

  @override
  String get categories => 'Categories';

  @override
  String get manOfTheMatch => 'MAN OF THE MATCH';

  @override
  String get voteManOfTheMatch => 'VOTE MAN OF THE MATCH';

  @override
  String get errorLoadingData => 'Error loading data';

  @override
  String get failedToLoadEventDetails => 'Failed to load event details';

  @override
  String get failedToLoadPlayers => 'Failed to load players';

  @override
  String get loginRequiredToVote => 'You need to be logged in to vote';

  @override
  String get failedToSubmitVote => 'Failed to submit vote';

  @override
  String get errorSubmittingVote => 'Error submitting vote';

  @override
  String get alreadyVotedForEvent => 'You have already submitted a vote for this event';

  @override
  String get alreadySelectedPlayer => 'You have already selected a player';

  @override
  String get confirmVote => 'Confirm your vote';

  @override
  String get voteFor => 'Do you want to vote for';

  @override
  String get voteConfirmationMessage => 'By confirming, your vote will be immediately submitted and cannot be modified.';

  @override
  String get confirmAndSubmit => 'Confirm and Submit';

  @override
  String get addCommentOptional => 'Add a comment (optional)';

  @override
  String get yourComment => 'Your comment...';

  @override
  String get skip => 'Skip';

  @override
  String get votedForPlayer => 'Voted';

  @override
  String get voted => 'Voted';

  @override
  String get thankYouForVote => 'Thank you for voting!';

  @override
  String get youVotedFor => 'You voted for';

  @override
  String get unknown => 'Unknown';

  @override
  String get unknownPlayer => 'Unknown player';

  @override
  String get nationality => 'Nationality';

  @override
  String get age => 'Age';

  @override
  String get notAvailable => 'N/A';

  @override
  String get yearsOld => 'years old';

  @override
  String get votes => 'votes';

  @override
  String get loginToVote => 'Log in to vote';

  @override
  String get eventFinishedVotesClosed => 'Event finished - Voting is closed';

  @override
  String get alreadyVotedForEventMessage => 'You have already submitted a vote for this event. Thank you for your participation!';

  @override
  String get onlyOneVoteAllowed => 'You can only vote for one player.';

  @override
  String get substitutes => 'Substitutes';

  @override
  String get players => 'Players';

  @override
  String get number => 'No.';

  @override
  String get youVoted => 'You voted';

  @override
  String get seeSubstitutes => 'SEE SUBSTITUTES';

  @override
  String get alreadyVotedMessage => 'You have already submitted a vote for this event. Thank you for your participation!';

  @override
  String get loginToVoteMessage => 'Log in to vote for your favorite player';

  @override
  String get manOfTheMatchUnavailable => 'Man of the match unavailable';

  @override
  String get manOfTheMatchUnavailableMessage => 'Data is not available for this event';

  @override
  String get infoTapPlayer => 'Tap on a player to see their details';

  @override
  String get infoVoteFavorite => 'Vote for your favorite player (1 vote only)';

  @override
  String get infoAddComment => 'Add a comment (optional)';

  @override
  String get infoTopThree => 'The top 3 players are on the podium';

  @override
  String get infoSingleVote => 'Single and definitive vote';

  @override
  String get infoVotingOpen => 'Voting is open until the end of the match';

  @override
  String get gotIt => 'Got it';

  @override
  String get ticketPendingAcceptance => 'Ticket pending acceptance';

  @override
  String get noTicketsAvailable => 'No tickets available';

  @override
  String get transferInProgress => 'Transfer in progress...';

  @override
  String get transferredSuccessfullyTo => 'transferred successfully to';

  @override
  String get transferError => 'Transfer error';

  @override
  String get enterRecipientEmail => 'Please enter the email address of the person you want to transfer your tickets to';

  @override
  String get emailExample => 'example@mail.com';

  @override
  String get enterValidEmail => 'Please enter a valid email.';

  @override
  String get userNotFound => 'User not found';

  @override
  String get userNotFoundMessage => 'We couldn\'t find the user';

  @override
  String get inviteQuestion => 'Would you like to invite them?';

  @override
  String get invite => 'Invite';

  @override
  String get invitationSentSuccess => 'Invitation sent successfully';

  @override
  String get invitationError => 'Invitation error';

  @override
  String get confirmationSend => 'Confirmation of sending';

  @override
  String get aboutToSend => 'You are about to send';

  @override
  String get irreversibleAction => 'This action is irreversible.';

  @override
  String get continueQuestion => 'Do you want to continue?';

  @override
  String get selected => 'Selected';

  @override
  String get select => 'Select';

  @override
  String get transferTickets => 'TRANSFER TICKETS';

  @override
  String get eventEnded => 'Event Ended';

  @override
  String get qrCodeNotAuthorized => 'QR code access is not authorized for this ticket category';

  @override
  String get ticketAlreadyUsed => 'This ticket has already been used';

  @override
  String get ticketAlreadyTransferred => 'This ticket has already been transferred';

  @override
  String get usePhysicalTicket => 'Please use your physical ticket';

  @override
  String get qrCodeWillAppearBeforeMatch => 'Your ticket QR code will appear before the match';

  @override
  String get qrCodeNotAvailableForCategory => 'QR code is not available for this ticket category';

  @override
  String get receivedTransferPending => 'You have received a ticket transfer. Please accept or decline.';

  @override
  String get ticketNotTransferable => 'Non-transferable ticket';

  @override
  String get ticketStatus => 'Ticket status';

  @override
  String get statusNotPrinted => 'Not printed';

  @override
  String get statusPrinted => 'Printed';

  @override
  String get statusTransferred => 'Transferred';

  @override
  String get statusUsed => 'Already used';

  @override
  String get statusUnknown => 'Unknown';

  @override
  String get eventStartsIn => 'Event starts in:';

  @override
  String get eventOngoing => 'Event ongoing';

  @override
  String get invalidDate => 'Invalid date';

  @override
  String get days => 'days';

  @override
  String get hours => 'h';

  @override
  String get min => 'min';

  @override
  String get sec => 's';

  @override
  String get at => 'at';

  @override
  String get gate => 'GATE';

  @override
  String get access => 'ACCESS';

  @override
  String get block => 'BLOCK';

  @override
  String get seat => 'SEAT';

  @override
  String get category => 'Category';

  @override
  String get used => 'USED';

  @override
  String get acceptTransfer => 'Accept transfer';

  @override
  String get rejectTransfer => 'Reject transfer';

  @override
  String get transferAcceptedSuccess => 'Transfer accepted successfully';

  @override
  String get acceptTransferError => 'Error during acceptance';

  @override
  String get rejectTransferError => 'Error during rejection';

  @override
  String get noTicketFound => 'No ticket found';

  @override
  String get loadingError => 'Loading error';

  @override
  String get transferredTicketWillAppearAfterAcceptance => 'The transferred ticket will only appear after the recipient has accepted it';

  @override
  String get acceptingTransfer => 'Accepting transfer...';

  @override
  String get rejectingTransfer => 'Rejecting transfer...';

  @override
  String get accept => 'ACCEPT';

  @override
  String get reject => 'REJECT';

  @override
  String get transferInformation => 'Transfer information';

  @override
  String get from => 'From';

  @override
  String get numberOfTickets => 'Number of tickets';

  @override
  String get unknownError => 'Unknown error';

  @override
  String get transferRejectedSuccess => 'Transfer rejected successfully';

  @override
  String get pendingTransferReceived => 'You have received a pending transfer.';

  @override
  String get myTransfers => 'My transfers';

  @override
  String get loadingTransfers => 'Loading your transfers...';

  @override
  String get userNotConnected => 'User not connected. Please reconnect.';

  @override
  String get unknownDate => 'Unknown date';

  @override
  String get statusPending => 'Pending';

  @override
  String get statusAccepted => 'Accepted';

  @override
  String get statusRejected => 'Rejected';

  @override
  String get noTransfersSent => 'No transfers sent';

  @override
  String get noTransfersSentMessage => 'Tickets you have transferred will appear here';

  @override
  String get totalTransfers => 'Total transfers';

  @override
  String get accepted => 'Accepted';

  @override
  String get pending => 'Pending';

  @override
  String get rejected => 'Rejected';

  @override
  String get recipient => 'Recipient';

  @override
  String get winTickets => 'Win Tickets';

  @override
  String get noQuizAvailableToday => 'No quiz available today';

  @override
  String get unableToLoadQuizzes => 'Unable to load quizzes';

  @override
  String get alreadyParticipated => 'You have already participated';

  @override
  String get alreadyParticipatedMessage => 'You have already participated in this quiz.';

  @override
  String get missingInformation => 'Missing information';

  @override
  String get loginToSaveScore => 'Log in to save your score';

  @override
  String get yourScoreOf => 'Your score is';

  @override
  String get hasBeenSaved => 'has been saved';

  @override
  String get scoreNotSaved => 'Your score could not be saved because you already played the quiz today.';

  @override
  String get easy => 'Easy';

  @override
  String get medium => 'Medium';

  @override
  String get hard => 'Hard';

  @override
  String get expert => 'Expert';

  @override
  String get veryGood => 'Very good';

  @override
  String get notBad => 'Not bad';

  @override
  String get studyMore => 'Study more';

  @override
  String get keepGoing => 'Keep it up';

  @override
  String get winnersList => 'Winners list';

  @override
  String get youParticipatedInQuiz => 'You participated in the quiz';

  @override
  String get ticketsWillBeTransferred => 'We will automatically transfer tickets to rewarded participants';

  @override
  String get questions => 'Questions';

  @override
  String get levels => 'Levels';

  @override
  String get minutes => 'Minutes';

  @override
  String get secondsPerQuestion => '20 sec per question';

  @override
  String get questionsToTestYourKnowledge => 'questions to test your knowledge';

  @override
  String get sponsor => 'Sponsor';

  @override
  String get thisQuizIsSponsoredBy => 'This quiz is sponsored by';

  @override
  String get youHaveAlreadyParticipated => 'You have already participated in this quiz';

  @override
  String get startQuiz => 'Start quiz';

  @override
  String get first => '1st';

  @override
  String get second => '2nd';

  @override
  String get third => '3rd';

  @override
  String get fourth => '4th';

  @override
  String get fifth => '5th';

  @override
  String get th => 'th';

  @override
  String get place => 'place';

  @override
  String get correctAnswer => 'Correct answer';

  @override
  String get wrongAnswer => 'Wrong answer';

  @override
  String get results => 'RESULTS';

  @override
  String get errorLoadingOrders => 'Error loading orders';

  @override
  String get failedToLoadOrderDetails => 'Failed to load order details';

  @override
  String get orderDeletedSuccess => 'Order deleted successfully';

  @override
  String get failedToDeleteOrder => 'Failed to delete order';

  @override
  String get errorDeletingOrder => 'Error deleting order';

  @override
  String get statusNotProcessed => 'Not processed';

  @override
  String get statusProcessing => 'Processing';

  @override
  String get statusProcessed => 'Processed';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get statusNotPaid => 'Not paid';

  @override
  String get statusPaid => 'Paid';

  @override
  String get errorLoadingOrderDetails => 'Error loading order details';

  @override
  String get ordersWillAppearHere => 'Your orders will appear here';

  @override
  String get goToStore => 'Go to store';

  @override
  String get inProgress => 'In progress';

  @override
  String get delivered => 'Delivered';

  @override
  String get items => 'items';

  @override
  String get viewDetails => 'View details';

  @override
  String get orderDetails => 'Order details';

  @override
  String get createdOn => 'Created on';

  @override
  String get paidOn => 'Paid on';

  @override
  String get noItemsFound => 'No items found';

  @override
  String get unknownProduct => 'Unknown product';

  @override
  String get unit => 'unit';

  @override
  String get payNow => 'Pay now';

  @override
  String get whatWouldYouLikeToDo => 'What would you like to do?';

  @override
  String get chooseAnOptionBelow => 'Choose an option below';

  @override
  String get featureComingSoon => 'This feature will be available soon.';

  @override
  String get news => 'News';

  @override
  String get quiz => 'Quiz';

  @override
  String get loginToAccessQuiz => 'You need to be logged in to access the quiz.';

  @override
  String get logoutConfirmation => 'Are you sure you want to log out?';

  @override
  String get paymentSuccess => 'Payment Successful';

  @override
  String get paymentSuccessful => 'Payment Successful!';

  @override
  String get amount => 'Amount';

  @override
  String get paymentType => 'Payment type';

  @override
  String get viewMyOrders => 'View my orders';

  @override
  String get continueShoppingMessage => 'Continue your experience and visit the official WAC store';

  @override
  String get cmiPayment => 'Secure Payment';

  @override
  String get connectingToPaymentGateway => 'Connecting to payment gateway...';

  @override
  String get paymentAcceptedMessage => 'Your payment has been successfully accepted.';

  @override
  String get visitStore => 'Visit the Store';

  @override
  String get browserInitError => 'Browser initialization error';

  @override
  String get browserNotInitialized => 'Browser not initialized';

  @override
  String get unexpectedCmiResponse => 'Unexpected CMI response';

  @override
  String get paymentLoadError => 'Error loading payment';

  @override
  String get initializingBrowser => 'Initializing browser...';

  @override
  String get paymentConfirmed => 'Payment Confirmed!';

  @override
  String get paymentProcessedSuccess => 'Your payment has been processed successfully';

  @override
  String get orderNumberTitle => 'Order number';

  @override
  String get orderIdTitle => 'Order ID';

  @override
  String get amountTitle => 'Amount';

  @override
  String get paymentDate => 'Payment date';

  @override
  String get orderProcessedSuccess => 'Your store order has been processed successfully.';

  @override
  String get backToHome => 'Back to home';

  @override
  String get byPmg => 'By PMG';

  @override
  String get ticketAlreadyScanned => 'Ticket already scanned';

  @override
  String get scannedFromOtherDevice => 'This ticket was scanned from another device. Connect from Your proper Device';

  @override
  String get scanDate => 'Scan date';

  @override
  String get scanDoor => 'Scan door';

  @override
  String get scanDevice => 'Device';

  @override
  String get otherDevice => 'Other device';

  @override
  String get unknownDoor => 'Unknown door';

  @override
  String get shareMyProfile => 'Share my profile';

  @override
  String get myProfile => 'My profile';

  @override
  String get scanToGetContact => 'Scan this code to get my contact information';

  @override
  String get shareProfile => 'Share';

  @override
  String shareProfileMessage(String email) {
    return 'Hello, to transfer tickets to me, here is my profile on the Wydad Ticketing app : $email';
  }

  @override
  String get whatsappNotInstalled => 'WhatsApp is not installed on your device';

  @override
  String get user => 'User';

  @override
  String get phone => 'Phone';

  @override
  String get scanQRCode => 'Scan QR code';

  @override
  String get positionQRCodeInFrame => 'Position the QR code in the frame';

  @override
  String get invalidEmailFormat => 'Invalid email format';

  @override
  String get userNotInOrganization => 'This user does not belong to your organization';

  @override
  String get errorCheckingEmail => 'Error checking email';

  @override
  String get individualTicketInfo => 'Ticket is individual. Any person accompanying a child must purchase a ticket for them.';

  @override
  String get confirmTransfer => 'Confirm Transfer';

  @override
  String get to => 'to';

  @override
  String get confirmTransferButton => 'Yes, Transfer';

  @override
  String get confirmTransferQuestion => 'Are you sure you want to proceed with this transfer?';

  @override
  String get day => 'day';

  @override
  String get day_plural => 'days';

  @override
  String get hour => 'hour';

  @override
  String get hour_plural => 'hours';

  @override
  String get minute => 'minute';

  @override
  String get minute_plural => 'minutes';

  @override
  String get justNow => 'just now';

  @override
  String get emailVerifiedSuccessfully => '✅ Email verified successfully';

  @override
  String get selectForTransfer => 'Select for transfer';

  @override
  String get scannedAtBarrier => 'Scanned at barrier';

  @override
  String get scannedAtDoor => 'Scanned at door';

  @override
  String get updateRequired => 'Update Required';

  @override
  String get updateRequiredMessage => 'A new version of the application is available. Please update to continue.';

  @override
  String get updateNow => 'Update now';

  @override
  String get alreadyConnected => 'You are already connected on another device.';

  @override
  String get alreadyConnectedMessage => 'You are already connected on another device.';

  @override
  String get disconnectInstructions => 'To reconnect, go to the site Wydad.ticketing.ma, then go to My Profile -> Security -> Log out from all devices.';

  @override
  String get checkBackLater => 'Check back later';

  @override
  String get ongoing => 'Ongoing';

  @override
  String get cartTitle => 'Cart';

  @override
  String get sizeGuide => 'Size guide';

  @override
  String get deliveryHomeMorocco => 'Home delivery across Morocco';

  @override
  String get deliveryAndPayment => 'Delivery and payment';

  @override
  String get deliveryAddress => 'Delivery address';

  @override
  String get estimatedDelivery => 'Estimated delivery';

  @override
  String get payWith => 'Pay with';

  @override
  String get balance => 'Balance';

  @override
  String get bankCard => 'Bank card';

  @override
  String get totalInclDelivery => 'Total, delivery included';

  @override
  String get payOrder => 'Pay order';

  @override
  String get wydadAc => 'WYDAD AC';

  @override
  String get officialTicketing => 'OFFICIAL TICKETING';

  @override
  String get eventsTitle => 'EVENTS';

  @override
  String get reserveSeats => 'Book your seats and subscription';

  @override
  String get reserve => 'Book';

  @override
  String get wydadPay => 'WYDAD PAY';

  @override
  String get walletTagline => 'Top up, transfer, pay';

  @override
  String get activate => 'Activate';

  @override
  String get balanceLabel => 'Balance';

  @override
  String get ticketplace => 'TICKETPLACE';

  @override
  String get ticketplaceSub => 'Resale between fans';

  @override
  String get storeSub => 'Jerseys and official products';

  @override
  String get newsSub => 'All the club\'s news';

  @override
  String get fanZone => 'FAN ZONE';

  @override
  String get fanZoneSub => 'Quiz, votes, man of the match';

  @override
  String get chooseStore => 'Choose a store';

  @override
  String get chooseStoreSubtitle => 'Select the official Wydad AC store';

  @override
  String get kappaSubtitle => 'Official Kappa store';

  @override
  String get wacBrand => 'WAC BRAND';

  @override
  String get wacBrandSubtitle => 'wacofficialbrand.com';

  @override
  String get ticketplaceLabel => 'Ticketplace';

  @override
  String get howToTopUpQuestion => 'How would you like to top up your account?';

  @override
  String currentBalanceFormat(String balance) {
    return 'Current balance: $balance MAD';
  }

  @override
  String get bankCardMethod => 'Bank card';

  @override
  String get bankCardMethodSubtitle => 'Top up using your bank card';

  @override
  String get bankTransferMethod => 'Bank transfer';

  @override
  String get bankTransferMethodSubtitle => 'Top up via bank transfer';

  @override
  String get cashAtAgency => 'Cash at an agency';

  @override
  String get cashAgencyMethodSubtitle => 'Top up at an agency';

  @override
  String get topUpMyAccount => 'Top up my account';

  @override
  String get bankTransferTitle => 'Bank transfer';

  @override
  String get bankTransferDescription => 'Make a bank transfer to your Wydad Pay account.';

  @override
  String get ribCopied => 'Bank details copied';

  @override
  String get copyRib => 'Copy RIB';

  @override
  String get share => 'Share';

  @override
  String get shareComingSoon => 'Sharing feature coming soon';

  @override
  String get addBankAccount => 'Add a bank account';

  @override
  String get addBankAccountDescription => 'Add a bank account in your name to perform transactions.';

  @override
  String get accountName => 'Account name';

  @override
  String get accountNameHint => 'E.g. My bank account';

  @override
  String ribWithLength(String length) {
    return 'Bank account number ($length digits)';
  }

  @override
  String get ribHint => 'Enter your bank account number';

  @override
  String get associatedPhoneNumber => 'Associated phone number';

  @override
  String get phoneNumberHint => 'E.g. 0612345678';

  @override
  String get accountNameRequired => 'Account name is required';

  @override
  String get ribMustContain24Digits => 'The bank account number must contain 24 digits';

  @override
  String get phoneNumberRequired => 'Phone number is required';

  @override
  String get addFailed => 'Failed to add account';

  @override
  String get saveBankAccount => 'Save this account';

  @override
  String get deleteAccountConfirmationTitle => 'Delete this account?';

  @override
  String deleteAccountConfirmationMessage(String name) {
    return 'Are you sure you want to delete the account \"$name\"?';
  }

  @override
  String get deleteFailed => 'Failed to delete account';

  @override
  String get noBankAccount => 'No bank account registered';

  @override
  String get noBankAccountDescription => 'Add an account in your name to receive transfers and make withdrawals.';

  @override
  String get myBankAccounts => 'My bank accounts';

  @override
  String get defaultAccountName => 'My account';

  @override
  String ribMaskedFormat(String rib) {
    return '•••• $rib';
  }

  @override
  String get myWalletRib => 'My Wydad Pay bank details';

  @override
  String get accountHolder => 'Account holder';

  @override
  String get defaultAccountHolder => 'Account holder';

  @override
  String get bank => 'Bank';

  @override
  String get defaultBank => 'Bank';

  @override
  String get transferInfo1 => 'Use these bank details to transfer money to your Wydad Pay wallet.';

  @override
  String get transferInfo2 => 'Check the bank details before confirming your transfer.';

  @override
  String get transferInfo3 => 'The time required to receive the transfer depends on your bank.';

  @override
  String get walletTransferInvalidPhone => 'Invalid phone number';

  @override
  String get walletTransferMinimumAmount => 'The minimum amount is 10 MAD';

  @override
  String get walletTransferPinFourDigits => 'The PIN must contain 4 digits';

  @override
  String get walletTransferFailed => 'Transfer failed. Please try again.';

  @override
  String get walletTransferSuccess => 'Transfer completed successfully';

  @override
  String get walletTransferTitle => 'Money transfer';

  @override
  String get walletTransferRecipientQuestion => 'Who would you like to send money to?';

  @override
  String get walletTransferRecipientWalletActive => 'The recipient must have an active Wydad Pay account.';

  @override
  String get walletTransferPhoneNumber => 'Phone number';

  @override
  String get walletTransferContinue => 'Continue';

  @override
  String get walletTransferAmountToSend => 'Amount to send';

  @override
  String get walletTransferOptionalMessage => 'Optional message';

  @override
  String get walletTransferNoteHint => 'Add a message';

  @override
  String get walletTransferYouSend => 'You send';

  @override
  String get walletTransferBeneficiary => 'Recipient';

  @override
  String get walletTransferMessage => 'Message';

  @override
  String get walletTransferEnterPin => 'Enter your PIN';

  @override
  String get walletTransferConfirm => 'Confirm transfer';

  @override
  String get walletTransferCreditSent => 'Your transfer has been sent successfully';

  @override
  String get walletTransferDate => 'Date';

  @override
  String get walletTransferPhone => 'Phone';

  @override
  String get walletTransferReference => 'Reference';

  @override
  String get walletTransferBackToWallet => 'Back to wallet';

  @override
  String walletTransferToRecipient(String recipient) {
    return 'Transfer to $recipient';
  }

  @override
  String get walletWithdrawMyWydadPayAccount => 'My Wydad Pay account';

  @override
  String get walletWithdrawBankAccount => 'Bank account';

  @override
  String get walletWithdrawNoBankAccount => 'No bank account registered';

  @override
  String get walletWithdrawPinFourDigits => 'The PIN must contain 4 digits';

  @override
  String get walletWithdrawMinimumAmount => 'The minimum amount is 50 MAD';

  @override
  String get walletWithdrawInsufficientBalance => 'Insufficient balance';

  @override
  String get walletWithdrawTransferFailed => 'Bank transfer failed. Please try again.';

  @override
  String get walletWithdrawDeleteAccountTitle => 'Delete this bank account?';

  @override
  String walletWithdrawDeleteAccountMessage(String name) {
    return 'Are you sure you want to delete the account \"$name\"?';
  }

  @override
  String get walletWithdrawCancel => 'Cancel';

  @override
  String get walletWithdrawDelete => 'Delete';

  @override
  String get walletWithdrawDeleteFailed => 'Failed to delete account';

  @override
  String get walletWithdrawBankTitle => 'Withdraw to a bank account';

  @override
  String get walletWithdrawDestinationAccount => 'Destination account';

  @override
  String get walletWithdrawAddAnotherAccount => 'Add another account';

  @override
  String get walletWithdrawAmount => 'Withdrawal amount';

  @override
  String walletWithdrawBalance(String amount) {
    return 'Balance: $amount MAD';
  }

  @override
  String get walletWithdrawEstimatedReception => 'Estimated arrival';

  @override
  String get walletWithdrawEnterPin => 'Enter your PIN';

  @override
  String walletWithdrawButton(String amount) {
    return 'Withdraw $amount MAD';
  }

  @override
  String get walletWithdrawInMyName => 'In my name';

  @override
  String walletWithdrawRib(String rib) {
    return 'Bank details: $rib';
  }

  @override
  String get walletWithdrawDefault => 'Default';

  @override
  String get walletWithdrawEmptyAccounts => 'No bank account available';

  @override
  String get walletWithdrawTransferSent => 'Your withdrawal request has been sent';

  @override
  String walletWithdrawToAccount(String name) {
    return 'To account $name';
  }

  @override
  String get walletWithdrawStatus => 'Status';

  @override
  String get walletWithdrawProcessing => 'Processing';

  @override
  String get walletWithdrawDate => 'Date';

  @override
  String get walletWithdrawEstimatedReceptionLabel => 'Estimated processing time';

  @override
  String get walletWithdrawEstimatedReceptionValue => 'Depending on bank processing times';

  @override
  String get walletWithdrawBackToWallet => 'Back to wallet';

  @override
  String get walletWithdrawCashTitle => 'Cash withdrawal';

  @override
  String get walletWithdrawAmountToWithdraw => 'Amount to withdraw';

  @override
  String walletWithdrawCashBalance(String balance) {
    return 'Balance: $balance MAD';
  }

  @override
  String get walletWithdrawCashDescription => 'Withdraw your money at any Chaabi Cash, Damane Cash or Tashilat agency.';

  @override
  String get walletWithdrawFailed => 'Withdrawal failed. Please try again.';

  @override
  String get walletWithdrawConnectionError => 'Connection error. Please try again.';

  @override
  String get walletWithdrawAgencyInstructions => 'Show this code and your national ID at the counter to collect your money.';

  @override
  String get walletWithdrawGetCode => 'Get my withdrawal code';

  @override
  String get walletWithdrawCodeInstructions => 'Show this code and your national ID at the counter to collect your money.';

  @override
  String get walletWithdrawCodeLabel => 'WITHDRAWAL CODE';

  @override
  String get walletWithdrawAmountLabel => 'Amount';

  @override
  String get walletWithdrawBlockedAmountInfo => 'The amount is reserved from your balance. If you do not withdraw it before it expires, it will be returned to your balance.';

  @override
  String get walletWithdrawBackToHome => 'Back to home';

  @override
  String get walletWithdrawChooseMethod => 'Choose your withdrawal method';

  @override
  String walletWithdrawAvailableBalance(String balance) {
    return 'Available balance: $balance MAD';
  }

  @override
  String get walletWithdrawBankSubtitle => 'Receive the money in your bank account';

  @override
  String get walletWithdrawCashAgency => 'Cash withdrawal';

  @override
  String get walletWithdrawCashSubtitle => 'Withdraw money at a partner agency';

  @override
  String get walletWithdrawTitle => 'Withdraw money';

  @override
  String get quizLoading => 'Loading quiz...';

  @override
  String quizQuestionProgress(String current, String total) {
    return 'Question $current of $total';
  }

  @override
  String get quizOfTheDay => 'Quiz of the day';

  @override
  String quizQuestionsAboutClub(String count) {
    return '$count questions about the club';
  }

  @override
  String quizQuestionsCount(String count) {
    return '$count questions';
  }

  @override
  String get quizRewards => 'Rewards';

  @override
  String get quizQuestionsLabel => 'Questions';

  @override
  String get quizPerQuestion => 'Per question';

  @override
  String get quizDuration => 'Duration';

  @override
  String get quizSeconds => 'seconds';

  @override
  String quizMinutes(String count) {
    return '$count minutes';
  }

  @override
  String get quizCorrectAnswerLabel => 'Correct answer';

  @override
  String get quizYourAnswerLabel => 'Your answer';

  @override
  String get quizAnswerQuickly => 'Answer quickly!';

  @override
  String get quizGoodAnswers => 'Correct answers';

  @override
  String quizPoints(String points) {
    return '$points points';
  }

  @override
  String get quizParticipatingInDraw => 'You are entered into the prize draw';

  @override
  String get quizDefaultReward => 'Quiz reward';

  @override
  String get quizBackHome => 'Back to home';

  @override
  String quizScoreSaved(String score, String total) {
    return 'Your score of $score/$total has been saved';
  }

  @override
  String get quizTomorrowAt => 'Next quiz tomorrow at';

  @override
  String quizCorrectAnswerExplanation(String answer) {
    return 'The correct answer is: $answer';
  }

  @override
  String get myAccount => 'My account';

  @override
  String get defaultAccountType => 'Account';

  @override
  String get namePlaceholder => 'Full name';

  @override
  String get verified => 'Verified';

  @override
  String get accountType => 'Account type';

  @override
  String get accountLevel => 'Account level';

  @override
  String accountLevelWithValue(String level) {
    return 'Level $level';
  }

  @override
  String get accountLimit => 'Limit';

  @override
  String get identityVerification => 'Identity verification';

  @override
  String get kycPhoneVerified => 'Phone verified';

  @override
  String get kycPersonalInfo => 'Personal information';

  @override
  String get kycAddress => 'Address';

  @override
  String get kycCin => 'National ID';

  @override
  String get kycSelfie => 'Selfie';

  @override
  String get changePin => 'Change PIN';

  @override
  String get logoutWalletSession => 'Log out of wallet';

  @override
  String get walletSessionClosed => 'Wallet session closed';

  @override
  String get addAccountInMyName => 'Add an account in my name';

  @override
  String get addAccountSubtitle => 'Add a bank account in your name to perform your transactions easily.';

  @override
  String get accountNameLabel => 'Account name';

  @override
  String get ribLabel => 'Bank account number (RIB)';

  @override
  String get useWalletPhone => 'Use wallet phone number';

  @override
  String get associatedPhoneLabel => 'Associated phone number';

  @override
  String get phoneHintShort => '6 12 34 56 78';

  @override
  String get ribWarning => 'Check your bank account number carefully before saving. It cannot be changed afterwards.';

  @override
  String get saveThisAccount => 'Save this account';

  @override
  String get newBankAccount => 'New bank account';

  @override
  String get ribMustBe24Digits => 'The bank account number must contain 24 digits';

  @override
  String get addBeneficiaryFailed => 'Failed to add account';

  @override
  String get receivePayment => 'Receive payment';

  @override
  String get accountManagement => 'Account management';

  @override
  String get payBill => 'Pay a bill';

  @override
  String get payMerchant => 'Pay a merchant';

  @override
  String get giftCards => 'Gift cards';

  @override
  String get myCards => 'My cards';

  @override
  String get availableSection => 'Available';

  @override
  String get soonSection => 'Coming soon';

  @override
  String get soonLabel => 'SOON';

  @override
  String comingSoonMessage(String label) {
    return '$label coming soon';
  }

  @override
  String get allServices => 'All services';

  @override
  String get mobileRecharge => 'Mobile top-up';

  @override
  String get topUp => 'Top up';

  @override
  String get transferAction => 'Transfer';

  @override
  String get withdraw => 'Withdraw';

  @override
  String get history => 'History';

  @override
  String get myWalletAccounts => 'My wallet accounts';

  @override
  String get eachAccountLinkedToPhone => 'Each account is linked to a phone number.';

  @override
  String get phoneMaskPlaceholder => '•••• •••• ••';

  @override
  String accountHolderBalance(String holder, String balance) {
    return '$holder · $balance MAD';
  }

  @override
  String get holder => 'Account holder';

  @override
  String get balancePlaceholder => '—';

  @override
  String get accountAddSoon => 'Adding another account will be available soon';

  @override
  String get addWalletAccount => 'Add wallet account';

  @override
  String get historyTitle => 'History';

  @override
  String get today => 'Today';

  @override
  String get filterRecharges => 'Top-ups';

  @override
  String get filterSent => 'Sent';

  @override
  String get filterReceived => 'Received';

  @override
  String get filterCashOut => 'Cash out';

  @override
  String get noTransactions => 'No transactions';

  @override
  String get levelLabel => 'Level';

  @override
  String get subscriptionComingSoonMessage => 'Wydad Pay subscription will be available soon. Stay tuned!';

  @override
  String get digitalWallet => 'DIGITAL WALLET';

  @override
  String get verifiedBadge => 'VERIFIED';

  @override
  String get availableBalanceLabel => 'Available balance';

  @override
  String get moreAction => 'More';

  @override
  String get latestOperations => 'Latest operations';

  @override
  String get seeAll => 'See all';

  @override
  String get noOperation => 'No operation';

  @override
  String get subscriptionLabel => 'SUBSCRIPTION';

  @override
  String get season2026_27 => 'Season 2026/27';

  @override
  String get supporterNamePlaceholder => 'Supporter name';

  @override
  String get tribuneInfoPlaceholder => 'Tribune • Seat';

  @override
  String get showQRAccess => 'Show QR access';

  @override
  String get nextMatch => 'Next match';

  @override
  String get resellMatch => 'Resell match';

  @override
  String get subscriptionDetails => 'Subscription details';

  @override
  String get renewSubscription => 'Renew subscription';

  @override
  String get amountToDeposit => 'Amount to deposit';

  @override
  String get cashAgencyDescription => 'Cash deposit at an agency';

  @override
  String get minAmount50 => 'The minimum amount is 50 MAD';

  @override
  String get operationFailedContactSupport => 'Operation failed. Please contact support.';

  @override
  String get connectionErrorRetry => 'Connection error. Please try again.';

  @override
  String get cashAgencyInfo => 'Show the code and your ID at any partner agency (Chaabi Cash, Damane Cash, Tashilat) to complete the deposit.';

  @override
  String get getMyDepositCode => 'Get my deposit code';

  @override
  String get presentCodeAndCin => 'Show this code and your national ID at the counter.';

  @override
  String get depositCodeLabel => 'DEPOSIT CODE';

  @override
  String get amountLabel => 'Amount';

  @override
  String get balanceWillBeCredited => 'The amount will be credited to your balance once the deposit is verified.';

  @override
  String get cardsLoadFailed => 'Failed to load cards';

  @override
  String get amountBetween50And1000 => 'The amount must be between 50 and 1000 MAD';

  @override
  String get loadingCardsInProgress => 'Loading cards...';

  @override
  String get noSavedCard => 'No saved card';

  @override
  String get pleaseSelectCard => 'Please select a card';

  @override
  String get invalidCvv => 'Invalid CVV';

  @override
  String get genericErrorContactSupport => 'An error occurred. Please contact support.';

  @override
  String get paymentCancelledOrFailed => 'Payment cancelled or failed';

  @override
  String get updatingBalance => 'Updating balance...';

  @override
  String get rechargeAction => 'Top up';

  @override
  String get topUpYourWalletAmount => 'Top up your wallet';

  @override
  String get transactionLimitLevel1 => 'Transaction limit: 1000 MAD (Level 1)';

  @override
  String get totalToPay => 'Total to pay';

  @override
  String get loadingCards => 'Loading cards...';

  @override
  String get retryLoadCards => 'Retry loading cards';

  @override
  String get noCardRefresh => 'No card. Tap to refresh';

  @override
  String get paymentCard => 'Payment card';

  @override
  String selectCardToPay(String amount) {
    return 'Select the card to pay $amount MAD';
  }

  @override
  String get noSavedCards => 'No saved cards';

  @override
  String get addCardFromProfile => 'Add a card from your profile';

  @override
  String get refresh => 'Refresh';

  @override
  String get cardDefault => 'Card';

  @override
  String get maskedPanPlaceholder => '•••• •••• •••• ••••';

  @override
  String get confirmationTitle => 'Payment confirmation';

  @override
  String get enterCvvPrompt => 'Enter your card\'s CVV';

  @override
  String get cvvHint => 'CVV';

  @override
  String get rechargeDone => 'Top-up complete!';

  @override
  String get rechargeSuccessMessage => 'Your wallet has been topped up successfully.';

  @override
  String get rechargedAmount => 'Recharged amount';

  @override
  String get newBalance => 'New balance';

  @override
  String get later => 'Later';

  @override
  String get createYourAccount => 'Create your account';

  @override
  String get registerSubtitle => 'Join the Wydad community and access all features';

  @override
  String get emailHint => 'your@email.com';

  @override
  String get phoneVerificationNote => 'A verification code will be sent to this number';

  @override
  String get passwordLabel => 'Password';

  @override
  String get passwordMinHint => 'Minimum 6 characters';

  @override
  String get passwordStrengthHint => 'Use letters, numbers and symbols for a strong password';

  @override
  String get confirmPasswordLabel => 'Confirm password';

  @override
  String get confirmPasswordHint => 'Re-enter your password';

  @override
  String get acceptTermsText => 'I accept the terms and conditions';

  @override
  String get acceptTermsRequired => 'You must accept the terms and conditions';

  @override
  String get createMyAccount => 'Create my account';

  @override
  String get alreadyRegistered => 'Already registered? ';

  @override
  String get loginLink => 'Log in';

  @override
  String get welcomeBack => 'Welcome back';

  @override
  String get loginSubtitle => 'Log in to access your tickets and wallet';

  @override
  String get passwordHintLogin => 'Enter your password';

  @override
  String get noAccountYet => 'Don\'t have an account? ';

  @override
  String get createAccountLink => 'Sign up';

  @override
  String get onboardingSlide1Title => 'All your tickets in one place';

  @override
  String get onboardingSlide1Text => 'Buy, transfer and manage your Wydad match tickets directly from the app.';

  @override
  String get onboardingSlide2Title => 'Wydad Pay, your digital wallet';

  @override
  String get onboardingSlide2Text => 'Top up, transfer and pay easily with your secure Wydad Pay wallet.';

  @override
  String get onboardingSlide3Title => 'Live the Wydad experience';

  @override
  String get onboardingSlide3Text => 'Vote for your man of the match, play quizzes and win exclusive prizes.';

  @override
  String get alreadyHaveAccount => 'I already have an account';

  @override
  String get continueWithoutAccount => 'Continue without account';

  @override
  String get mockTicketplace => 'TICKETPLACE';

  @override
  String get mockResale => 'Resale between fans';

  @override
  String get mockFrom => 'From';

  @override
  String get mockFanZone => 'FAN ZONE';

  @override
  String get mockManOfMatch => 'Man of the match';

  @override
  String get mockLiveVote => 'LIVE VOTE';

  @override
  String get mockTicket => 'TICKET';

  @override
  String get mockPremium => 'PREMIUM';

  @override
  String get mockStadium => 'Stadium';

  @override
  String get mockGateSeat => 'Gate A · Seat 24';

  @override
  String get mockSubscription => 'SUBSCRIPTION';

  @override
  String get mockSeason => 'Season 2026/27';

  @override
  String get mockWydadPay => 'WYDAD PAY';

  @override
  String get mockAvailableBalance => 'Available balance';

  @override
  String get mockTopUp => 'Top up';

  @override
  String get mockTransfer => 'Transfer';

  @override
  String get mockWithdraw => 'Withdraw';

  @override
  String get mockMore => 'More';

  @override
  String get mockMatchPlayer => 'Man of the match';

  @override
  String get mockLive => 'LIVE';

  @override
  String get mockQuizOfDay => 'Quiz of the day';

  @override
  String get mockWinTickets => 'Win tickets';

  @override
  String get chooseCategory => 'Choose a category';

  @override
  String quantityRequestedExceedsStock(String requested, String available) {
    return 'Requested: $requested, available: $available';
  }

  @override
  String get productUnavailable => 'Product unavailable';

  @override
  String get maillotsOfficiel => 'OFFICIAL JERSEY';

  @override
  String get visaMastercard3ds => 'Visa / Mastercard · 3D Secure';

  @override
  String get wydadPayLabel => 'Wydad Pay';

  @override
  String get stadiumName => 'Stade Mohammed V';

  @override
  String get transfersButton => 'Transfers';

  @override
  String get matchPlaceholder => 'Match';

  @override
  String pendingTransferLabel(String count) {
    return 'Pending transfers ($count)';
  }

  @override
  String get senderPlaceholder => 'Supporter';

  @override
  String receivedTicketFrom(String name) {
    return 'Ticket received from $name';
  }

  @override
  String get inPendingLabel => 'Pending';

  @override
  String get transferAcceptInfo => 'Accept the transfer to receive the ticket in your account.';

  @override
  String get refuse => 'Decline';

  @override
  String myOrdersSection(String count) {
    return 'My orders ($count)';
  }

  @override
  String get paidLabel => 'Paid';

  @override
  String get receivedLabel => 'Received';

  @override
  String get transferredLabel => 'Transferred';

  @override
  String get walletLabel => 'Wydad Pay';

  @override
  String paidOnPayment(String date, String method) {
    return 'Paid on $date · via $method';
  }

  @override
  String get ticketFallback => 'Ticket';

  @override
  String get validLabel => 'Valid';

  @override
  String ticketNumberLabel(String number) {
    return 'N°$number';
  }

  @override
  String get billetterie => 'TICKETING';

  @override
  String get maxPerAccount => 'max per account';

  @override
  String get available => 'Available';

  @override
  String get soldOut => 'Sold out';

  @override
  String get fewSeatsLeft => 'Few seats left';

  @override
  String get paymentMethodLabel => 'Payment method';

  @override
  String get insufficientBalance => 'Insufficient balance';

  @override
  String get pinCodeLabel => 'PIN code';

  @override
  String get pinCodeHint => '4-digit PIN';

  @override
  String get cardBankLabel => 'Bank card';

  @override
  String get payByCard => 'Pay securely by card';

  @override
  String get pinRequired => 'Please enter your 4-digit PIN';

  @override
  String get genericErrorMsg => 'An error occurred. Please try again.';

  @override
  String get processingTitle => 'Processing payment...';

  @override
  String get processingSubtitle => 'Please wait a moment';

  @override
  String get paymentSuccessTitle => 'Payment successful';

  @override
  String get paymentSuccessMessage => 'Your payment has been processed successfully.';

  @override
  String get backToEvents => 'Back to events';

  @override
  String get myInfoSection => 'MY INFORMATION';

  @override
  String get passwordSection => 'PASSWORD';

  @override
  String get supporterWac => 'WAC Supporter';

  @override
  String get cinHintFull => 'Ex: BK123456';

  @override
  String get newPasswordHintMin => 'Minimum 8 characters, 1 uppercase, 1 lowercase, 1 number';

  @override
  String get inProgressSection => 'IN PROGRESS';

  @override
  String get previousSection => 'PREVIOUS';

  @override
  String get myOrdersTitle => 'My Orders';

  @override
  String get orderLabel => 'Order';

  @override
  String itemsCount(String count) {
    return '$count item(s)';
  }

  @override
  String get passedOn => 'Placed on';

  @override
  String get deliveryExpected => 'Estimated delivery';

  @override
  String get carrier => 'Carrier';

  @override
  String get carrierName => 'Wydad Express';

  @override
  String get deliveredStatus => 'Delivered';

  @override
  String get stepConfirmed => 'Confirmed';

  @override
  String get stepPrepared => 'Prepared';

  @override
  String get stepShipped => 'Shipped';

  @override
  String get stepDelivered => 'Delivered';

  @override
  String get statusLabel => 'Status';

  @override
  String get paymentLabel => 'Payment';

  @override
  String get deliveryInfoSection => 'DELIVERY INFO';

  @override
  String get daysShort => 'd';

  @override
  String get hoursShort => 'h';

  @override
  String get transferTicketTitle => 'Transfer ticket';

  @override
  String get transferTicketPrompt => 'Enter the recipient\'s email address';

  @override
  String get errorCustomerId => 'Error: customer ID missing';

  @override
  String get transferDone => 'Transfer completed';

  @override
  String get categoryLabel => 'Category';

  @override
  String get ticketDetailTitle => 'Ticket details';

  @override
  String get ticketStatusLabel => 'Ticket status';

  @override
  String get transferTicket => 'Transfer';

  @override
  String get wallet => 'Wallet';

  @override
  String get referenceLabel => 'Reference';

  @override
  String get maintenanceTitle => 'Under maintenance';

  @override
  String get maintenanceMessage => 'The application is currently under maintenance. Please try again later.';

  @override
  String get updateRequiredTitle => 'Update required';

  @override
  String get updateOpenStore => 'Opening store...';

  @override
  String get supportUnavailableTitle => 'Support unavailable';

  @override
  String get supportUnavailableMessage => 'Customer service is currently unavailable. Please try again later.';

  @override
  String get transferTicketsButton => 'Transfer tickets';

  @override
  String get receivedTicketsSection => 'Received tickets';

  @override
  String get receivedFrom => 'Received from';

  @override
  String get transferTicketsTitle => 'Transfer tickets';

  @override
  String get selectTicketsHint => 'Check the tickets to send, one by one or a whole order at once.';

  @override
  String get selectAll => 'Select all';

  @override
  String get deselectAll => 'Deselect all';

  @override
  String get unavailable => 'Unavailable';

  @override
  String get selectionLabel => 'Selection';

  @override
  String get continueLabel => 'Continue';

  @override
  String get selectAtLeastOneTicket => 'Select at least one ticket';

  @override
  String get unselectableNotice => 'Tickets already transferred or on resale cannot be selected.';

  @override
  String get qrWillAppear => 'The QR code will appear 3 hours before the match';

  @override
  String get availableIn => 'Available in';

  @override
  String get kickoffIn => 'Kickoff in';

  @override
  String get matchStarted => 'Match started';

  @override
  String get presentCodeAtEntrance => 'Present this code at the entrance. Brightness increased automatically.';

  @override
  String get transferExplanation => 'Free transfer to a close one. Once sent, it cannot be cancelled: only the recipient can accept or refuse it.';

  @override
  String get ticketsToTransfer => 'Tickets to transfer';

  @override
  String get recipientEmail => 'Recipient email';

  @override
  String get or => 'or';

  @override
  String get scanProfileQR => 'Scan their profile QR code';

  @override
  String get youWillSend => 'You are about to send';

  @override
  String get irreversibleWarning => 'Irreversible action. Once sent, you will not be able to cancel this transfer. Only the recipient will be able to accept or refuse it.';

  @override
  String get transferHistory => 'Transfer history';

  @override
  String get sent => 'Sent';

  @override
  String get received => 'Received';

  @override
  String get noTransfers => 'No transfers';

  @override
  String get transferHistoryExplanation => 'A transfer remains \"pending\" until the recipient responds. Only they can accept or refuse it: a sent transfer cannot be cancelled. Once accepted, the ticket is reissued in their name and the old QR code is no longer valid. If refused, the ticket returns to you.';

  @override
  String get ticketSingularLower => 'ticket';

  @override
  String get saleOpenLabel => 'SALE OPEN';

  @override
  String get saleClosedLabel => 'SALE CLOSED';

  @override
  String get readMore => 'Read more';

  @override
  String get allEvents => 'All events';

  @override
  String get allNews => 'All news';

  @override
  String get wpPhoneNumber => 'Phone number';

  @override
  String get wpAll => 'All';

  @override
  String get wpCopy => 'Copy';

  @override
  String get wpShare => 'Share';

  @override
  String get wpPinCode => 'PIN code';

  @override
  String get wpEnterPinToValidate => 'Enter your PIN to confirm ';

  @override
  String get wpForgotPinQ => 'Forgot your PIN?';

  @override
  String get wpErrServer => 'The server is not responding. Please try again.';

  @override
  String get wpErrNetwork => 'Unable to connect. Check your network.';

  @override
  String get wpErrLoad => 'Unable to load.';

  @override
  String get wpErrOperation => 'Operation failed.';

  @override
  String get wpErrDelete => 'Unable to delete.';

  @override
  String get wpErrCreate => 'Wallet creation failed.';

  @override
  String get wpErrOtp => 'Invalid or expired code.';

  @override
  String get wpErrSetPin => 'The PIN could not be saved.';

  @override
  String get wpErrLogin => 'Unable to sign in.';

  @override
  String get wpErrSendCode => 'The code could not be sent.';

  @override
  String get wpErrResetPin => 'The PIN could not be reset.';

  @override
  String get wpErrChangePin => 'The PIN could not be changed.';

  @override
  String get wpErrLogout => 'Unable to sign out.';

  @override
  String get wpErrClose => 'The wallet cannot be closed.';

  @override
  String get wpErrCardTopup => 'Card top-up failed.';

  @override
  String get wpErrReference => 'The reference could not be generated.';

  @override
  String get wpErrRecipient => 'Recipient not found.';

  @override
  String get wpErrNumberNotFound => 'This number does not exist.';

  @override
  String get wpErrSend => 'The transfer failed.';

  @override
  String get wpErrTransferImpossible => 'Transfer not possible.';

  @override
  String get wpErrTransfer => 'The bank transfer failed.';

  @override
  String get wpErrWithdrawCode => 'The withdrawal code could not be generated.';

  @override
  String get wpErrAddAccount => 'The account could not be added.';

  @override
  String get wpErrKyc => 'Verification unavailable.';

  @override
  String get wpErrStatus => 'Status unavailable.';

  @override
  String get wpErrUpgrade => 'The upgrade failed.';

  @override
  String get wpEnterAmount => 'Enter an amount.';

  @override
  String wpMinAmount(String tpMad) {
    return 'Minimum amount: $tpMad.';
  }

  @override
  String wpLimitPerOpLevel(String tpMad, String level) {
    return 'Limit per transaction: $tpMad (level $level).';
  }

  @override
  String wpInsufficientBalance(String tpMad) {
    return 'Insufficient balance: you have $tpMad.';
  }

  @override
  String get wpOpResale => 'Ticketplace resale';

  @override
  String get wpTickets => 'Tickets';

  @override
  String get wpTopup => 'Top-up';

  @override
  String get wpSend => 'Transfer';

  @override
  String get wpReceived => 'Received';

  @override
  String get wpWithdrawToBank => 'Withdrawal to my bank';

  @override
  String get wpCashWithdrawal => 'Cash withdrawal';

  @override
  String get wpMobileTopup => 'Mobile top-up';

  @override
  String get wpWacTicketing => 'WAC ticketing';

  @override
  String get wpWalletTopup => 'Wallet top-up';

  @override
  String get wpBankTransfer => 'Bank transfer';

  @override
  String get wpAgentCode => 'Agent code';

  @override
  String get wpPending => 'Pending';

  @override
  String get wpFailed => 'Failed';

  @override
  String get wpResaleCredit => 'Resale credit';

  @override
  String get wpTicketPayment => 'Ticket payment';

  @override
  String get wpReception => 'Received money';

  @override
  String get wpWithdrawal => 'Withdrawal';

  @override
  String get wpToday => 'Today';

  @override
  String get wpYesterday => 'Yesterday';

  @override
  String wpPinWrongLeft(String left) {
    return 'Wrong PIN. $left attempt(s) left.';
  }

  @override
  String get wpPinWrong => 'Wrong PIN.';

  @override
  String get wpLockedLong => 'Your wallet is temporarily locked after several wrong codes. Reset your PIN.';

  @override
  String get wpPinWillBeAsked => 'You will be asked for your PIN.';

  @override
  String get wpBackToWallet => 'Back to Wallet';

  @override
  String get wpReceiptTitle => 'Wydad Pay receipt';

  @override
  String get wpShareReceipt => 'Share with receiver';

  @override
  String get wpDownloadReceipt => 'Download receipt';

  @override
  String get wpCodesMismatch => 'The two codes do not match. Try again.';

  @override
  String get wpPinReset => 'PIN reset.';

  @override
  String get wpForgotPin => 'Forgot PIN';

  @override
  String get wpSmsCode => 'Code received by SMS';

  @override
  String wpEnterCodeSentTo(String wpMaskPhone) {
    return 'Enter the 6-digit code sent to $wpMaskPhone.';
  }

  @override
  String wpEnterCodeSentToPretty(String wpPrettyPhone) {
    return 'Enter the 6-digit code sent to $wpPrettyPhone.';
  }

  @override
  String get wpEnterSmsCode => 'Enter the 6-digit code received by SMS.';

  @override
  String get wpResendCode => 'Resend code';

  @override
  String get wpContinue => 'Continue';

  @override
  String get wpNewCodeCaps => 'NEW CODE';

  @override
  String get wpNewPin => 'New PIN';

  @override
  String get wpConfirmCode => 'Confirm the code';

  @override
  String get wpAvoidSimple => 'Avoid simple sequences like 1234';

  @override
  String get wpEnterAgain => 'Enter it a second time';

  @override
  String get wpAvoidSame => 'Avoid 4 identical digits (e.g. 1111).';

  @override
  String get wpAvoidSequence => 'Avoid a sequence of digits (e.g. 1234).';

  @override
  String get wpWelcomeTitle => 'Welcome to Wydad Pay';

  @override
  String get wpWelcomeText => 'Pay for your tickets and the Store, receive money from your resales and send credit to your loved ones.';

  @override
  String get wpSignIn => 'Sign in';

  @override
  String get wpHaveAccount => 'I already have a Wydad Pay account';

  @override
  String get wpCreateAccount => 'Create an account';

  @override
  String get wpQuickSignup => 'Quick and free sign-up in 1 minute';

  @override
  String get wpPerkPay => 'One-tap payment, confirmed with your PIN.';

  @override
  String get wpPerkResale => 'Money from your Ticketplace resales goes to your balance.';

  @override
  String get wpMobileNumber => 'Mobile number';

  @override
  String get wpFirstName => 'First name';

  @override
  String get wpLastName => 'Last name';

  @override
  String get wpCinNumber => 'National ID number';

  @override
  String get wpCreateMyWallet => 'Create my Wydad Pay';

  @override
  String get wpStep1of4 => 'STEP 1 OF 4';

  @override
  String get wpCreateYourWallet => 'Create your wallet';

  @override
  String get wpFillDetails => 'Enter your details to activate your account.';

  @override
  String get wpCinHint => 'E.g.: BK123456';

  @override
  String get wpPhoneIdNote => 'This phone number becomes your wallet ID: your loved ones send you money to this number.';

  @override
  String get wpContinueSignup => 'Continue sign-up';

  @override
  String get wpAlreadyRegistered => 'Already registered? ';

  @override
  String get wpNewCodeSent => 'A new code has been sent.';

  @override
  String get wpStep2of4 => 'STEP 2 OF 4';

  @override
  String get wpEditMyInfo => 'Edit my details';

  @override
  String get wpVerify => 'Verify';

  @override
  String get wpReady => 'Your Wydad Pay is ready. Top it up to pay for your tickets.';

  @override
  String get wpLastStep => 'LAST STEP';

  @override
  String wpStepXof4(String confirm43) {
    return 'STEP $confirm43 OF 4';
  }

  @override
  String get wpCreatePin => 'Create your PIN';

  @override
  String get wpPinUsage => 'It will be required to confirm your transactions';

  @override
  String wpConnectedTo(String wpMaskPhone) {
    return 'Connected to wallet $wpMaskPhone.';
  }

  @override
  String get wpLockedShort => 'Wallet temporarily locked. Use “Forgot your PIN?”.';

  @override
  String get wpVerificationCaps => 'VERIFICATION';

  @override
  String get wpYourPin => 'Your PIN';

  @override
  String wpEnterPinOf(String wpMaskPhone) {
    return 'Enter the PIN of your Wydad Pay $wpMaskPhone';
  }

  @override
  String get wpLoginTitle => 'Sign in to your wallet';

  @override
  String get wpLoginSub => 'Enter the phone number linked to your Wydad Pay.';

  @override
  String get wpNoWalletYet => 'No wallet yet? ';

  @override
  String get wpTopUp => 'Top up';

  @override
  String get wpHowTopup => 'How would you like to top up your Wydad Pay?';

  @override
  String get wpBankCard => 'Bank card';

  @override
  String get wpInstantCards => 'Instant · Visa, Mastercard';

  @override
  String get wpFromYourBank => 'From your bank, to the wallet’s RIB';

  @override
  String get wpCashAtAgency => 'Cash at an agency';

  @override
  String wpLimitAtLevel(String tpMad, String level) {
    return 'Limit per transaction: $tpMad at level $level.';
  }

  @override
  String wpAvailableBalanceX(String tpMad) {
    return 'Available balance: $tpMad';
  }

  @override
  String wpLimitPerOpLevel2(String tpMad, String level) {
    return 'Limit per transaction: $tpMad (level $level)';
  }

  @override
  String get wpByCard => 'By bank card';

  @override
  String get wpAmountToTopup => 'Amount to top up';

  @override
  String get wpPayWith => 'Pay with';

  @override
  String get wpCards3ds => 'Visa, Mastercard · 3D Secure payment';

  @override
  String get wpCardNextStep => 'Enter your card or choose a saved card in the next step.';

  @override
  String get wpPaymentCancelled => 'The payment was cancelled or declined by your bank.';

  @override
  String wpCardEnding(String substring) {
    return 'Card •••• $substring';
  }

  @override
  String get wpTopupDone => 'Top-up complete';

  @override
  String wpNewBalanceX(String tpMad) {
    return 'New balance: $tpMad';
  }

  @override
  String get wpDate => 'Date';

  @override
  String get wpMethod => 'Method';

  @override
  String get wpReference => 'Reference';

  @override
  String get wpFees => 'Fees';

  @override
  String get wpTotalToTopup => 'Total to top up';

  @override
  String get wpMyCards => 'My cards';

  @override
  String wpExpiresOn(String ccardExpiryDate) {
    return 'Expires $ccardExpiryDate';
  }

  @override
  String get wpNewCard => 'New card';

  @override
  String get wpEnterAnotherCard => 'Enter another card';

  @override
  String get wpCardNumber => 'Card number';

  @override
  String get wpExpiry => 'Expiry';

  @override
  String get wpSecure3ds => '3D Secure payment · Visa · Mastercard';

  @override
  String get wpConfirmTopup => 'Confirm and top up';

  @override
  String get wpEditAmount => 'Change amount';

  @override
  String get wpPartnerInstitution => 'Partner payment institution';

  @override
  String get wpByBankTransfer => 'By bank transfer';

  @override
  String get wpRibTopupText => 'Make a transfer from your bank to your wallet’s RIB. Your balance is credited on receipt.';

  @override
  String get wpDelayByBank => 'Processing time depends on your bank.';

  @override
  String get wpTransferOwnName => 'The transfer must come from an account in your name.';

  @override
  String get wpNotifiedCredited => 'You are notified as soon as the amount is credited.';

  @override
  String get wpMyWalletRibCaps => 'MY WALLET RIB';

  @override
  String get wpRibPending => 'RIB being assigned';

  @override
  String get wpRibCopied => 'RIB copied';

  @override
  String wpRibShare(String fullName, String wpPrettyRib) {
    return 'My Wydad Pay RIB ($fullName): $wpPrettyRib';
  }

  @override
  String get wpPaymentRefCaps => 'PAYMENT REFERENCE';

  @override
  String get wpShowRefPay => 'Show this reference at an agency and pay ';

  @override
  String get wpInCash => ' in cash.';

  @override
  String get wpValidUntil => 'Valid until';

  @override
  String get wpAcceptedAgencies => 'Accepted agencies';

  @override
  String get wpAmountToPay => 'Amount to pay';

  @override
  String get wpCreditedOnAgencyPay => 'Your balance is credited as soon as you pay at the agency. You will receive a notification.';

  @override
  String get wpAmountToDeposit => 'Amount to deposit';

  @override
  String get wpDepositAtAgency => 'Deposit this amount in cash at an agency ';

  @override
  String get wpWithRefYouGet => ', with the reference you will receive.';

  @override
  String get wpGetMyReference => 'Get my reference';

  @override
  String get wpOr => ' or ';

  @override
  String get wpRefCopied => 'Reference copied';

  @override
  String get wpTransferVerb => 'Transfer';

  @override
  String get wpWhoSendMoney => 'Who do you want to send money to?';

  @override
  String get wpByPhone => 'By phone number';

  @override
  String get wpInstantToWallet => 'Instant, to another Wydad Pay';

  @override
  String get wpByRib => 'By RIB';

  @override
  String get wpTransferToBankAccount => 'Transfer to a bank account';

  @override
  String get wpSendCredit => 'Send credit';

  @override
  String get wpSendToWhom => 'Send to whom?';

  @override
  String get wpRecipientActive => 'The recipient must have an active Wydad Pay.';

  @override
  String get wpRecent => 'Recent';

  @override
  String get wpConfirmSend => 'Confirm transfer';

  @override
  String get wpYouSend => 'You are sending';

  @override
  String get wpSendWarn => 'A confirmed transfer cannot be cancelled. Check the recipient carefully.';

  @override
  String get wpRecipient => 'Recipient';

  @override
  String get wpPhone => 'Phone';

  @override
  String get wpMessage => 'Message';

  @override
  String get wpFree => 'Free';

  @override
  String get wpBalanceAfterSend => 'Balance after transfer';

  @override
  String get wpCreditSent => 'Credit sent';

  @override
  String get wpNewBalance => 'New balance';

  @override
  String get wpNewRecipient => 'New recipient';

  @override
  String get wpAmountToSend => 'Amount to send';

  @override
  String get wpMessageOptional => 'Message (optional)';

  @override
  String get wpMessageHint => 'E.g.: your seat for Saturday';

  @override
  String get wpConfirmTransfer => 'Confirm bank transfer';

  @override
  String get wpYouTransfer => 'You are transferring';

  @override
  String get wpTransferWarn => 'Check the name and RIB carefully: a confirmed transfer cannot be cancelled.';

  @override
  String get wpBeneficiary => 'Beneficiary';

  @override
  String get wpEstimatedReceipt => 'Estimated arrival';

  @override
  String get wpDependsOnBank => 'Depends on the bank';

  @override
  String get wpBalanceAfterTransfer => 'Balance after transfer';

  @override
  String get wpTransferSent => 'Transfer sent';

  @override
  String get wpStatus => 'Status';

  @override
  String get wpProcessing => 'Processing';

  @override
  String get wpRibTransferTitle => 'Transfer by RIB';

  @override
  String get wpBeneficiaryName => 'Beneficiary name';

  @override
  String get wpFullNameHint => 'Full name';

  @override
  String get wpRib24 => 'RIB (24 digits)';

  @override
  String wpDigitsOf24(String n) {
    return '$n digit(s) out of 24';
  }

  @override
  String wpDigitsOf24b(String length) {
    return '$length digit(s) out of 24';
  }

  @override
  String get wpEnter24Digits => 'Enter the 24 digits of the RIB.';

  @override
  String get wpAmountToTransfer => 'Amount to transfer';

  @override
  String get wpReviewTransfer => 'Review transfer';

  @override
  String get wpWithdrawVerb => 'Withdraw';

  @override
  String get wpAvailableBalanceColon => 'Available balance: ';

  @override
  String get wpToMyBankAccount => 'To my bank account';

  @override
  String get wpTransferToOwnAccount => 'Transfer to an account in your name';

  @override
  String get wpCashAtAgent => 'Cash at an agent';

  @override
  String get wpAddOwnAccount => 'Add an account in my name';

  @override
  String get wpAccountHolder => 'Account holder';

  @override
  String get wpSaveAccount => 'Save account';

  @override
  String get wpConfirmWithdraw => 'Confirm withdrawal';

  @override
  String get wpYouWithdraw => 'You are withdrawing';

  @override
  String wpWithdrawX(String tpMad) {
    return 'Withdraw $tpMad';
  }

  @override
  String get wpTo => 'To';

  @override
  String get wpDependsOnYourBank => 'Depends on your bank';

  @override
  String get wpBalanceAfterWithdraw => 'Balance after withdrawal';

  @override
  String get wpWithdrawRequested => 'Withdrawal requested';

  @override
  String get wpToYourBankAccount => 'to your bank account';

  @override
  String get wpDestinationAccount => 'Destination account';

  @override
  String get wpDefaultCaps => 'DEFAULT';

  @override
  String get wpAddMyBankAccount => 'Add my bank account';

  @override
  String get wpAddAnotherOwnAccount => 'Add another account in my name';

  @override
  String get wpAmountToWithdraw => 'Amount to withdraw';

  @override
  String get wpGetMyCode => 'Get my code';

  @override
  String get wpAgencies => 'Agencies';

  @override
  String get wpCodeValidity => 'Code validity';

  @override
  String get wpWithdrawCodeCaps => 'WITHDRAWAL CODE';

  @override
  String get wpShowCodeCin => 'Show this code and your national ID at the counter to collect ';

  @override
  String get wpAmountBlocked => 'Amount on hold';

  @override
  String get wpBlockedNote => 'The amount is held on your balance. If not withdrawn before expiry, it is returned to you.';

  @override
  String get wpWithdrawAtAgency => 'Withdraw your cash at an agency ';

  @override
  String get wpWithCodeYouGet => ', with the code you will receive.';

  @override
  String get wpGetWithdrawCode => 'Get my withdrawal code';

  @override
  String get wpCard => 'Card';

  @override
  String get wpMyAccount => 'My account';

  @override
  String get wpCompleted => 'Completed';

  @override
  String get wpSwitchWalletQ => 'Switch wallet?';

  @override
  String get wpSwitchText1 => 'You will be signed out of wallet ';

  @override
  String get wpSwitchText2 => '. You can then sign in to another account with its number and PIN.';

  @override
  String get wpSignOutAndSwitch => 'Sign out and switch';

  @override
  String get wpCancel => 'Cancel';

  @override
  String get wpCloseWalletQ => 'Close my wallet?';

  @override
  String get wpWithdrawFirst => 'First withdraw your balance (';

  @override
  String get wpCloseFinal => 'Closing is permanent: your account and payment services will be deactivated.';

  @override
  String get wpWithdrawMyBalance => 'Withdraw my balance';

  @override
  String get wpClosePermanently => 'Close permanently';

  @override
  String get wpAccountManagement => 'Account management';

  @override
  String get wpMyWydadPay => 'My Wydad Pay';

  @override
  String get wpMyInfo => 'My details';

  @override
  String get wpInfoFromCreation => 'Provided when the wallet was created.';

  @override
  String get wpLimitUpgrade => 'Limit upgrade';

  @override
  String get wpLimitUpgradeText => 'Go from 1,000 MAD to 4,000 MAD or 20,000 MAD with biometric identity verification.';

  @override
  String get wpUpgradeVerb => 'Upgrade';

  @override
  String wpLevelReviewCaps(String level) {
    return 'LEVEL $level · UNDER REVIEW';
  }

  @override
  String wpLevelCaps(String level) {
    return 'LEVEL $level';
  }

  @override
  String get wpSecretPin => 'Secret PIN';

  @override
  String get wpChangePinText => 'Change your 4-digit PIN, used to secure and confirm your transactions.';

  @override
  String get wpChangePinBtn => 'Change PIN';

  @override
  String get wpPinChanged => 'Your PIN has been changed.';

  @override
  String get wpSavedCards => 'Saved cards';

  @override
  String get wpSavedCardsText => 'View and delete the bank cards saved for your top-ups.';

  @override
  String get wpManageCards => 'Manage my cards';

  @override
  String get wpSwitchWallet => 'Switch wallet';

  @override
  String get wpSwitchWalletText => 'Sign out of this wallet to sign in to another Wydad Pay account.';

  @override
  String get wpWalletClosure => 'Wallet closure';

  @override
  String get wpWalletClosureText => 'Permanently close your Wydad Pay account. Your balance must be withdrawn first.';

  @override
  String get wpCloseMyWallet => 'Close my wallet';

  @override
  String get wpLevel1Req => 'Phone number and national ID';

  @override
  String get wpLevel2Req => 'Biometric verification: ID + selfie';

  @override
  String get wpLevel3Req => 'Full biometric verification';

  @override
  String get wpKycLinkMissing => 'The verification link was not received. Try again.';

  @override
  String wpNowLevel(String target) {
    return 'Congratulations! You are now at level $target.';
  }

  @override
  String get wpKycSent => 'Verification sent. We will notify you as soon as it is approved.';

  @override
  String get wpUpgrade => 'Upgrade';

  @override
  String get wpRaiseLimit => 'Raise your limit';

  @override
  String get wpLimitByLevel => 'Limit per transaction based on your identity verification level.';

  @override
  String get wpCurrent => 'Current';

  @override
  String get wpPerOperation => 'per transaction';

  @override
  String get wpDocsEncrypted => 'Your documents are encrypted and used only to verify your identity.';

  @override
  String get wpMaxLevel => 'Maximum level reached';

  @override
  String get wpVerificationPending => 'Verification in progress';

  @override
  String wpGoToLevel(String level1) {
    return 'Go to level $level1';
  }

  @override
  String get wpIdVerification => 'Identity verification';

  @override
  String get wpKycDone => 'I have finished the verification';

  @override
  String get wpPinDifferent => 'Choose a code different from the current one.';

  @override
  String get wpLockedTooMany => 'Wallet locked after too many attempts. Reset your PIN.';

  @override
  String wpCurrentPinWrong(String remainingAttempts) {
    return 'Current PIN is wrong. $remainingAttempts attempt(s) left.';
  }

  @override
  String get wpEnter4DigitPin => 'Enter your 4-digit PIN';

  @override
  String get wpCurrentPin => 'Current PIN';

  @override
  String get wpChangeMyPin => 'Change my PIN';

  @override
  String wpStepXof3(String step) {
    return 'STEP $step OF 3';
  }

  @override
  String get wpDeleteCardQ => 'Delete this card?';

  @override
  String wpCardWillBeRemoved(String cardschemeCarte, String cardmaskedPan) {
    return '$cardschemeCarte $cardmaskedPan will no longer be offered for your top-ups.';
  }

  @override
  String wpCardWillBeRemoved2(String cardscheme, String cardmaskedPan) {
    return '$cardscheme $cardmaskedPan will no longer be offered for your top-ups.';
  }

  @override
  String get wpDeleteCard => 'Delete card';

  @override
  String get wpCardDeleted => 'Card deleted.';

  @override
  String get wpSavedCardsSub => 'Bank cards saved for your top-ups.';

  @override
  String get wpNoSavedCard => 'No saved card';

  @override
  String get wpEnterCardNextTopup => 'You will enter your card at your next top-up.';

  @override
  String wpExpiresOn2(String cardcardExpiryDate) {
    return 'Expires $cardcardExpiryDate';
  }

  @override
  String get wpDelete => 'Delete';

  @override
  String get wpCardNotStored => 'The full card number is never stored in the app.';

  @override
  String get wpChoosePinToFinish => 'Choose your PIN to finish activation.';

  @override
  String get wpLatestOpsCaps => 'LATEST TRANSACTIONS';

  @override
  String get wpSeeAll => 'See all ›';

  @override
  String get wpNoOperation => 'No transactions';

  @override
  String get wpTopupToStart => 'Top up your wallet to get started.';

  @override
  String get wpAvailableBalanceCaps => 'AVAILABLE BALANCE';

  @override
  String wpLevelLimit(String level, String tpMad) {
    return 'Level $level · limit $tpMad ›';
  }

  @override
  String get wpMore => 'More';

  @override
  String get wpTopups => 'Top-ups';

  @override
  String get wpSends => 'Sent';

  @override
  String get wpReceivedPl => 'Received';

  @override
  String get wpWithdrawals => 'Withdrawals';

  @override
  String get wpHistory => 'History';

  @override
  String get wpTotalInCaps => 'TOTAL IN';

  @override
  String get wpTotalOutCaps => 'TOTAL OUT';

  @override
  String get wpNoOpOfType => 'No transactions of this type yet.';

  @override
  String get wpLabel => 'Description';

  @override
  String get wpDetail => 'Details';

  @override
  String get wpResaleNote => 'Sale price minus resale fees (5%). Details are in “My listings” in the Ticketplace.';

  @override
  String get wpTicketsNote => 'Your tickets are in the match’s “My tickets”, from Events.';

  @override
  String get wpReportProblem => 'Report a problem';

  @override
  String wpComplaintBody(String receipt) {
    return 'Wydad Pay complaint\n$receipt';
  }

  @override
  String get wpComplaint => 'Wydad Pay complaint';

  @override
  String get wpTransferInitiated => 'Transfer initiated';

  @override
  String get wpBankProcessing => 'Being processed by the bank';

  @override
  String get wpReceivedOnAccount => 'Received in your account';

  @override
  String get wpCardTransferCash => 'Card, transfer or cash';

  @override
  String get wpToNumberOrRib => 'To a number or a RIB';

  @override
  String get wpToBankOrAgent => 'To my bank or at an agent';

  @override
  String get wpReceive => 'Receive';

  @override
  String get wpByPhoneOrRib => 'By phone number or RIB';

  @override
  String get wpAllYourOps => 'All your transactions';

  @override
  String get wpLevelPinInfo => 'Level, PIN, details';

  @override
  String get wpPayBill => 'Pay a bill';

  @override
  String get wpPayMerchant => 'Pay a merchant';

  @override
  String get wpGiftCards => 'Gift cards';

  @override
  String get wpAllServices => 'All services';

  @override
  String get wpReceivePayment => 'Receive a payment';

  @override
  String get wpSoonCaps => 'COMING SOON';

  @override
  String wpSoonAvailable(String s1) {
    return '$s1: coming soon to your Wallet.';
  }

  @override
  String get wpReceiveText => 'To get paid, give your loved ones the phone number linked to your wallet or its RIB.';

  @override
  String get wpMyNumber => 'My number';

  @override
  String get wpMyRib => 'My RIB';

  @override
  String get wpMyWalletNumberCaps => 'MY WALLET NUMBER';

  @override
  String get wpNumberCopied => 'Number copied';

  @override
  String wpSendMeMoney(String wpPrettyPhone) {
    return 'Send me money on my Wydad Pay: $wpPrettyPhone';
  }

  @override
  String get wpReceivePhoneNote => 'Instant from another Wydad Pay: the sender chooses “Transfer › By phone number”.';

  @override
  String get wpReceiveRibNote => 'From any bank, by transfer. Timing depends on the sender’s bank.';

  @override
  String get wpNotifiedMoneyArrives => 'You are notified as soon as the money reaches your balance.';

  @override
  String wpOpsRange(String v, String v2, String total) {
    return 'Transactions $v to $v2 of $total';
  }

  @override
  String wpCardWillBeRemoved3(String wpCard, String cardmaskedPan) {
    return '$wpCard $cardmaskedPan will no longer be offered for your top-ups.';
  }

  @override
  String get wpOperation => 'Transaction';

  @override
  String get wpLevel1 => 'Level 1';

  @override
  String get wpLevel2 => 'Level 2';

  @override
  String get wpLevel3 => 'Level 3';

  @override
  String get tpAll => 'All';

  @override
  String get tpFootball => 'Football';

  @override
  String get tpBasketball => 'Basketball';

  @override
  String get tpEvents => 'Events';

  @override
  String get tpEventTypeCaps => 'EVENT TYPE';

  @override
  String get tpTicketing => 'Ticketing';

  @override
  String get tpTickets => 'Tickets';

  @override
  String get tpPrice => 'Price';

  @override
  String get tpReview => 'Review';

  @override
  String get tpPinCode => 'PIN code';

  @override
  String get tpEnterPinToPay => 'Enter your PIN to pay ';

  @override
  String get tpWithWydadPay => ' with Wydad Pay.';

  @override
  String get tpNothingDebited => 'Nothing is charged before you confirm.';

  @override
  String get tpRemoveOfferQ => 'Remove the listing?';

  @override
  String get tpRemoveOfferText => 'Your listing will no longer be visible on the Ticketplace. Your tickets become valid again immediately and their QR code is shown again.';

  @override
  String get tpRemoveOffer => 'Remove listing';

  @override
  String get tpKeepOffer => 'Keep listing';

  @override
  String get tpRemoveOfferFailed => 'Unable to remove the listing (already sold or reserved).';

  @override
  String get tpEnterValidAmount => 'Enter a valid amount.';

  @override
  String tpMinimumX(String tpMad) {
    return 'Minimum $tpMad.';
  }

  @override
  String tpMaximumX(String tpMad) {
    return 'Maximum $tpMad (2 × the price paid).';
  }

  @override
  String get tpEditPrice => 'Change price';

  @override
  String tpBetweenXY(String tpMad, String tpMad2) {
    return 'between $tpMad and $tpMad2';
  }

  @override
  String get tpServiceFee5 => 'Service fee (5%)';

  @override
  String get tpYouWillReceive => 'You will receive';

  @override
  String get tpSavePrice => 'Save price';

  @override
  String get tpEditImpossible => 'Cannot edit: remove the listing, then put your tickets back on sale.';

  @override
  String get tpEditFailed => 'Unable to edit the listing.';

  @override
  String get tpRepublishFailed => 'The listing was removed but republishing failed.';

  @override
  String get tpResellTickets => 'Resell tickets';

  @override
  String get tpNeedWalletTitle => 'You need a Wydad Pay to resell';

  @override
  String get tpNeedWalletText => 'Money from your sales is paid into your Wydad Pay. You don’t have one yet: create it, then resume your resale.';

  @override
  String get tpPaidOnSale => 'Paid as soon as it sells';

  @override
  String get tpPaidOnSaleText => 'The amount is credited as soon as a fan buys your tickets.';

  @override
  String get tpUsableEverywhere => 'Usable everywhere in the app';

  @override
  String get tpUsableEverywhereText => 'Tickets, Store, mobile top-up, or withdrawal to your bank.';

  @override
  String get tpPinSecured => 'Secured by PIN';

  @override
  String get tpPinSecuredText => 'Every outgoing transaction is confirmed with your code.';

  @override
  String get tpOpensCreation => 'Opens wallet creation, then brings you back here.';

  @override
  String get tpLater => 'Later';

  @override
  String get tpMatchesOnResale => 'Matches on resale';

  @override
  String tpNMatches(String length) {
    return '$length match(es)';
  }

  @override
  String get tpNoMatchOnResale => 'No matches on resale at the moment.';

  @override
  String get tpNoMatchTypeOnResale => 'No matches of this type on resale at the moment.';

  @override
  String get tpOfficialResale => 'Official resale';

  @override
  String get tpHeroTitle => 'You missed the sale, not the match!';

  @override
  String get tpHeroText => 'Fans resell their tickets at capped prices and with full security.';

  @override
  String get tpSeeOffersDown => 'See listings ↓';

  @override
  String get tpMyListings => 'My listings';

  @override
  String get tpCheckedTickets => 'Verified tickets';

  @override
  String get tpSecureTransfer => 'Secure transfer';

  @override
  String get tpProtectedPayment => 'Protected payment';

  @override
  String get tpSeeOffers => 'See listings';

  @override
  String tpResaleUntil(String close) {
    return 'Resale until $close';
  }

  @override
  String get tpSupporter => 'Fan';

  @override
  String get tpASupporter => 'a fan';

  @override
  String get tpSortRecent => 'Most recent';

  @override
  String get tpSortPriceAsc => 'Price: low to high';

  @override
  String get tpSortPriceDesc => 'Price: high to low';

  @override
  String get tpFilterSort => 'Filter and sort';

  @override
  String get tpSortByCaps => 'SORT BY';

  @override
  String get tpCategoryCaps => 'CATEGORY';

  @override
  String get tpAllFem => 'All';

  @override
  String get tpTicketCountCaps => 'NUMBER OF TICKETS';

  @override
  String get tpAllMasc => 'All';

  @override
  String get tpMaxBudgetCaps => 'MAXIMUM BUDGET (WHOLE LISTING)';

  @override
  String get tpNoLimit => 'No limit';

  @override
  String tpShowNOffers(String length) {
    return 'Show $length listing(s)';
  }

  @override
  String get tpReset => 'Reset';

  @override
  String get tpOfferDetails => 'Listing details';

  @override
  String get tpMatch => 'Match';

  @override
  String get tpCategory => 'Category';

  @override
  String get tpAccess => 'Entrance';

  @override
  String get tpTicketCount => 'Number of tickets';

  @override
  String get tpSeller => 'Seller';

  @override
  String tpSellerVerified(String tpSupporter) {
    return '$tpSupporter · verified';
  }

  @override
  String get tpOfferPrice => 'Listing price';

  @override
  String get tpServiceFee7 => 'Service fee (7%)';

  @override
  String get tpTotalAmount => 'Total amount';

  @override
  String get tpWholeOfferNote => 'The listing is bought as a whole. The tickets are reissued in your name and the seller’s are deactivated.';

  @override
  String get tpBuy => 'Buy';

  @override
  String tpResaleOpenUntil(String close) {
    return 'Resale open until $close';
  }

  @override
  String get tpNoOfferForMatch => 'No listings for this match yet.';

  @override
  String get tpNoOfferFilters => 'No listings match your filters.';

  @override
  String get tpResetFilters => 'Reset filters';

  @override
  String get tpFilters => 'Filters';

  @override
  String tpNOffers(String count) {
    return '$count listings';
  }

  @override
  String tpNOffer(String count) {
    return '$count listing';
  }

  @override
  String tpBySeller(String tpASupporter) {
    return 'by $tpASupporter';
  }

  @override
  String tpPerTicket(String tpMad) {
    return '$tpMad / ticket';
  }

  @override
  String get tpOneTicket => '1 ticket';

  @override
  String tpOffersRange(String v, String v2, String total) {
    return 'Listings $v to $v2 of $total';
  }

  @override
  String get tpRedirectBank => 'You will be redirected to the bank’s secure payment page to pay ';

  @override
  String get tpContinueToPayment => 'Continue to payment';

  @override
  String get tpPaymentFailedRetry => 'The payment did not go through. Try again.';

  @override
  String get tpPaymentNotConfirmed => 'The payment was not confirmed.';

  @override
  String get tpCardOrderFailed => 'Unable to create the order for card payment.';

  @override
  String tpErrorOccurred(String e) {
    return 'An error occurred: $e';
  }

  @override
  String get tpPaymentFailed => 'Payment failed';

  @override
  String get tpSummaryPayment => 'Summary and payment';

  @override
  String get tpOfferNotFound => 'Listing not found';

  @override
  String get tpReservationExpired => 'Reservation expired: the listing is available again.';

  @override
  String get tpReservedFor => 'Listing reserved for you for ';

  @override
  String get tpYourOrder => 'Your order';

  @override
  String get tpIssuedAfterPayment => 'The tickets are issued in your name after payment. The seller’s are deactivated.';

  @override
  String get tpPaymentMethod => 'Payment method';

  @override
  String get tpLoadingBalance => 'Loading balance…';

  @override
  String get tpWalletNotActive => 'Wydad Pay not activated';

  @override
  String get tpCardsSecure => 'Visa, Mastercard · secure payment';

  @override
  String tpInsufficientMissing(String tpMad) {
    return 'Insufficient balance: $tpMad missing. Top up your Wydad Pay or pay by card.';
  }

  @override
  String get tpAcceptTerms => 'I accept the Ticketplace terms. Tickets bought on resale can be neither exchanged nor refunded.';

  @override
  String tpPayX(String tpMad) {
    return 'Pay $tpMad';
  }

  @override
  String get tpBackToOffers => 'Back to listings';

  @override
  String get tpPaymentConfirmed => 'Payment confirmed';

  @override
  String tpTicketsInYourName(String n, String cat) {
    return 'Your $n $cat tickets are in your name. Find them in this match’s “My tickets”.';
  }

  @override
  String tpTicketInYourName(String cat) {
    return 'Your $cat ticket is in your name. Find it in this match’s “My tickets”.';
  }

  @override
  String get tpOrder => 'Order';

  @override
  String get tpPaidWith => 'Paid with';

  @override
  String get tpSeeMyTickets => 'See my tickets';

  @override
  String get tpBackToTicketplace => 'Back to the Ticketplace';

  @override
  String tpNewPriceSaved(String tpMad) {
    return 'New price saved: $tpMad.';
  }

  @override
  String get tpOfferRemoved => 'Listing removed. Your tickets are valid again.';

  @override
  String get tpMyListingsSub => 'The tickets you resell on the Ticketplace.';

  @override
  String tpActiveN(String length) {
    return 'Active ($length)';
  }

  @override
  String tpEndedN(String length) {
    return 'Ended ($length)';
  }

  @override
  String get tpNoActiveListing => 'No active listings';

  @override
  String get tpNoEndedListing => 'No ended listings';

  @override
  String get tpHowToResell => 'To resell tickets, open “My tickets” from your match card in Ticketing.';

  @override
  String get tpGoToTicketing => 'Go to Ticketing';

  @override
  String get tpReserved => 'Reserved';

  @override
  String tpListedOn(String d) {
    return 'Listed on $d';
  }

  @override
  String get tpSoldPaid => 'Sold · paid';

  @override
  String tpSoldOn(String d) {
    return 'Sold on $d';
  }

  @override
  String get tpRemoved => 'Removed';

  @override
  String tpRemovedOn(String d) {
    return 'Removed on $d';
  }

  @override
  String get tpExpired => 'Expired';

  @override
  String tpNoBuyerRemovedOn(String d) {
    return 'No buyer, removed on $d';
  }

  @override
  String get tpOnSale => 'On sale';

  @override
  String tpAutoRemoveOn(String replaceAll) {
    return 'auto-removal on $replaceAll';
  }

  @override
  String get tpRemove => 'Remove';

  @override
  String get tpSeeOrder => 'See order ›';

  @override
  String get tpBeingPaid => 'A fan is paying for your listing. It cannot be edited in the meantime (10 min maximum).';

  @override
  String tpTicketNName(String i1, String ticketName) {
    return 'Ticket $i1 · $ticketName';
  }

  @override
  String tpTicketN(String i1) {
    return 'Ticket $i1';
  }

  @override
  String tpMinPricePl(String tpMad) {
    return 'The amount cannot be lower than $tpMad, the price paid for these tickets.';
  }

  @override
  String tpMinPriceSg(String tpMad) {
    return 'The amount cannot be lower than $tpMad, the price paid for this ticket.';
  }

  @override
  String tpMaxPrice(String tpMad) {
    return 'The amount cannot exceed $tpMad, i.e. twice the price paid.';
  }

  @override
  String get tpListingFailed => 'Listing failed. Try again.';

  @override
  String tpContinueWithN(String n) {
    return 'Continue with $n tickets';
  }

  @override
  String get tpContinueWith1 => 'Continue with 1 ticket';

  @override
  String get tpChooseAtLeastOne => 'Choose at least one ticket';

  @override
  String get tpPutOnSale => 'Put on sale';

  @override
  String get tpSeeMyOrder => 'See my order';

  @override
  String get tpWhichTickets => 'Which tickets do you want to resell?';

  @override
  String tpOrderX(String orderRef) {
    return 'Order $orderRef';
  }

  @override
  String get tpTicketsToResell => 'Tickets to resell';

  @override
  String get tpOneOfferNote => 'The chosen tickets form a single listing, bought as a whole.';

  @override
  String get tpPricePaid => 'Price paid';

  @override
  String get tpMaximum => 'Maximum';

  @override
  String get tpAtWhatPrice => 'At what price?';

  @override
  String tpOriginalPriceNCaps(String n) {
    return 'ORIGINAL PRICE · $n TICKETS';
  }

  @override
  String get tpOriginalPrice1Caps => 'ORIGINAL PRICE · 1 TICKET';

  @override
  String get tpMaxAllowedCaps => 'MAXIMUM ALLOWED AMOUNT';

  @override
  String get tpOfferTotal => 'Total listing amount';

  @override
  String get tpBetween => 'Between ';

  @override
  String get tpAnd => ' and ';

  @override
  String tpForTheseN(String n) {
    return ' for these $n tickets.';
  }

  @override
  String get tpForThisTicket => ' for this ticket.';

  @override
  String get tpWhatYouGet => 'What you receive';

  @override
  String tpServiceFeeX(String feePct) {
    return 'Service fee ($feePct)';
  }

  @override
  String get tpYouGetAfterResale => 'You will receive after the resale';

  @override
  String get tpPricePerTicket => 'Price per ticket';

  @override
  String get tpBlockedDuringSale => 'During the sale, these tickets are locked: QR code hidden, transfer disabled.';

  @override
  String tpNoBuyerAt(String close) {
    return 'If there is no buyer by $close (2 h before kick-off), the listing is removed and my tickets become valid again.';
  }

  @override
  String get tpNoBuyer2h => 'If there is no buyer 2 h before kick-off, the listing is removed and my tickets become valid again.';

  @override
  String get tpCheckYourOffer => 'Check your listing';

  @override
  String get tpSeats => 'Seats';

  @override
  String tpNTicketsOnSale(String n) {
    return 'Your $n tickets are on sale';
  }

  @override
  String get tpTicketOnSale => 'Your ticket is on sale';

  @override
  String get tpOfferVisible => 'Your listing is visible on the Ticketplace. You will be notified as soon as a fan buys it.';

  @override
  String get tpAutoRemoval => 'Automatic removal';

  @override
  String get btNoCardStored => '. No card is stored.';

  @override
  String get btOrderFailed => 'The order could not be created. Try again.';

  @override
  String get btServerCheckTickets => 'The server is not responding. Check “My tickets” before trying again.';

  @override
  String btTopupX(String tpMad) {
    return 'Top up $tpMad';
  }

  @override
  String get btBackToMatches => 'Back to matches';

  @override
  String get btBuyTickets => 'Buy tickets';

  @override
  String get btMatchLoadFailed => 'Unable to load this match.';

  @override
  String get btRetry => 'Retry';

  @override
  String get btChooseCategory => 'Choose your category';

  @override
  String get btNoCategory => 'No category on sale for this match.';

  @override
  String get btSoldOut => 'Sold out';

  @override
  String get btFewSeats => 'Few seats left';

  @override
  String get btAvailable => 'Available';

  @override
  String btMaxPerFan(String maxQty) {
    return '$maxQty maximum per fan per match';
  }

  @override
  String get btPayment => 'Payment';

  @override
  String get btUnitPrice => 'Unit price';

  @override
  String get btTotalToPay => 'Total to pay';

  @override
  String get btCreateWalletOneTap => 'Create your Wydad Pay to pay in one tap.';

  @override
  String get btCreate => 'Create';

  @override
  String btMissingOnWallet(String tpMad) {
    return '$tpMad is missing on your Wydad Pay.';
  }

  @override
  String get btCashReservedNote => 'Your tickets are reserved while you pay at the agency. Without payment within the stated time, the reservation is cancelled.';

  @override
  String get btCashPayment => 'Cash payment';

  @override
  String get btYourPaymentRefCaps => 'YOUR PAYMENT REFERENCE';

  @override
  String get btShowRefAgency => 'Show this reference at a Chaabi Cash or Damane Cash agency with ';

  @override
  String get btReservedUntil => 'Tickets reserved until ';

  @override
  String get btToPayAtAgency => 'To pay at the agency';

  @override
  String btTicketCatCaps(String toUpperCase) {
    return 'TICKET · $toUpperCase';
  }

  @override
  String get btConfirmed => 'Confirmed';

  @override
  String get btBooked => 'You’re booked!';

  @override
  String btNTicketsInMyTickets(String qty) {
    return 'Your $qty tickets are in “My tickets”. The QR code will activate before kick-off.';
  }

  @override
  String get btTicketInMyTickets => 'Your ticket is in “My tickets”. The QR code will activate before kick-off.';

  @override
  String get btTicketForSomeone => 'Is a ticket for someone else?';

  @override
  String get btTransferIt => 'Transfer it, they will receive it in their app.';

  @override
  String get btNoMatchType => 'No matches of this type at the moment.';

  @override
  String get btUpcomingMatches => 'Upcoming matches';

  @override
  String get btPastMatches => 'Past matches';

  @override
  String get btBook => 'Book';

  @override
  String get btClosed => 'Closed';

  @override
  String get btTransfers => 'Transfers';

  @override
  String btGateX(String porte) {
    return 'Gate $porte';
  }

  @override
  String btBlockX(String bloc) {
    return 'Block $bloc';
  }

  @override
  String btRowX(String rang) {
    return 'Row $rang';
  }

  @override
  String btSeatX(String place) {
    return 'Seat $place';
  }

  @override
  String get btTransferAccepted => 'Transfer accepted: the tickets are in your name.';

  @override
  String get btTransferRejected => 'Transfer declined.';

  @override
  String get btYourFanId => 'Your Fan ID';

  @override
  String get btFanIdRequired => 'This match requires a Fan ID to accept tickets.';

  @override
  String get btAcceptTransfer => 'Accept transfer';

  @override
  String get btMyTicketsCaps => 'MY TICKETS';

  @override
  String get btChooseTicketsNext => 'You choose the tickets in the next step.';

  @override
  String get btBoughtOnTicketplace => 'Bought on the Ticketplace';

  @override
  String btOrderRef(String ref) {
    return 'Order $ref';
  }

  @override
  String btTicketNName(String indexOf, String ticketName) {
    return 'Ticket $indexOf · $ticketName';
  }

  @override
  String btTicketN(String indexOf) {
    return 'Ticket $indexOf';
  }

  @override
  String get btOnResale => 'On resale';

  @override
  String btOrderRefCaps(String ref) {
    return 'ORDER $ref';
  }

  @override
  String get btChooseTicketsPriceNext => 'You choose the tickets and price in the next step.';

  @override
  String btOnSaleNCaps(String n) {
    return 'ON SALE ON THE TICKETPLACE · $n TICKETS';
  }

  @override
  String get btOnSale1Caps => 'ON SALE ON THE TICKETPLACE · 1 TICKET';

  @override
  String get btSalePriceCaps => 'SALE PRICE';

  @override
  String get btYouWillReceiveCaps => 'YOU WILL RECEIVE';

  @override
  String get btBeingPaid => 'A fan is paying for your listing. It cannot be edited in the meantime.';

  @override
  String btAutoRemoveAt(String close) {
    return 'Automatic removal on $close if there is no buyer. Your tickets will then become valid again.';
  }

  @override
  String get btAutoRemove2h => 'Automatic removal 2 h before the match if there is no buyer. Your tickets will then become valid again.';

  @override
  String get btCannotResellBought => 'Tickets bought on the Ticketplace cannot be resold.';

  @override
  String get btResaleClosed => 'Resale is closed for this match (it ends 2 h before kick-off).';

  @override
  String get btSeeTicket => 'See ticket ›';

  @override
  String get trToLine => ' to\n';

  @override
  String get trInvalidEmail => 'Invalid email address.';

  @override
  String get trNotToYourself => 'You cannot transfer tickets to yourself.';

  @override
  String get trCannotVerifyEmail => 'Unable to verify this email.';

  @override
  String get trNotRegistered => 'This fan is not registered on the club app.';

  @override
  String get trInviteFailed => 'The invitation could not be sent.';

  @override
  String get trTransferFailed => 'The transfer failed.';

  @override
  String get trCannotCancel => 'Unable to cancel this transfer.';

  @override
  String get trCannotAccept => 'Unable to accept this transfer.';

  @override
  String get trCannotReject => 'Unable to decline this transfer.';

  @override
  String trOrderX(String startsWith) {
    return 'Order $startsWith';
  }

  @override
  String trBlockX(String secteur) {
    return 'Block $secteur';
  }

  @override
  String trTicketNCat(String counter, String cat) {
    return 'Ticket $counter · $cat';
  }

  @override
  String trTicketN(String counter) {
    return 'Ticket $counter';
  }

  @override
  String get trNoAccountEmail => 'No Wydad account uses this email.';

  @override
  String get trConfirmQ => 'Confirm the transfer?';

  @override
  String get trYouWillSend => 'You are about to send ';

  @override
  String trNTickets(String n) {
    return '$n tickets';
  }

  @override
  String get trIrreversible => 'Irreversible action. ';

  @override
  String get trOnceSent => 'Once sent, you can no longer cancel this transfer. Only the recipient can accept or decline it.';

  @override
  String get trConfirm => 'Confirm transfer';

  @override
  String trSeatLine(String dataporte, String datasecteur, String dataplace) {
    return 'Gate $dataporte · Block $datasecteur · Seat $dataplace';
  }

  @override
  String get trTransferTickets => 'Transfer tickets';

  @override
  String get trFreeNote => 'Free transfer to someone close to you. Once sent, it cannot be cancelled: only the recipient can accept or decline it.';

  @override
  String get trTicketsToTransfer => 'Tickets to transfer';

  @override
  String get trEdit => 'Edit';

  @override
  String get trRecipientEmail => 'Recipient’s email';

  @override
  String get trEmailHint => 'example@mail.com';

  @override
  String trRecipientVerifiedX(String recipientName) {
    return 'Recipient verified: $recipientName';
  }

  @override
  String get trRecipientVerified => 'Recipient verified';

  @override
  String get trScanQr => 'Scan their profile QR code';

  @override
  String get trSelectTicket => 'Select a ticket';

  @override
  String trTransferN(String n) {
    return 'Transfer $n tickets';
  }

  @override
  String get trTransfer1 => 'Transfer 1 ticket';

  @override
  String get trUnknownDate => 'Unknown date';

  @override
  String get trPendingStatus => 'Pending';

  @override
  String get trAccepted => 'Accepted';

  @override
  String get trRejected => 'Declined';

  @override
  String get trUnknown => 'Unknown';

  @override
  String get trDetails => 'Transfer details';

  @override
  String get trEventCaps => 'EVENT';

  @override
  String get trInfoCaps => 'TRANSFER DETAILS';

  @override
  String get trDate => 'Transfer date';

  @override
  String get trTicketCount => 'Number of tickets';

  @override
  String trTransferredCaps(String length) {
    return 'TRANSFERRED TICKETS · $length';
  }

  @override
  String get trUnknownNumber => 'Unknown No.';

  @override
  String trSeatLine2(String porte, String secteur, String place) {
    return 'Gate $porte • Sector $secteur • Seat $place';
  }

  @override
  String get trMustRegisterFirst => ' - The user must sign up first';

  @override
  String trServerError(String statusCode) {
    return 'Server error: $statusCode';
  }

  @override
  String homeVersionLine(String currentAppVersion, String versionRequired) {
    return 'Current version: $currentAppVersion  •  Required: $versionRequired';
  }

  @override
  String get homeSeeAll => 'See all';

  @override
  String get homeNews => 'News';

  @override
  String get homeWalletTagline => 'Pay · Transfer · Top up';

  @override
  String get home24OffersCaps => '24 LISTINGS';

  @override
  String get homeStand => 'Stand';

  @override
  String get homePitch => 'Pitch side';

  @override
  String get homeNew2627 => 'NEW 26/27';

  @override
  String get homeKappaJerseys => 'Official Kappa jerseys';

  @override
  String get homeVipTicketCaps => 'VIP TICKET TO WIN';

  @override
  String get homeQuizVoteCaps => 'QUIZ · MAN OF THE MATCH VOTE';

  @override
  String get homeBrandText => 'The lifestyle collection on wacofficialbrand.com';

  @override
  String get homeSaleOpenCaps => 'SALE OPEN';

  @override
  String get homeSaleClosedCaps => 'SALE CLOSED';

  @override
  String get homeNewsOfficialCaps => 'NEWS · OFFICIAL PAGE';

  @override
  String get homeSeeNews => 'See the news';

  @override
  String get homeVisitPage => 'Visit the page';

  @override
  String get homeClose => 'Close';

  @override
  String get nwLink => 'Link';

  @override
  String get nwRefresh => 'Refresh';

  @override
  String get nwOpenInBrowser => 'Open in browser';

  @override
  String get nwExternalLink => 'External link';

  @override
  String get nwVideoLoadError => 'Video loading error';

  @override
  String get nwVideo => 'Video';

  @override
  String get nwCannotLoadVideo => 'Unable to load the video';

  @override
  String get nwNoVideo => 'No video available';

  @override
  String get nwFullscreen => 'Full screen';

  @override
  String get nwLoadingVideo => 'Loading video...';

  @override
  String get nwNoDescription => 'No description';

  @override
  String nwErrorCode(String statusCode) {
    return 'Error: $statusCode';
  }

  @override
  String nwErrorX(String e) {
    return 'Error: $e';
  }

  @override
  String nwYears(String y) {
    return '$y years';
  }

  @override
  String nwYear(String y) {
    return '$y year';
  }

  @override
  String nwMonths(String v) {
    return '$v months';
  }

  @override
  String nwDays(String inDays) {
    return '$inDays days';
  }

  @override
  String nwDay(String inDays) {
    return '$inDays day';
  }

  @override
  String get nwJustNow => 'just now';

  @override
  String get nwWydadNews => 'Wydad news';

  @override
  String get nwSearchNews => 'Search the news...';

  @override
  String get nwLoadError => 'Loading error';

  @override
  String get nwCannotLoadNews => 'Unable to load the news';

  @override
  String get nwNoNews => 'No news found';

  @override
  String nwNoResultFor(String searchQuery) {
    return 'No results for \"$searchQuery\"';
  }

  @override
  String get nwNoPostsYet => 'The Wydad page has not published any news yet';

  @override
  String get nwClearSearch => 'Clear search';

  @override
  String get nwNewsItem => 'News';

  @override
  String get nwOfficialPage => 'Official Wydad page';

  @override
  String get nwPhotos => 'Photos';

  @override
  String get nwSeeOnFacebook => 'See on Facebook';

  @override
  String get qzQuiz => 'Quiz';

  @override
  String qzCorrectAnswerX(String qcorrectAnswer) {
    return 'Correct answer: $qcorrectAnswer';
  }

  @override
  String get qzLoading => 'Loading quiz...';

  @override
  String qzQuestionXofY(String currentQuestionIndex1, String length) {
    return 'Question $currentQuestionIndex1 / $length';
  }

  @override
  String get qzToday => 'Quiz of the day';

  @override
  String qzNQuestionsClub(String length) {
    return '$length questions about the club';
  }

  @override
  String qzNQuestions(String length) {
    return '$length questions';
  }

  @override
  String get qzRewards => 'Rewards';

  @override
  String get qzQuestions => 'Questions';

  @override
  String get qzPerQuestion => 'Per question';

  @override
  String get qzDuration => 'Duration';

  @override
  String get qzCorrectAnswer => 'Correct answer';

  @override
  String get qzYourAnswer => 'Your answer';

  @override
  String get qzAnswerFast => 'Answer quickly: the faster you are, the more points you earn.';

  @override
  String get qzCorrectAnswers => 'correct answers';

  @override
  String qzPlusPoints(String score30) {
    return '+$score30 points';
  }

  @override
  String get qzInDraw => 'You are entered in the draw';

  @override
  String get qz2Tickets => '2 tickets for the next match';

  @override
  String get qzBackHome => 'Back to home';

  @override
  String qzScoreSaved(String yourScoreOf, String score, String length) {
    return 'Score saved · $yourScoreOf $score/$length';
  }

  @override
  String get qzNewTomorrow => 'New quiz tomorrow at 12:00';

  @override
  String get cbCustomer => 'Customer';

  @override
  String get cbServiceUnavailable => 'Service temporarily unavailable.';

  @override
  String get cbConnectionError => 'Connection error. Check your network.';

  @override
  String get cbGreeting => 'I am the PMG ticketing advisor, please describe your problem.';

  @override
  String get cbSendFailed => 'Unable to send the message.';

  @override
  String get cbAdvisorUnavailable => 'Advisor unavailable';

  @override
  String get cbHours => 'Our advisors are available from 9 am to 11 pm. Please try again during opening hours.';

  @override
  String get cbEnded => 'Conversation ended';

  @override
  String get cbEndedText => 'The advisor has ended the conversation. Thank you for your visit.';

  @override
  String get cbAdvisor => 'Advisor';

  @override
  String get cbAssistant => 'Assistant';

  @override
  String get cbOnline => 'Online';

  @override
  String get cbWriteMessage => 'Write a message...';

  @override
  String get bqMainPartner => 'Main partner';

  @override
  String get bqOfficialPartner => 'Official partner';

  @override
  String get bqOfficialBrand => 'Official brand';

  @override
  String get bqOfficialKit => 'Official kit supplier · Official WAC Store';

  @override
  String bqLeavingApp(String nom) {
    return 'You are leaving the WAC app to open the $nom website.';
  }

  @override
  String bqSiteUnavailable(String nom) {
    return 'The $nom website is not available yet.';
  }

  @override
  String get bqOpenSite => 'Open the website';

  @override
  String get bqStayInApp => 'Stay in the app';

  @override
  String get bqWelcome => 'Welcome to the Wydad Store. Find the club’s official shops and our partners’ offers.';

  @override
  String get bqWacStoresCaps => 'WAC STORES';

  @override
  String get bqIconView => 'Icon view';

  @override
  String get bqBannerView => 'Banner view';

  @override
  String get bqOurPartnersCaps => 'OUR PARTNERS';

  @override
  String get bqPartnersLoadFailed => 'Unable to load the partners.';

  @override
  String get smSeatDetails => 'Seat details';

  @override
  String get smNumber => 'Number';

  @override
  String get smBuySeat => 'Buy this seat';

  @override
  String get smSeatReserved => 'This seat is reserved';

  @override
  String get smSeatUnavailable => 'This seat is not available';

  @override
  String get smSold => 'Sold';

  @override
  String get smSelected => 'Selected';

  @override
  String smSeatAdded(String label) {
    return 'Seat $label added to cart';
  }

  @override
  String get smChooseSeat => 'Choose your seat';

  @override
  String get epNamePlaceholder => '[FIRST LAST NAME]';

  @override
  String get prSlide1Title => 'Your matches, in your pocket';

  @override
  String get prSlide1Text => 'Tickets, resale and QR code in one place.';

  @override
  String get prSlide2Title => 'Pay for everything, everywhere';

  @override
  String get prSlide2Text => 'Top up, transfer and pay in one tap.';

  @override
  String get prSlide3Title => 'Live every match';

  @override
  String get prSlide3Text => 'Vote, play and win tickets.';

  @override
  String get prSkip => 'Skip';

  @override
  String get prNext => 'Next';

  @override
  String get prHaveAccount => 'I already have an account';

  @override
  String get prContinueNoAccount => 'Continue without an account';

  @override
  String get fmGoalkeeper => 'Goalkeeper';

  @override
  String get fmMorocco => 'Morocco';

  @override
  String get fmCenterBack => 'Centre-back';

  @override
  String get fmNetherlands => 'Netherlands';

  @override
  String get fmBrazil => 'Brazil';

  @override
  String get fmLeftBack => 'Left-back';

  @override
  String get fmRightBack => 'Right-back';

  @override
  String get fmDefMid => 'Defensive midfielder';

  @override
  String get fmCenterMid => 'Central midfielder';

  @override
  String get fmLeftWing => 'Left winger';

  @override
  String get fmRightWing => 'Right winger';

  @override
  String get fmStriker => 'Striker';

  @override
  String get fmLineupCaps => 'TEAM LINE-UP';

  @override
  String get fmSubstitute => 'Substitute';

  @override
  String get fmUnknownPlayer => 'Unknown player';

  @override
  String get fmNationality => 'Nationality';

  @override
  String get fmAge => 'Age';

  @override
  String fmAgeYears(String player) {
    return '$player years';
  }

  @override
  String get fmRate => 'Rate';

  @override
  String get fmReplace => 'Replace';

  @override
  String get fpPaymentFailed => 'Payment failed';

  @override
  String get fpPaymentFailedExcl => 'Payment failed!';

  @override
  String get fpPaymentErrorText => 'An error occurred during payment. Please try again.';

  @override
  String get fpBackToEvents => 'Back to events';

  @override
  String get thEvent => 'Event';

  @override
  String get ldLoading => 'Loading...';

  @override
  String fmAgeYears2(String playerage) {
    return '$playerage years';
  }

  @override
  String get mnPlayer => 'Player';

  @override
  String get swShowCode => 'Show this code at the entrance. Brightness is increased automatically.';

  @override
  String swKickoffDH(String inDays, String remainder) {
    return 'Kick-off in $inDays d $remainder h';
  }

  @override
  String swKickoffHM(String inHours, String remainder) {
    return 'Kick-off in $inHours h $remainder';
  }

  @override
  String swKickoffM(String inMinutes) {
    return 'Kick-off in $inMinutes min';
  }

  @override
  String get swKickoffSoon => 'Kick-off imminent';

  @override
  String swHolder(String holder) {
    return '$holder · Holder';
  }

  @override
  String swAvailableIn(String remaining) {
    return 'Available in $remaining';
  }

  @override
  String get swAccessCaps => 'ENTRANCE';

  @override
  String swTicketXofY(String currentIndex1, String total) {
    return 'Ticket $currentIndex1 / $total';
  }

  @override
  String get swIndividualTicket => 'Each ticket is individual and admits one person only. Each accompanied child must have their own ticket.';

  @override
  String swResellN(String length) {
    return 'Resell $length';
  }

  @override
  String get swResell => 'Resell';

  @override
  String get swResaleClosed => 'Resale is closed (less than 2 h before the match).';

  @override
  String get swNowOnSale => 'Your tickets are now on sale on the Ticketplace!';

  @override
  String get swMon => 'Mon.';

  @override
  String get swTue => 'Tue.';

  @override
  String get swWed => 'Wed.';

  @override
  String get swThu => 'Thu.';

  @override
  String get swFri => 'Fri.';

  @override
  String get swSat => 'Sat.';

  @override
  String get swSun => 'Sun.';

  @override
  String swCountDHM(String days, String hours, String minutes) {
    return '${days}d ${hours}h ${minutes}min';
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
  String get swNothingToResell => 'No ticket in this order can be resold.';

  @override
  String get pfErrLoad => 'Unable to load your profile.';

  @override
  String get pfErrSave => 'Your details could not be saved.';

  @override
  String get pfErrLogoutOthers => 'The other devices could not be signed out.';

  @override
  String get pfErrDelete => 'Account deletion failed.';

  @override
  String get pfAppLanguage => 'App language';

  @override
  String get pfLangArabic => 'Language: العربية. The app switches to right-to-left display.';

  @override
  String pfLangX(String value) {
    return 'Language: $value.';
  }

  @override
  String get pfArabicRtl => 'In Arabic, the whole app is displayed right to left.';

  @override
  String get pfLogoutQ => 'Sign out?';

  @override
  String get pfLogoutText => 'Your tickets stay on your account. To show them on match day, sign in again with your email and password.';

  @override
  String get pfSignMeOut => 'Sign me out';

  @override
  String get pfTermsSoon => 'The terms of use will soon be available in the app.';

  @override
  String get pfProfile => 'Profile';

  @override
  String get pfFanWac => 'Fan · WAC';

  @override
  String get pfShareProfile => 'Share my profile';

  @override
  String get pfInfoSub => 'Name, phone, ID, password';

  @override
  String get pfSecurity => 'Security';

  @override
  String get pfSecuritySub => 'Connected device, sign out other devices';

  @override
  String get pfPreferences => 'Preferences';

  @override
  String get pfNotifications => 'Notifications';

  @override
  String get pfPushWhatsapp => 'Push and WhatsApp';

  @override
  String get pfLanguage => 'Language';

  @override
  String get pfHelp => 'Help';

  @override
  String get pfHelpContact => 'Help and contact';

  @override
  String get pfHelpSub => 'FAQ, WhatsApp, email';

  @override
  String get pfTerms => 'Terms and privacy';

  @override
  String get pfLogout => 'Sign out';

  @override
  String get pfAppWac => 'WAC app';

  @override
  String pfAppVersion(String version) {
    return 'WAC app · version $version';
  }

  @override
  String pfIdX(String id) {
    return 'ID · WAC-$id';
  }

  @override
  String get pfQrText => 'Have someone close to you scan this code to transfer you a ticket. You will then need to accept the transfer.';

  @override
  String pfShareIdText(String mail) {
    return 'Hello, to send me tickets through the Wydad Ticketing app, please use the following email address: $mail';
  }

  @override
  String get pfShareId => 'Share my ID';

  @override
  String get pfEnterFirstName => 'Enter your first name.';

  @override
  String get pfEnterLastName => 'Enter your last name.';

  @override
  String get pfMoroccanNumber => '9-digit Moroccan number.';

  @override
  String get pfCinFormat => 'Expected format: 1 or 2 letters then digits, e.g. BK123456.';

  @override
  String get pfEnterCurrentPw => 'Enter your current password.';

  @override
  String get pfPwRules => 'At least 8 characters, with an uppercase letter and a digit.';

  @override
  String get pfPwDifferent => 'Choose a password different from the current one.';

  @override
  String get pfSavedWithPw => 'Details and password saved.';

  @override
  String get pfSaved => 'Details saved.';

  @override
  String get pfEmailLocked => 'The email cannot be changed. ';

  @override
  String get pfContactSupport => 'Contact support';

  @override
  String get pfIdCardNumber => 'National ID number';

  @override
  String get pfPassword => 'Password';

  @override
  String get pfCurrentPassword => 'Current password';

  @override
  String get pfNewPassword => 'New password';

  @override
  String get pf8Chars => '8 characters minimum';

  @override
  String get pfLeaveEmpty => 'Leave these fields empty if you are not changing your password.';

  @override
  String get pfSave => 'Save';

  @override
  String get pfDeleteQ => 'Delete my account?';

  @override
  String get pfDeleteText => 'Deletion is permanent. Your upcoming tickets and your Ticketplace listings will be lost. Your Wydad Pay must be closed separately.';

  @override
  String get pfPwToConfirm => 'Enter your password to confirm';

  @override
  String get pfDeletePermanently => 'Delete permanently';

  @override
  String get pfEnterPwToConfirm => 'Enter your password to confirm.';

  @override
  String get pfSecurityIntro => 'Manage your account security and active sessions.';

  @override
  String get pfOneDevice1 => 'Your account can only be signed in on ';

  @override
  String get pfOneDevice2 => 'one phone at a time';

  @override
  String get pfOneDevice3 => '. Signing in on another phone signs this one out.';

  @override
  String get pfConnectedDevice => 'Connected device';

  @override
  String get pfThisDevice => 'This device';

  @override
  String pfDeviceThis(String device) {
    return '$device · this device';
  }

  @override
  String get pfActiveSession => 'Active session';

  @override
  String pfConnectedSince(String since) {
    return 'Signed in since $since';
  }

  @override
  String get pfLogoutOthersTitle => 'Sign out of other devices';

  @override
  String get pfLogoutOthersText => 'Ends all your active sessions on other phones and browsers.';

  @override
  String get pfOthersClosed => 'All other sessions have been closed.';

  @override
  String get pfLogoutOthersBtn => 'Sign out other devices';

  @override
  String get pfChangePw => 'Change my password';

  @override
  String get pfChangePwSub => 'Current password, then new one';

  @override
  String get pfDeleteAccount => 'Delete my account';

  @override
  String get pfChannels => 'Channels';

  @override
  String get pfPush => 'Push notifications';

  @override
  String get pfOnThisPhone => 'On this phone';

  @override
  String get pfWhatsapp => 'WhatsApp';

  @override
  String get pfWaSub => 'Ticket sale openings only';

  @override
  String get pfNotifyMeOf => 'Notify me about';

  @override
  String get pfSaleOpenings => 'Ticket sale openings';

  @override
  String get pfAsSoonOnSale => 'As soon as a match goes on sale';

  @override
  String get pfMatchDay => 'Match day reminders';

  @override
  String get pfMatchDaySub => 'QR code available, gates opening';

  @override
  String get pfTpSub => 'Your sales and purchases';

  @override
  String get pfPaySub => 'Transactions on your wallet';

  @override
  String get pfNews => 'News';

  @override
  String get pfNewsSub => 'The club’s big news';

  @override
  String get pfFzSub => 'Quizzes, votes and contests';

  @override
  String get pfFaq1Q => 'How do I buy a ticket?';

  @override
  String get pfFaq1A => 'In Events, tap “Book” on the match card, choose the category and number of tickets (4 maximum per match), then pay with Wydad Pay, card or at an agency.';

  @override
  String get pfFaq2Q => 'How do I resell a ticket?';

  @override
  String get pfFaq2A => 'Open “My tickets” on the match card, choose the order then “Resell tickets”. You need a Wydad Pay: the money is paid into it as soon as it sells.';

  @override
  String get pfFaq3Q => 'How do I receive a ticket from someone?';

  @override
  String get pfFaq3A => 'In Profile, tap “Share my profile” and have your QR code scanned. You then accept the transfer.';

  @override
  String get pfFaq4Q => 'I was signed out: my account is open on another phone';

  @override
  String get pfFaq4A => 'An account can only be signed in on one phone. Sign in again; if it wasn’t you, change your password in Security.';

  @override
  String get pfFaq5Q => 'I forgot my password';

  @override
  String get pfFaq5A => 'On the sign-in screen, tap “Forgot password?”: a reset code is sent to your email.';

  @override
  String get pfContactSoon => 'This contact will be available soon. Use the assistant in the meantime.';

  @override
  String get pfReplyDaytime => 'Reply during the day';

  @override
  String get pfWithin48h => 'Within 48 h';

  @override
  String get pfImmediate => 'Immediate';

  @override
  String get pfFaq => 'Frequently asked questions';

  @override
  String get pfAlreadyTitle => 'You are already signed in on another phone';

  @override
  String get pfAlreadyText => 'Your account can only be open on one phone at a time.';

  @override
  String get pfAlreadyNote => 'Sign out on the other phone (Profile › Sign out), then try again here. Don’t have the other phone anymore? Reset your password.';

  @override
  String get pfRetryLogin => 'Try signing in again';

  @override
  String get pfForgotPw => 'Forgot password?';

  @override
  String get pfSignedOutTitle => 'You have been signed out';

  @override
  String get pfSignedOutText => 'Your account was opened on another phone, or your session expired.';

  @override
  String get pfNotYou => 'Wasn’t you? Sign in again, then change your password: this will sign the other phone out.';

  @override
  String get pfSignInAgain => 'Sign in again';

  @override
  String get tpSeeEvents => 'See events';

  @override
  String get pfTermsSub => 'Terms of use and sale, personal data';

  @override
  String get pfFaq4Q2 => 'My account is open on another phone, what should I do?';

  @override
  String get pfFaq4A2 => 'Your account can only be signed in on one phone at a time. To sign in again: open Profile, then Security (in the app or on the website), enter your password and tap “Sign out other devices”. You can then sign in on this phone. Note: you can stay signed in on both the website and the app at the same time.';

  @override
  String get pfCguPreamble => 'Preamble';

  @override
  String get pfCguP0 => 'The ticketing services of the official Wydad Athletic Club application (“the Application”) are provided by Play Management Group. By creating an account, you accept these terms. Confirming a payment constitutes irrevocable acceptance of these terms for the order concerned.';

  @override
  String get pfCgu1 => '1 – General provisions';

  @override
  String get pfCgu1a => '1-1 Parties. Wydad Athletic Club (WAC) – Football Section, a public limited company, Avenue des Sports, Casablanca. Play Management Group (PMG), a company under Moroccan law, Casablanca Trade Register No. 553419, rue Soumaya, résidence Shehrazade 3, 5th floor, No. 22, Palmiers, Casablanca. PMG acts as the WAC’s intermediary for sales: these terms cover the sale and services of the Application, not the organisation of matches.';

  @override
  String get pfCgu1b => '1-2 Purpose. To define the rights and obligations of the parties for the use of the Application and the remote purchase of WAC tickets and season passes.';

  @override
  String get pfCgu1c => '1-3 Amendment. PMG and the WAC may amend these terms at any time; the Member is informed in the Application. The applicable terms are those in force on the date of the order. The invalidity of one clause does not affect the others.';

  @override
  String get pfCgu2 => '2 – Account';

  @override
  String get pfCgu2a => '2-1 Creation. Buying, reselling, transfers and Wydad Pay require an account. Without an account, the Application lets you browse the news, the calendar and the Store. The Member provides a first and last name matching their ID, as tickets are nominative. The email address is used as the login and can only be changed by support.';

  @override
  String get pfCgu2b => '2-2 One phone. An account can only be signed in on one phone at a time, but can be signed in on the Application and the website at the same time. To change phone, the Member signs out of other devices from Profile > Security, with their password.';

  @override
  String get pfCgu2c => '2-3 Security. The Member keeps their password secret. Any operation carried out from their account is deemed to have been carried out by them.';

  @override
  String get pfCgu2d => '2-4 Deletion and suspension. The Member can delete their account from Profile > Security; their upcoming tickets and active listings are then lost. PMG and the WAC may suspend an account in the event of fraud, resale outside the Ticketplace or breach of these terms.';

  @override
  String get pfCgu3 => '3 – Ticketing';

  @override
  String get pfCgu3a => '3-1 Order. The order is final once payment is confirmed, notified in the Application and by email. A Member holds a maximum of 4 tickets per match, including transfers and the Ticketplace. PMG and the WAC may refuse an order for legitimate reasons, notably abnormal quantities. For cash payment at an agency, tickets are reserved for 2 hours.';

  @override
  String get pfCgu3b => '3-2 Ticket. The ticket is nominative and available only in the Application. Its QR code activates 3 hours before kick-off and refreshes regularly: a screenshot will not get you in. A ticket grants access only once; any exit is final.';

  @override
  String get pfCgu3c => '3-3 Stadium access. ID matching the name on the ticket may be requested. The Member complies with the WAC regulations, the rules of the FRMF, the LNFP and the CAF and the safety instructions. Minors not accompanied by their guardian are not admitted.';

  @override
  String get pfCgu3d => '3-4 Cancellation and refund. No right of withdrawal. A ticket is neither taken back, exchanged nor refunded, including if the phone is lost, unless the match is cancelled. In that case, only the ticket price is refunded to its holder, to the payment method used or to Wydad Pay, within a maximum of 30 days after the scheduled date. The Member is informed of any cancellation or change by notification and email.';

  @override
  String get pfCgu3e => '3-5 Force majeure. The WAC is not liable in the event of force majeure or the act of a third party: bad weather, strikes, regulatory changes, ground suspension, decision of an authority, unavailability of the stadium.';

  @override
  String get pfCgu4 => '4 – Season pass';

  @override
  String get pfCgu4a => 'The season pass card, available in the Application’s Wallet, gives access to WAC home matches in the Botola Pro Inwi for the season concerned. It is strictly personal and requires the subscriber’s identity and address to be known. Any fraud or breach of safety rules results in termination of the pass, without refund and without prejudice to prosecution. The WAC may adapt the use of season passes for exceptional events, without compensation.';

  @override
  String get pfCgu5 => '5 – Transfers and Ticketplace';

  @override
  String get pfCgu5a => '5-1 Resale. Any resale of a ticket outside the Ticketplace is prohibited; a ticket resold elsewhere may be cancelled without refund.';

  @override
  String get pfCgu5b => '5-2 Transfer. A ticket can be transferred free of charge to another Member, who must accept it before kick-off; otherwise it returns to the sender, who can cancel as long as the transfer has not been accepted. Once accepted, a new ticket is issued in the recipient’s name.';

  @override
  String get pfCgu5c => '5-3 Ticketplace. Official resale service between Members, reserved for tickets bought through official ticketing:';

  @override
  String get pfCgu5d => '• the seller must have a Wydad Pay, into which the proceeds of the sale are paid;';

  @override
  String get pfCgu5e => '• the price is between the price paid and twice that price;';

  @override
  String get pfCgu5f => '• service fees: 5% deducted for the seller, 7% added for the buyer;';

  @override
  String get pfCgu5g => '• the buyer has 10 minutes to pay; unsold listings are removed 2 hours before the match;';

  @override
  String get pfCgu5h => '• a ticket bought on the Ticketplace cannot be resold.';

  @override
  String get pfCgu6 => '6 – Wydad Pay';

  @override
  String get pfCgu6a => 'Wydad Pay is an electronic wallet offered with Chari Money, a licensed payment institution, under its own general terms accepted when opening the wallet. The wallet is linked to the Member’s phone number; every outgoing operation is confirmed with a PIN. Limits per operation depend on the verification level: 1,000, 4,000 or 20,000 MAD.';

  @override
  String get pfCgu7 => '7 – Store, Fan Zone and notifications';

  @override
  String get pfCgu7a => '7-1 Store. The Store’s shops are managed directly by our partners, under their own terms. For any complaint, the Member contacts the shop concerned directly.';

  @override
  String get pfCgu7b => '7-2 Fan Zone. Games are free with no purchase necessary. Prizes are awarded according to each game’s rules and cannot be exchanged or resold.';

  @override
  String get pfCgu7c => '7-3 Notifications. With the Member’s consent, the Application sends push and WhatsApp notifications, which can be changed in Profile > Notifications.';

  @override
  String get pfCgu8 => '8 – Price, payment and complaints';

  @override
  String get pfCgu8a => '8-1 Price. In dirhams, all taxes included; the price confirmed at the time of order is final.';

  @override
  String get pfCgu8b => '8-2 Payment. By Wydad Pay, bank card or cash at an agency. Card payments are secured by the Centre Monétique Interbancaire (CMI). The Member guarantees that they are authorised to use the chosen payment method.';

  @override
  String get pfCgu8c => '8-3 Complaints. Customer service: contact@wydadticketing.com, or Profile > Help and contact. Any error on a ticket must be reported within 48 hours.';

  @override
  String get pfCgu8d => '8-4 Applicable law. Moroccan law; any dispute is submitted to the competent court.';

  @override
  String get pfCgu9 => '9 – Personal data';

  @override
  String get pfCgu9a => 'The data collected (identity, email, phone, orders, tickets, transfers, resales, preferences, connected device) are used to manage the account, link each ticket to its holder, process payments and refunds, prevent fraud and inform the Member. They are intended for the WAC and PMG, and are passed on to technical and payment providers only to deliver the services.';

  @override
  String get pfCgu9b => 'In accordance with Law 09-08, you have the right to access, rectify and object to the processing of your personal data, which you can exercise from Profile > My details or at contact@wydadticketing.com. This processing has been declared to the CNDP under number D-GC-1279/2025.';

  @override
  String get pfCgu9c => 'The Application uses technical identifiers for the session, security and measuring how it works. The phone’s advertising identifiers are only used with the Member’s consent.';

  @override
  String get pfTermsPdfSoon => 'The PDF version of the terms will be available soon.';

  @override
  String get pfTermsTitle => 'General terms of use and sale';

  @override
  String get pfTermsDate => 'In force as of 22/11/2026';

  @override
  String get pfTermsQuestion => 'Any questions? contact@wydadticketing.com';

  @override
  String get pfWaMessage => 'I’m contacting you from the Wydad Ticketing app.';

  @override
  String get tpBaasFailed => 'The card payment failed.';

  @override
  String get tpBaasCard => 'Chari bank card';

  @override
  String get tpBaasCardSub => 'Visa, Mastercard · 3D Secure · saved cards';

  @override
  String get tpBaas3ds => '3D Secure verification';

  @override
  String get tpNoPaymentMethod => 'No payment method is available at the moment.';

  @override
  String get bqKappaSoon => 'The Kappa store will be available in the app soon. Stay tuned!';

  @override
  String get fzSubtitle => 'Play, vote and try to win your seats.';

  @override
  String get fzLive => 'LIVE';

  @override
  String get fzVoteOpen => 'Voting open';

  @override
  String get fzMotmTitle => 'Man of the match';

  @override
  String get fzMotmBadge => 'AFTER EVERY MATCH';

  @override
  String get fzMotmSub => 'Elect the best player of the match';

  @override
  String get fzVoteNow => 'Vote now';

  @override
  String get fzSeeResults => 'See results';

  @override
  String get fzVote => 'Vote';

  @override
  String get fzQuizTitle => 'Quiz of the day';

  @override
  String get fzQuizBadge => 'TEST YOURSELF';

  @override
  String get fzQuizSub => 'Questions about the club';

  @override
  String get fzPlay => 'Play';

  @override
  String get fzPotmTitle => 'Player of the month';

  @override
  String fzPotmBadge(String month) {
    return 'VOTE · $month';
  }

  @override
  String get fzPotmSub => 'Vote for your player of the month';

  @override
  String get fzPotmSoon => 'Player of the month voting is coming to the app very soon.';

  @override
  String get fzMoreTitle => 'More games are coming';

  @override
  String get fzMoreSub => 'Predictions, challenges, contests… stay tuned so you don\'t miss anything.';

  @override
  String fzUnavailable(String game) {
    return '$game is not available at the moment. Come back soon!';
  }

  @override
  String get fzNoMatchVote => 'No vote is open right now. Man of the match voting opens during every Wydad match.';

  @override
  String tpMatchesRange(String v, String v2, String total) {
    return 'Matches $v to $v2 of $total';
  }

  @override
  String get tpBaasNoSavedCard => 'No card saved on your account. Enter your card: it will be saved after the first successful payment.';

  @override
  String get hmDiscover => 'Discover';

  @override
  String get hmOfficialPageCaps => '· OFFICIAL PAGE';

  @override
  String get hmSeeArticle => 'Read the news';

  @override
  String get nwFeaturedCaps => 'FEATURED';

  @override
  String get nwFacebookCaps => 'ON FACEBOOK';

  @override
  String get nwOfficialCaps => 'OFFICIAL NEWS';

  @override
  String get tkEventEndedMsg => 'This event is over: you can no longer resell or transfer these tickets.';

  @override
  String get hmEventEndedCaps => 'EVENT OVER';

  @override
  String get obSelectHint => 'Tick tickets to transfer or resell them';

  @override
  String obSelectedCount(String n) {
    return '$n ticket(s) selected';
  }

  @override
  String get obNotTransferable => 'Some selected tickets cannot be transferred.';

  @override
  String get obNotResellable => 'Some selected tickets cannot be resold.';

  @override
  String get obResellSameCategory => 'Select tickets from the same category to resell them.';

  @override
  String obCannotResellX(String ticket, String reason) {
    return '$ticket cannot be resold: $reason';
  }

  @override
  String get obReasonEnded => 'the event is over.';

  @override
  String get obReasonClosed => 'resale is closed (less than 2 h before the match).';

  @override
  String get obReasonTicketplace => 'it was bought on the Ticketplace.';

  @override
  String get obReasonSentTransfer => 'you transferred it to someone else.';

  @override
  String get obReasonOnResale => 'it is already on resale.';

  @override
  String get obReasonPrinted => 'it has already been printed.';

  @override
  String get obReasonUsed => 'it has already been used.';

  @override
  String get obReasonTransferPending => 'a transfer is pending for this ticket.';

  @override
  String get obReasonTransferRejected => 'its transfer was rejected.';

  @override
  String get obReasonInvalid => 'this ticket is not valid.';

  @override
  String wpTransferShareMsg(String amount, String date, String time, String sender) {
    return 'Hi 👋\nI just sent you $amount to your Wydad Pay wallet.\nThe amount is already available in your account.\n📅 $date at $time\n— $sender\nOpen Wydad Pay in the Wydad Ticketing app.';
  }

  @override
  String get hmHighlightsTitle => 'WAC HIGHLIGHTS';

  @override
  String get hmBook => 'Book';

  @override
  String get smPlacementNumbered => 'NUMBERED SEATING';

  @override
  String smChooseSeatsTitle(String name) {
    return 'Choose my seats: $name';
  }

  @override
  String get smTapBlockToZoom => 'Tap a block to zoom in';

  @override
  String get smTapAvailableSeats => 'Tap the available seats';

  @override
  String get smSeatsChosen => 'Seats chosen';

  @override
  String get smAvailable => 'Available';

  @override
  String get smYourSelection => 'Your selection';

  @override
  String get smAlreadyReserved => 'Already booked';

  @override
  String smSelectUpTo(String n) {
    return 'Select up to $n seats.';
  }

  @override
  String smMaxSeats(String n) {
    return 'Maximum $n seats per purchase. Remove one to change.';
  }

  @override
  String get smValidateSeats => 'Confirm my seats →';

  @override
  String get smChooseSeatsOnMap => 'Choose my seats on the map';

  @override
  String get smEditSeats => 'Change my seats';

  @override
  String get smLoadingMap => 'Loading the map…';

  @override
  String get smMapError => 'Unable to load the seat map. Please try again.';

  @override
  String get smSoldOut => 'Sold out';

  @override
  String get smUnavailable => 'Unavailable';

  @override
  String get smSalesClosed => 'Sales closed';

  @override
  String get saleClosedMessage => 'Ticket sales are closed for this event.';

  @override
  String get smYourCategory => 'Your category';

  @override
  String get smChooseHint => 'Choose from the list or directly on the map.';

  @override
  String get smSeats => 'Seats';

  @override
  String get smTotal => 'Total';

  @override
  String get smValidateSelection => 'Confirm my selection →';

  @override
  String get smNoSeats => 'No seats available on this map.';

  @override
  String smRemoveSeat(String label) {
    return 'Remove seat $label';
  }

  @override
  String get smStadiumMap => 'STADIUM MAP';

  @override
  String get smTapZone => 'Tap a zone to choose it';

  @override
  String get wpSortBy => 'Sort by';

  @override
  String get wpSortNewest => 'Newest';

  @override
  String get wpSortOldest => 'Oldest';

  @override
  String get wpSortAmountDesc => 'Amount: high to low';

  @override
  String get wpSortAmountAsc => 'Amount: low to high';

  @override
  String get wpSortCredits => 'Credits first';

  @override
  String get wpSortDebits => 'Debits first';

  @override
  String get wpSearchOps => 'Search by name, number…';

  @override
  String get wpNoOpMatch => 'No transaction matches your search.';

  @override
  String get wpSortTopups => 'Top-ups';

  @override
  String get wpSortGains => 'Earnings';

  @override
  String get wpSortResale => 'Resale';

  @override
  String get hmPressAgainToExit => 'Press back again to exit';

  @override
  String get tkScannedAtEntry => 'This ticket was scanned at the entrance';

  @override
  String get tkPhysicalOnly => 'Please enter with your physical ticket';

  @override
  String get tkPhysicalOnlyHint => 'The QR code is not accepted for this category: print your ticket or show your physical ticket at the entrance.';

  @override
  String get cmiPrintReceipt => 'Print receipt';

  @override
  String get btVisitStore => 'Visit the Store';

  @override
  String get btSeeMyTickets => 'See my tickets';

  @override
  String kyCurrentLimit(String limit) {
    return 'Your current limit: $limit';
  }

  @override
  String get kyChooseLevel => 'To raise your account limit, choose the level you want';

  @override
  String kyLevelTitle(String level, String limit) {
    return 'Level $level: $limit';
  }

  @override
  String kyUpTo(String limit) {
    return 'You\'ll be able to hold up to $limit in your account';
  }

  @override
  String get kyReq2 => 'ID card + biometric selfie (ShareID)';

  @override
  String get kyReq3 => 'ID card + proof of address';

  @override
  String get kyReq4 => 'Full file + proof of income';

  @override
  String get kyTime2 => '~2 min';

  @override
  String get kyTime3 => '~24h';

  @override
  String get kyTime4 => 'On file review';

  @override
  String get kyCurrentBadge => 'Current level';

  @override
  String get kyValidated => 'Validated';

  @override
  String get kyNeedL3 => 'Level 3 required';

  @override
  String get kyHowTo => 'How do I upgrade my account?';

  @override
  String get kyGuideTitle => 'Levels and documents guide:';

  @override
  String get kyGuide2 => 'Level 2 (4,000 DH): automated biometric check via ShareID (front/back ID scan and live selfie in under 2 minutes).';

  @override
  String get kyGuide3 => 'Level 3 (20,000 DH): biometric check plus a proof of address less than 3 months old (water, electricity or phone bill, or certificate).';

  @override
  String get kyGuide4 => 'Level 4 (100,000 DH): Bank Al-Maghrib legal maximum. Requires a Level 3 account and proof of income (payslip, tax notice or balance sheet).';

  @override
  String get kyStart => 'Start';

  @override
  String get kyConnecting => 'Connecting to ShareID…';

  @override
  String get kyInReviewTitle => 'Under review';

  @override
  String get kyInReviewText => 'An upgrade request is already being reviewed by our team. You\'ll be notified once it\'s approved.';

  @override
  String get kyMaxTitle => 'Maximum level reached';

  @override
  String get kyMaxText => 'Congratulations! Your account already has the maximum limit (Level 4: 100,000 DH).';

  @override
  String get kyL4NeedsL3 => 'Level 4 requires your account to be validated at Level 3 first.';

  @override
  String get kySuccessTitle => 'Verification successful!';

  @override
  String get kyApplying => 'Applying your account upgrade…';

  @override
  String get kyInProgress => 'Verification in progress… Keep this page open.';

  @override
  String get kySubmitted => 'Upgrade request submitted successfully.';

  @override
  String get kyErrPrepare => 'Error while preparing the verification';

  @override
  String get kyRetry => 'Try again';

  @override
  String wpTopupOverCap(String room, String level, String cap) {
    return 'Amount too high: with your current balance, you can top up at most $room (level $level limit: $cap).';
  }

  @override
  String wpTopupRoomHelper(String room, String level, String cap) {
    return 'You can top up to $room · level $level limit: $cap';
  }

  @override
  String wpTopupCapReached(String level, String cap) {
    return 'Level $level limit reached ($cap). Upgrade your account to top up more.';
  }

  @override
  String get kyTryLater => 'Service unavailable. Please try again later.';

  @override
  String tpCashplusSub(String fee) {
    return 'Cash at a CashPlus agency · $fee% fee';
  }

  @override
  String get btCashplusNote => 'The CashPlus code and instructions are sent to your account email. Pay the amount at an agency within 16 hours; tickets are issued once payment is received.';

  @override
  String btCashplusShare(String ref, String amount) {
    return 'CashPlus payment reference: $ref\nAmount to pay: $amount';
  }

  @override
  String btAgencyShare(String ref, String amount) {
    return 'Agency payment reference: $ref\nAmount to pay: $amount';
  }

  @override
  String get btRefCopied => 'Reference copied';

  @override
  String get wpChariRefCaps => 'CHARI REFERENCE';

  @override
  String get wpChariRefCopied => 'Chari reference copied';

  @override
  String get wpChariWithdrawCode => 'Chari withdrawal code';

  @override
  String get wpWithdrawCodeCopied => 'Withdrawal code copied';

  @override
  String get obReasonReceivedTransfer => 'it was received by transfer: transferred tickets cannot be resold.';

  @override
  String get swTransferNoResell => 'Tickets received by transfer cannot be resold.';

  @override
  String wpResaleNoteX(String pct) {
    return 'Sale price minus resale fees ($pct). Details are in “My listings” on the Ticketplace.';
  }

  @override
  String homeHelloX(String name) {
    return 'Hello $name';
  }

  @override
  String get homeHello => 'Hello,';

  @override
  String get wpTopupClosed => 'Top-ups are not available for the moment.';

  @override
  String wpTopupOrgLeft(String left) {
    return 'Only $left left available to top up your wallet.';
  }

  @override
  String get wlLockedTitle => 'Wydad Pay locked';

  @override
  String get wlLockedText => 'Confirm it\'s you with your fingerprint, Face ID or phone passcode to open your wallet.';

  @override
  String get wlUnlock => 'Unlock';

  @override
  String get wlPromptTitle => 'Open Wydad Pay';

  @override
  String get wlPromptSub => 'Confirm your identity';

  @override
  String get wlSettingTitle => 'Wallet lock';

  @override
  String get wlSettingText => 'Fingerprint, Face ID or phone passcode required each time you open the wallet.';

  @override
  String get wlUnavailable => 'Add a fingerprint, Face ID or screen lock on your phone to use this option.';

  @override
  String get wlEnabled => 'Wallet lock turned on';

  @override
  String get wlDisabled => 'Wallet lock turned off';

  @override
  String get wlSection => 'Wallet security';

  @override
  String get trAuthTitle => 'Transfer tickets';

  @override
  String get ntTitle => 'Notifications';

  @override
  String get ntEmpty => 'No notifications yet';

  @override
  String get ntEmptySub => 'Match, ticket and Wydad Pay updates will appear here.';

  @override
  String get ntMarkAllRead => 'Mark all as read';

  @override
  String get ntClear => 'Clear all';

  @override
  String get ntClearQ => 'Clear all notifications?';

  @override
  String get ntCancel => 'Cancel';

  @override
  String get hmMenu => 'Menu';

  @override
  String get hmAssistance => 'Support';

  @override
  String get hmChangeLanguage => 'Change language';

  @override
  String get ntOpen => 'Open';

  @override
  String get ntPermissionDenied => 'Notifications are blocked on this phone. Allow them in the app settings.';

  @override
  String get wnTitle => 'Winners 2005 chants';

  @override
  String get wnSub => 'Listen to the stands\' chants on your favourite platform.';

  @override
  String wnListenOn(String app) {
    return 'Listen on $app';
  }

  @override
  String get wnBanner => 'The Winners\' chants';

  @override
  String get wnPlaylist => 'Chants';

  @override
  String get wnNowPlaying => 'Now playing';

  @override
  String get wnLoadError => 'Couldn\'t load the content right now.';

  @override
  String get wnOpenYoutube => 'Open in YouTube';

  @override
  String get wnAlsoOn => 'Also on';

  @override
  String get wpAuthTitle => 'Confirm the operation';

  @override
  String get ytLatestVideos => 'Latest videos';

  @override
  String get homeCreateWallet => 'Create my wallet';

  @override
  String get netOffTitle => 'No internet connection';

  @override
  String get netOffMsg => 'Please turn on your internet connection (Wi-Fi or mobile data), then try again.';

  @override
  String get netOffHome => 'Back to home';

  @override
  String get netOffWaiting => 'The app will resume automatically once you\'re back online.';

  @override
  String get tpEditKeptOldPrice => 'The new price couldn’t be saved: your listing is back on sale at the previous price.';

  @override
  String get tpRepublishFailed2 => 'The price couldn’t be changed and the listing couldn’t be put back on sale. Your tickets are available again in “My tickets”.';

  @override
  String get btCashplusRefCaps => 'CASHPLUS REFERENCE';

  @override
  String get btCashplusRefCopied => 'CashPlus reference copied';

  @override
  String get wpTransferReceived => 'Transfer received';

  @override
  String wpTransferReceivedFrom(String name) {
    return 'Transfer received from $name';
  }

  @override
  String get obReasonQrShown => 'The QR code is shown: resale and transfer are no longer possible.';

  @override
  String get scanOtherTicketDevice => 'To access the remaining tickets, use the phone that was used for the first scan.';

  @override
  String get scanOtherTicketTitle => 'Order linked to another phone';
}
