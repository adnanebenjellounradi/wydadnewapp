import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';
import 'app_localizations_fr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
    Locale('fr')
  ];

  /// No description provided for @editProfileTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit Profile'**
  String get editProfileTitle;

  /// No description provided for @firstNameLabel.
  ///
  /// In en, this message translates to:
  /// **'First Name'**
  String get firstNameLabel;

  /// No description provided for @alreadyscannedinotherdevice.
  ///
  /// In en, this message translates to:
  /// **'In an other Mobile device'**
  String get alreadyscannedinotherdevice;

  /// No description provided for @firstNameRequired.
  ///
  /// In en, this message translates to:
  /// **'First name is required'**
  String get firstNameRequired;

  /// No description provided for @firstNameLettersOnly.
  ///
  /// In en, this message translates to:
  /// **'First name must contain only letters'**
  String get firstNameLettersOnly;

  /// No description provided for @firstNameMinLength.
  ///
  /// In en, this message translates to:
  /// **'First name must be at least 2 characters'**
  String get firstNameMinLength;

  /// No description provided for @lastNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Last Name'**
  String get lastNameLabel;

  /// No description provided for @lastNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Last name is required'**
  String get lastNameRequired;

  /// No description provided for @lastNameLettersOnly.
  ///
  /// In en, this message translates to:
  /// **'Last name must contain only letters'**
  String get lastNameLettersOnly;

  /// No description provided for @lastNameMinLength.
  ///
  /// In en, this message translates to:
  /// **'Last name must be at least 2 characters'**
  String get lastNameMinLength;

  /// No description provided for @emailLabel.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @phoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phoneLabel;

  /// No description provided for @phoneRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get phoneRequired;

  /// No description provided for @phoneInvalid.
  ///
  /// In en, this message translates to:
  /// **'Phone number must start with 6 or 7 and contain 9 digits'**
  String get phoneInvalid;

  /// No description provided for @phoneHint.
  ///
  /// In en, this message translates to:
  /// **'6 12 34 56 78'**
  String get phoneHint;

  /// No description provided for @cinLabel.
  ///
  /// In en, this message translates to:
  /// **'ID Card Number'**
  String get cinLabel;

  /// No description provided for @cinMinLength.
  ///
  /// In en, this message translates to:
  /// **'Minimum 5 characters'**
  String get cinMinLength;

  /// No description provided for @currentPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Current Password'**
  String get currentPasswordLabel;

  /// No description provided for @currentPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Current password is required to change password'**
  String get currentPasswordRequired;

  /// No description provided for @newPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPasswordLabel;

  /// No description provided for @passwordMinLength.
  ///
  /// In en, this message translates to:
  /// **'Password must be at least 6 characters'**
  String get passwordMinLength;

  /// No description provided for @passwordRequirements.
  ///
  /// In en, this message translates to:
  /// **'Password must contain at least one lowercase letter, one uppercase letter, and one number'**
  String get passwordRequirements;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @deleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete Account'**
  String get deleteAccount;

  /// No description provided for @errorLoadingProfile.
  ///
  /// In en, this message translates to:
  /// **'Error loading profile'**
  String get errorLoadingProfile;

  /// No description provided for @profileUpdatedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Profile updated successfully'**
  String get profileUpdatedSuccess;

  /// No description provided for @updateProfileFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to update profile'**
  String get updateProfileFailed;

  /// No description provided for @errorUpdatingProfile.
  ///
  /// In en, this message translates to:
  /// **'Error updating profile'**
  String get errorUpdatingProfile;

  /// No description provided for @emailCannotBeChanged.
  ///
  /// In en, this message translates to:
  /// **'Email cannot be changed. Contact support for any email address modification.'**
  String get emailCannotBeChanged;

  /// No description provided for @emailCannotBeChangedShort.
  ///
  /// In en, this message translates to:
  /// **'Email cannot be changed'**
  String get emailCannotBeChangedShort;

  /// No description provided for @lightMode.
  ///
  /// In en, this message translates to:
  /// **'Light Mode'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In en, this message translates to:
  /// **'Dark Mode'**
  String get darkMode;

  /// No description provided for @french.
  ///
  /// In en, this message translates to:
  /// **'Français'**
  String get french;

  /// No description provided for @arabic.
  ///
  /// In en, this message translates to:
  /// **'عربي'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @logout.
  ///
  /// In en, this message translates to:
  /// **'Logout'**
  String get logout;

  /// No description provided for @enterYour.
  ///
  /// In en, this message translates to:
  /// **'Enter your {label}'**
  String enterYour(String label);

  /// No description provided for @allCategories.
  ///
  /// In en, this message translates to:
  /// **'All Categories'**
  String get allCategories;

  /// No description provided for @allSizes.
  ///
  /// In en, this message translates to:
  /// **'All Sizes'**
  String get allSizes;

  /// No description provided for @seeMyOrders.
  ///
  /// In en, this message translates to:
  /// **'See my orders'**
  String get seeMyOrders;

  /// No description provided for @store.
  ///
  /// In en, this message translates to:
  /// **'Store'**
  String get store;

  /// No description provided for @storeTitle.
  ///
  /// In en, this message translates to:
  /// **'STORE'**
  String get storeTitle;

  /// No description provided for @outOfStock.
  ///
  /// In en, this message translates to:
  /// **'Out of stock'**
  String get outOfStock;

  /// No description provided for @addToCart.
  ///
  /// In en, this message translates to:
  /// **'Add to cart'**
  String get addToCart;

  /// No description provided for @viewCart.
  ///
  /// In en, this message translates to:
  /// **'View cart'**
  String get viewCart;

  /// No description provided for @noProductsFound.
  ///
  /// In en, this message translates to:
  /// **'No products found'**
  String get noProductsFound;

  /// No description provided for @productAddedToCart.
  ///
  /// In en, this message translates to:
  /// **'Product added to cart'**
  String get productAddedToCart;

  /// No description provided for @orderSummary.
  ///
  /// In en, this message translates to:
  /// **'Order Summary'**
  String get orderSummary;

  /// No description provided for @verifyItemsBeforeContinuing.
  ///
  /// In en, this message translates to:
  /// **'Verify selected items before continuing:'**
  String get verifyItemsBeforeContinuing;

  /// No description provided for @cartIsEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your cart is empty'**
  String get cartIsEmpty;

  /// No description provided for @size.
  ///
  /// In en, this message translates to:
  /// **'Size'**
  String get size;

  /// No description provided for @sizeLabel.
  ///
  /// In en, this message translates to:
  /// **'Size:'**
  String get sizeLabel;

  /// No description provided for @quantity.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get quantity;

  /// No description provided for @productsTotal.
  ///
  /// In en, this message translates to:
  /// **'Products total'**
  String get productsTotal;

  /// No description provided for @modify.
  ///
  /// In en, this message translates to:
  /// **'Modify'**
  String get modify;

  /// No description provided for @continueText.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueText;

  /// No description provided for @deliveryInformation.
  ///
  /// In en, this message translates to:
  /// **'Delivery information'**
  String get deliveryInformation;

  /// No description provided for @fullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Your full name'**
  String get fullNameHint;

  /// No description provided for @fullAddress.
  ///
  /// In en, this message translates to:
  /// **'Full address'**
  String get fullAddress;

  /// No description provided for @addressHint.
  ///
  /// In en, this message translates to:
  /// **'Street, City, Postal code...'**
  String get addressHint;

  /// No description provided for @deliveryType.
  ///
  /// In en, this message translates to:
  /// **'Delivery type'**
  String get deliveryType;

  /// No description provided for @casablanca.
  ///
  /// In en, this message translates to:
  /// **'Casablanca'**
  String get casablanca;

  /// No description provided for @otherCities.
  ///
  /// In en, this message translates to:
  /// **'Other cities'**
  String get otherCities;

  /// No description provided for @productsSubtotal.
  ///
  /// In en, this message translates to:
  /// **'Products subtotal'**
  String get productsSubtotal;

  /// No description provided for @deliveryFee.
  ///
  /// In en, this message translates to:
  /// **'Delivery fee'**
  String get deliveryFee;

  /// No description provided for @total.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get total;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @finalOrderSummary.
  ///
  /// In en, this message translates to:
  /// **'Final order summary'**
  String get finalOrderSummary;

  /// No description provided for @orderedItems.
  ///
  /// In en, this message translates to:
  /// **'Ordered items'**
  String get orderedItems;

  /// No description provided for @verifyOrderInfo.
  ///
  /// In en, this message translates to:
  /// **'Please verify all information before confirming your order.'**
  String get verifyOrderInfo;

  /// No description provided for @pay.
  ///
  /// In en, this message translates to:
  /// **'Pay'**
  String get pay;

  /// No description provided for @orderConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Order confirmed!'**
  String get orderConfirmed;

  /// No description provided for @orderSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Your order has been placed successfully. You will receive a call to confirm delivery.'**
  String get orderSuccessMessage;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @error.
  ///
  /// In en, this message translates to:
  /// **'Error'**
  String get error;

  /// No description provided for @ok.
  ///
  /// In en, this message translates to:
  /// **'OK'**
  String get ok;

  /// No description provided for @unavailableProducts.
  ///
  /// In en, this message translates to:
  /// **'Unavailable products'**
  String get unavailableProducts;

  /// No description provided for @loginRequired.
  ///
  /// In en, this message translates to:
  /// **'Login required'**
  String get loginRequired;

  /// No description provided for @loginToAccess.
  ///
  /// In en, this message translates to:
  /// **'Log in to access this feature.'**
  String get loginToAccess;

  /// No description provided for @login.
  ///
  /// In en, this message translates to:
  /// **'Login'**
  String get login;

  /// No description provided for @noAccountSignUp.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? Sign up'**
  String get noAccountSignUp;

  /// No description provided for @productDetails.
  ///
  /// In en, this message translates to:
  /// **'Product Details'**
  String get productDetails;

  /// No description provided for @description.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get description;

  /// No description provided for @availableSizes.
  ///
  /// In en, this message translates to:
  /// **'Available sizes'**
  String get availableSizes;

  /// No description provided for @fullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Full name *'**
  String get fullNameRequired;

  /// No description provided for @fullNameLettersOnly.
  ///
  /// In en, this message translates to:
  /// **'Full name must contain only letters'**
  String get fullNameLettersOnly;

  /// No description provided for @fullNameMinLength.
  ///
  /// In en, this message translates to:
  /// **'Full name must be at least 2 characters'**
  String get fullNameMinLength;

  /// No description provided for @addressRequired.
  ///
  /// In en, this message translates to:
  /// **'Delivery address is required'**
  String get addressRequired;

  /// No description provided for @addressMinLength.
  ///
  /// In en, this message translates to:
  /// **'Address must be more detailed (at least 10 characters)'**
  String get addressMinLength;

  /// No description provided for @errorLoadingProductDetails.
  ///
  /// In en, this message translates to:
  /// **'Error loading product details'**
  String get errorLoadingProductDetails;

  /// No description provided for @confirmDelete.
  ///
  /// In en, this message translates to:
  /// **'Confirm deletion'**
  String get confirmDelete;

  /// No description provided for @confirmRemoveProduct.
  ///
  /// In en, this message translates to:
  /// **'Do you really want to remove this product from the cart?'**
  String get confirmRemoveProduct;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @productImage.
  ///
  /// In en, this message translates to:
  /// **'Product image'**
  String get productImage;

  /// No description provided for @totalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total amount'**
  String get totalAmount;

  /// No description provided for @fees.
  ///
  /// In en, this message translates to:
  /// **'Fees'**
  String get fees;

  /// No description provided for @delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get delivery;

  /// No description provided for @selectSize.
  ///
  /// In en, this message translates to:
  /// **'Select size'**
  String get selectSize;

  /// No description provided for @selectQuantity.
  ///
  /// In en, this message translates to:
  /// **'Select quantity'**
  String get selectQuantity;

  /// No description provided for @price.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get price;

  /// No description provided for @subtotal.
  ///
  /// In en, this message translates to:
  /// **'Subtotal'**
  String get subtotal;

  /// No description provided for @orderNumber.
  ///
  /// In en, this message translates to:
  /// **'Order number'**
  String get orderNumber;

  /// No description provided for @orderDate.
  ///
  /// In en, this message translates to:
  /// **'Order date'**
  String get orderDate;

  /// No description provided for @orderStatus.
  ///
  /// In en, this message translates to:
  /// **'Order status'**
  String get orderStatus;

  /// No description provided for @paymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get paymentMethod;

  /// No description provided for @paymentStatus.
  ///
  /// In en, this message translates to:
  /// **'Payment status'**
  String get paymentStatus;

  /// No description provided for @trackOrder.
  ///
  /// In en, this message translates to:
  /// **'Track order'**
  String get trackOrder;

  /// No description provided for @contactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support if you think this is an error.'**
  String get contactSupport;

  /// No description provided for @termsAndConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms and conditions'**
  String get termsAndConditions;

  /// No description provided for @privacyPolicy.
  ///
  /// In en, this message translates to:
  /// **'Privacy policy'**
  String get privacyPolicy;

  /// No description provided for @aboutUs.
  ///
  /// In en, this message translates to:
  /// **'About us'**
  String get aboutUs;

  /// No description provided for @contactUs.
  ///
  /// In en, this message translates to:
  /// **'Contact us'**
  String get contactUs;

  /// No description provided for @faq.
  ///
  /// In en, this message translates to:
  /// **'FAQ'**
  String get faq;

  /// No description provided for @help.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get help;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get notifications;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get theme;

  /// No description provided for @version.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get version;

  /// No description provided for @rateApp.
  ///
  /// In en, this message translates to:
  /// **'Rate app'**
  String get rateApp;

  /// No description provided for @shareApp.
  ///
  /// In en, this message translates to:
  /// **'Share app'**
  String get shareApp;

  /// No description provided for @followUs.
  ///
  /// In en, this message translates to:
  /// **'Follow us'**
  String get followUs;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @filter.
  ///
  /// In en, this message translates to:
  /// **'Filter'**
  String get filter;

  /// No description provided for @sort.
  ///
  /// In en, this message translates to:
  /// **'Sort'**
  String get sort;

  /// No description provided for @apply.
  ///
  /// In en, this message translates to:
  /// **'Apply'**
  String get apply;

  /// No description provided for @reset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get reset;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get loading;

  /// No description provided for @noData.
  ///
  /// In en, this message translates to:
  /// **'No data'**
  String get noData;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get retry;

  /// No description provided for @success.
  ///
  /// In en, this message translates to:
  /// **'Success'**
  String get success;

  /// No description provided for @warning.
  ///
  /// In en, this message translates to:
  /// **'Warning'**
  String get warning;

  /// No description provided for @info.
  ///
  /// In en, this message translates to:
  /// **'Info'**
  String get info;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @submit.
  ///
  /// In en, this message translates to:
  /// **'Submit'**
  String get submit;

  /// No description provided for @update.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get update;

  /// No description provided for @create.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get create;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @remove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get remove;

  /// No description provided for @saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get saveChanges;

  /// No description provided for @discardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard changes'**
  String get discardChanges;

  /// No description provided for @confirmDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete your account? This action cannot be undone.'**
  String get confirmDeleteAccount;

  /// No description provided for @deleteAccountWarning.
  ///
  /// In en, this message translates to:
  /// **'Warning: Deleting your account will permanently lose all your data.'**
  String get deleteAccountWarning;

  /// No description provided for @accountDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Account deleted successfully'**
  String get accountDeletedSuccess;

  /// No description provided for @accountDeletionFailed.
  ///
  /// In en, this message translates to:
  /// **'Account deletion failed'**
  String get accountDeletionFailed;

  /// No description provided for @sessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Session expired, please login again'**
  String get sessionExpired;

  /// No description provided for @networkError.
  ///
  /// In en, this message translates to:
  /// **'Network error, please check your internet connection'**
  String get networkError;

  /// No description provided for @serverError.
  ///
  /// In en, this message translates to:
  /// **'Server error'**
  String get serverError;

  /// No description provided for @unauthorized.
  ///
  /// In en, this message translates to:
  /// **'Unauthorized, please login'**
  String get unauthorized;

  /// No description provided for @forbidden.
  ///
  /// In en, this message translates to:
  /// **'You don\'t have permission to access this resource'**
  String get forbidden;

  /// No description provided for @notFound.
  ///
  /// In en, this message translates to:
  /// **'Resource not found'**
  String get notFound;

  /// No description provided for @validationError.
  ///
  /// In en, this message translates to:
  /// **'Validation error'**
  String get validationError;

  /// No description provided for @uploadImage.
  ///
  /// In en, this message translates to:
  /// **'Upload image'**
  String get uploadImage;

  /// No description provided for @takePhoto.
  ///
  /// In en, this message translates to:
  /// **'Take photo'**
  String get takePhoto;

  /// No description provided for @chooseFromGallery.
  ///
  /// In en, this message translates to:
  /// **'Choose from gallery'**
  String get chooseFromGallery;

  /// No description provided for @cameraPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Camera permission required'**
  String get cameraPermissionRequired;

  /// No description provided for @galleryPermissionRequired.
  ///
  /// In en, this message translates to:
  /// **'Gallery permission required'**
  String get galleryPermissionRequired;

  /// No description provided for @home.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get home;

  /// No description provided for @events.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get events;

  /// No description provided for @profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get profile;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming Soon'**
  String get comingSoon;

  /// No description provided for @shopUnderMaintenance.
  ///
  /// In en, this message translates to:
  /// **'The shop is currently under maintenance.'**
  String get shopUnderMaintenance;

  /// No description provided for @upcoming.
  ///
  /// In en, this message translates to:
  /// **'Coming'**
  String get upcoming;

  /// No description provided for @past.
  ///
  /// In en, this message translates to:
  /// **'Past'**
  String get past;

  /// No description provided for @all.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get all;

  /// No description provided for @noEventsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No events available!'**
  String get noEventsAvailable;

  /// No description provided for @closedOn.
  ///
  /// In en, this message translates to:
  /// **'Closed on'**
  String get closedOn;

  /// No description provided for @startsOn.
  ///
  /// In en, this message translates to:
  /// **'Starts on'**
  String get startsOn;

  /// No description provided for @closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get closed;

  /// No description provided for @buy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get buy;

  /// No description provided for @vote.
  ///
  /// In en, this message translates to:
  /// **'Vote'**
  String get vote;

  /// No description provided for @myTickets.
  ///
  /// In en, this message translates to:
  /// **'My Tickets'**
  String get myTickets;

  /// No description provided for @ticket.
  ///
  /// In en, this message translates to:
  /// **'Ticket'**
  String get ticket;

  /// No description provided for @maxPerOrder.
  ///
  /// In en, this message translates to:
  /// **'Max per order:'**
  String get maxPerOrder;

  /// No description provided for @buyTickets.
  ///
  /// In en, this message translates to:
  /// **'Buy Tickets'**
  String get buyTickets;

  /// No description provided for @eventNotFound.
  ///
  /// In en, this message translates to:
  /// **'Event not found!'**
  String get eventNotFound;

  /// No description provided for @pleaseTryAgainLater.
  ///
  /// In en, this message translates to:
  /// **'Please try again later'**
  String get pleaseTryAgainLater;

  /// No description provided for @eventClosed.
  ///
  /// In en, this message translates to:
  /// **'Event Closed'**
  String get eventClosed;

  /// No description provided for @eventClosedMessage.
  ///
  /// In en, this message translates to:
  /// **'This event is no longer accepting new reservations.'**
  String get eventClosedMessage;

  /// No description provided for @availableTickets.
  ///
  /// In en, this message translates to:
  /// **'Available Tickets'**
  String get availableTickets;

  /// No description provided for @selectNumberOfTickets.
  ///
  /// In en, this message translates to:
  /// **'Select the number of tickets you want'**
  String get selectNumberOfTickets;

  /// No description provided for @proceedToPayment.
  ///
  /// In en, this message translates to:
  /// **'Proceed to payment'**
  String get proceedToPayment;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInformation;

  /// No description provided for @enterPersonalInfoToFinalizeOrder.
  ///
  /// In en, this message translates to:
  /// **'Please enter your information to finalize your order'**
  String get enterPersonalInfoToFinalizeOrder;

  /// No description provided for @fullNameInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid full name (min. 4 letters, at least 2 words, no numbers)'**
  String get fullNameInvalid;

  /// No description provided for @cinRequired.
  ///
  /// In en, this message translates to:
  /// **'National ID Card (CIN) *'**
  String get cinRequired;

  /// No description provided for @cinHint.
  ///
  /// In en, this message translates to:
  /// **'Ex: BK122456'**
  String get cinHint;

  /// No description provided for @cinInvalid.
  ///
  /// In en, this message translates to:
  /// **'Invalid CIN: must start with 1-2 letters, followed by at least 5 digits'**
  String get cinInvalid;

  /// No description provided for @orderNumberMissing.
  ///
  /// In en, this message translates to:
  /// **'Error: missing order number'**
  String get orderNumberMissing;

  /// No description provided for @orderCreationFailed.
  ///
  /// In en, this message translates to:
  /// **'Order creation failed'**
  String get orderCreationFailed;

  /// No description provided for @orderCreationError.
  ///
  /// In en, this message translates to:
  /// **'Error creating order'**
  String get orderCreationError;

  /// No description provided for @connectionError.
  ///
  /// In en, this message translates to:
  /// **'Connection error. Please try again.'**
  String get connectionError;

  /// No description provided for @categoryRestriction.
  ///
  /// In en, this message translates to:
  /// **'Category Restriction'**
  String get categoryRestriction;

  /// No description provided for @categoryRestrictionMessage.
  ///
  /// In en, this message translates to:
  /// **'You can only purchase one ticket category. Please reset the quantity of your previous ticket to 0 to add this one.'**
  String get categoryRestrictionMessage;

  /// No description provided for @event.
  ///
  /// In en, this message translates to:
  /// **'event'**
  String get event;

  /// No description provided for @forgotPassword.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get forgotPassword;

  /// No description provided for @enterEmailToReceiveCode.
  ///
  /// In en, this message translates to:
  /// **'Enter your email address to receive a reset code.'**
  String get enterEmailToReceiveCode;

  /// No description provided for @sendCode.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get sendCode;

  /// No description provided for @enterCodeAndNewPassword.
  ///
  /// In en, this message translates to:
  /// **'Enter the code received by email and your new password.'**
  String get enterCodeAndNewPassword;

  /// No description provided for @resetCode.
  ///
  /// In en, this message translates to:
  /// **'Reset Code'**
  String get resetCode;

  /// No description provided for @newPassword.
  ///
  /// In en, this message translates to:
  /// **'New Password'**
  String get newPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPassword;

  /// No description provided for @resetPassword.
  ///
  /// In en, this message translates to:
  /// **'Reset Password'**
  String get resetPassword;

  /// No description provided for @changeEmail.
  ///
  /// In en, this message translates to:
  /// **'Change email'**
  String get changeEmail;

  /// No description provided for @resetCodeInfo.
  ///
  /// In en, this message translates to:
  /// **'The reset code is valid for 1 hour. Make sure to check your inbox and spam folder.'**
  String get resetCodeInfo;

  /// No description provided for @emailRequired.
  ///
  /// In en, this message translates to:
  /// **'Email is required'**
  String get emailRequired;

  /// No description provided for @invalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email address'**
  String get invalidEmail;

  /// No description provided for @resetCodeRequired.
  ///
  /// In en, this message translates to:
  /// **'Reset code is required'**
  String get resetCodeRequired;

  /// No description provided for @resetCodeLength.
  ///
  /// In en, this message translates to:
  /// **'The code must contain 6 digits'**
  String get resetCodeLength;

  /// No description provided for @resetCodeDigitsOnly.
  ///
  /// In en, this message translates to:
  /// **'The code must contain only digits'**
  String get resetCodeDigitsOnly;

  /// No description provided for @passwordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password is required'**
  String get passwordRequired;

  /// No description provided for @confirmPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Password confirmation is required'**
  String get confirmPasswordRequired;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In en, this message translates to:
  /// **'Passwords do not match'**
  String get passwordsDoNotMatch;

  /// No description provided for @codeSentToEmail.
  ///
  /// In en, this message translates to:
  /// **'Code sent to your email'**
  String get codeSentToEmail;

  /// No description provided for @errorSendingCode.
  ///
  /// In en, this message translates to:
  /// **'Error sending code'**
  String get errorSendingCode;

  /// No description provided for @passwordResetSuccess.
  ///
  /// In en, this message translates to:
  /// **'Password reset successfully'**
  String get passwordResetSuccess;

  /// No description provided for @errorResettingPassword.
  ///
  /// In en, this message translates to:
  /// **'Error resetting password'**
  String get errorResettingPassword;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'email'**
  String get email;

  /// No description provided for @order.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get order;

  /// No description provided for @tickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get tickets;

  /// No description provided for @noOrdersFound.
  ///
  /// In en, this message translates to:
  /// **'No orders found'**
  String get noOrdersFound;

  /// No description provided for @noOrdersForThisEvent.
  ///
  /// In en, this message translates to:
  /// **'You haven\'t placed any orders for this event yet.'**
  String get noOrdersForThisEvent;

  /// No description provided for @ordersFor.
  ///
  /// In en, this message translates to:
  /// **'Orders for'**
  String get ordersFor;

  /// No description provided for @myOrders.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get myOrders;

  /// No description provided for @endedOn.
  ///
  /// In en, this message translates to:
  /// **'Ended on'**
  String get endedOn;

  /// No description provided for @ticketPlural.
  ///
  /// In en, this message translates to:
  /// **'ticket(s)'**
  String get ticketPlural;

  /// No description provided for @forYou.
  ///
  /// In en, this message translates to:
  /// **'For you'**
  String get forYou;

  /// No description provided for @transfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transfer;

  /// No description provided for @transferPending.
  ///
  /// In en, this message translates to:
  /// **'Transfer pending'**
  String get transferPending;

  /// No description provided for @transferAccepted.
  ///
  /// In en, this message translates to:
  /// **'Transfer accepted'**
  String get transferAccepted;

  /// No description provided for @transferRejected.
  ///
  /// In en, this message translates to:
  /// **'Transfer rejected'**
  String get transferRejected;

  /// No description provided for @transferred.
  ///
  /// In en, this message translates to:
  /// **'Transferred'**
  String get transferred;

  /// No description provided for @registerTitle.
  ///
  /// In en, this message translates to:
  /// **'Register'**
  String get registerTitle;

  /// No description provided for @emailAddress.
  ///
  /// In en, this message translates to:
  /// **'Email address'**
  String get emailAddress;

  /// No description provided for @firstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get lastName;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @registerButton.
  ///
  /// In en, this message translates to:
  /// **'REGISTER'**
  String get registerButton;

  /// No description provided for @registrationError.
  ///
  /// In en, this message translates to:
  /// **'Registration Error'**
  String get registrationError;

  /// No description provided for @registrationSuccess.
  ///
  /// In en, this message translates to:
  /// **'Registration successful!'**
  String get registrationSuccess;

  /// No description provided for @verifyEmailMessage.
  ///
  /// In en, this message translates to:
  /// **'Please check your email to activate your account before logging in.'**
  String get verifyEmailMessage;

  /// No description provided for @registrationErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during registration.'**
  String get registrationErrorGeneric;

  /// No description provided for @internetConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Internet connection problem. Please check your connection.'**
  String get internetConnectionError;

  /// No description provided for @loginToAccount.
  ///
  /// In en, this message translates to:
  /// **'Login to your account'**
  String get loginToAccount;

  /// No description provided for @loginButton.
  ///
  /// In en, this message translates to:
  /// **'LOGIN'**
  String get loginButton;

  /// No description provided for @guestAccess.
  ///
  /// In en, this message translates to:
  /// **'ACCESS AS GUEST'**
  String get guestAccess;

  /// No description provided for @noAccount.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get noAccount;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @loginError.
  ///
  /// In en, this message translates to:
  /// **'Login Error'**
  String get loginError;

  /// No description provided for @loginSuccess.
  ///
  /// In en, this message translates to:
  /// **'Login successful!'**
  String get loginSuccess;

  /// No description provided for @invalidServerResponse.
  ///
  /// In en, this message translates to:
  /// **'Invalid server response'**
  String get invalidServerResponse;

  /// No description provided for @incorrectCredentials.
  ///
  /// In en, this message translates to:
  /// **'Incorrect credentials'**
  String get incorrectCredentials;

  /// No description provided for @details.
  ///
  /// In en, this message translates to:
  /// **'DETAILS'**
  String get details;

  /// No description provided for @cannotOpenWebsite.
  ///
  /// In en, this message translates to:
  /// **'Unable to open website'**
  String get cannotOpenWebsite;

  /// No description provided for @productNotFound.
  ///
  /// In en, this message translates to:
  /// **'Product not found'**
  String get productNotFound;

  /// No description provided for @failedToLoadProductDetails.
  ///
  /// In en, this message translates to:
  /// **'Failed to load product details'**
  String get failedToLoadProductDetails;

  /// No description provided for @noDescriptionAvailable.
  ///
  /// In en, this message translates to:
  /// **'No description available'**
  String get noDescriptionAvailable;

  /// No description provided for @categories.
  ///
  /// In en, this message translates to:
  /// **'Categories'**
  String get categories;

  /// No description provided for @manOfTheMatch.
  ///
  /// In en, this message translates to:
  /// **'MAN OF THE MATCH'**
  String get manOfTheMatch;

  /// No description provided for @voteManOfTheMatch.
  ///
  /// In en, this message translates to:
  /// **'VOTE MAN OF THE MATCH'**
  String get voteManOfTheMatch;

  /// No description provided for @errorLoadingData.
  ///
  /// In en, this message translates to:
  /// **'Error loading data'**
  String get errorLoadingData;

  /// No description provided for @failedToLoadEventDetails.
  ///
  /// In en, this message translates to:
  /// **'Failed to load event details'**
  String get failedToLoadEventDetails;

  /// No description provided for @failedToLoadPlayers.
  ///
  /// In en, this message translates to:
  /// **'Failed to load players'**
  String get failedToLoadPlayers;

  /// No description provided for @loginRequiredToVote.
  ///
  /// In en, this message translates to:
  /// **'You need to be logged in to vote'**
  String get loginRequiredToVote;

  /// No description provided for @failedToSubmitVote.
  ///
  /// In en, this message translates to:
  /// **'Failed to submit vote'**
  String get failedToSubmitVote;

  /// No description provided for @errorSubmittingVote.
  ///
  /// In en, this message translates to:
  /// **'Error submitting vote'**
  String get errorSubmittingVote;

  /// No description provided for @alreadyVotedForEvent.
  ///
  /// In en, this message translates to:
  /// **'You have already submitted a vote for this event'**
  String get alreadyVotedForEvent;

  /// No description provided for @alreadySelectedPlayer.
  ///
  /// In en, this message translates to:
  /// **'You have already selected a player'**
  String get alreadySelectedPlayer;

  /// No description provided for @confirmVote.
  ///
  /// In en, this message translates to:
  /// **'Confirm your vote'**
  String get confirmVote;

  /// No description provided for @voteFor.
  ///
  /// In en, this message translates to:
  /// **'Do you want to vote for'**
  String get voteFor;

  /// No description provided for @voteConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'By confirming, your vote will be immediately submitted and cannot be modified.'**
  String get voteConfirmationMessage;

  /// No description provided for @confirmAndSubmit.
  ///
  /// In en, this message translates to:
  /// **'Confirm and Submit'**
  String get confirmAndSubmit;

  /// No description provided for @addCommentOptional.
  ///
  /// In en, this message translates to:
  /// **'Add a comment (optional)'**
  String get addCommentOptional;

  /// No description provided for @yourComment.
  ///
  /// In en, this message translates to:
  /// **'Your comment...'**
  String get yourComment;

  /// No description provided for @skip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// No description provided for @votedForPlayer.
  ///
  /// In en, this message translates to:
  /// **'Voted'**
  String get votedForPlayer;

  /// No description provided for @voted.
  ///
  /// In en, this message translates to:
  /// **'Voted'**
  String get voted;

  /// No description provided for @thankYouForVote.
  ///
  /// In en, this message translates to:
  /// **'Thank you for voting!'**
  String get thankYouForVote;

  /// No description provided for @youVotedFor.
  ///
  /// In en, this message translates to:
  /// **'You voted for'**
  String get youVotedFor;

  /// No description provided for @unknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get unknown;

  /// No description provided for @unknownPlayer.
  ///
  /// In en, this message translates to:
  /// **'Unknown player'**
  String get unknownPlayer;

  /// No description provided for @nationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get nationality;

  /// No description provided for @age.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get age;

  /// No description provided for @notAvailable.
  ///
  /// In en, this message translates to:
  /// **'N/A'**
  String get notAvailable;

  /// No description provided for @yearsOld.
  ///
  /// In en, this message translates to:
  /// **'years old'**
  String get yearsOld;

  /// No description provided for @votes.
  ///
  /// In en, this message translates to:
  /// **'votes'**
  String get votes;

  /// No description provided for @loginToVote.
  ///
  /// In en, this message translates to:
  /// **'Log in to vote'**
  String get loginToVote;

  /// No description provided for @eventFinishedVotesClosed.
  ///
  /// In en, this message translates to:
  /// **'Event finished - Voting is closed'**
  String get eventFinishedVotesClosed;

  /// No description provided for @alreadyVotedForEventMessage.
  ///
  /// In en, this message translates to:
  /// **'You have already submitted a vote for this event. Thank you for your participation!'**
  String get alreadyVotedForEventMessage;

  /// No description provided for @onlyOneVoteAllowed.
  ///
  /// In en, this message translates to:
  /// **'You can only vote for one player.'**
  String get onlyOneVoteAllowed;

  /// No description provided for @substitutes.
  ///
  /// In en, this message translates to:
  /// **'Substitutes'**
  String get substitutes;

  /// No description provided for @players.
  ///
  /// In en, this message translates to:
  /// **'Players'**
  String get players;

  /// No description provided for @number.
  ///
  /// In en, this message translates to:
  /// **'No.'**
  String get number;

  /// No description provided for @youVoted.
  ///
  /// In en, this message translates to:
  /// **'You voted'**
  String get youVoted;

  /// No description provided for @seeSubstitutes.
  ///
  /// In en, this message translates to:
  /// **'SEE SUBSTITUTES'**
  String get seeSubstitutes;

  /// No description provided for @alreadyVotedMessage.
  ///
  /// In en, this message translates to:
  /// **'You have already submitted a vote for this event. Thank you for your participation!'**
  String get alreadyVotedMessage;

  /// No description provided for @loginToVoteMessage.
  ///
  /// In en, this message translates to:
  /// **'Log in to vote for your favorite player'**
  String get loginToVoteMessage;

  /// No description provided for @manOfTheMatchUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Man of the match unavailable'**
  String get manOfTheMatchUnavailable;

  /// No description provided for @manOfTheMatchUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Data is not available for this event'**
  String get manOfTheMatchUnavailableMessage;

  /// No description provided for @infoTapPlayer.
  ///
  /// In en, this message translates to:
  /// **'Tap on a player to see their details'**
  String get infoTapPlayer;

  /// No description provided for @infoVoteFavorite.
  ///
  /// In en, this message translates to:
  /// **'Vote for your favorite player (1 vote only)'**
  String get infoVoteFavorite;

  /// No description provided for @infoAddComment.
  ///
  /// In en, this message translates to:
  /// **'Add a comment (optional)'**
  String get infoAddComment;

  /// No description provided for @infoTopThree.
  ///
  /// In en, this message translates to:
  /// **'The top 3 players are on the podium'**
  String get infoTopThree;

  /// No description provided for @infoSingleVote.
  ///
  /// In en, this message translates to:
  /// **'Single and definitive vote'**
  String get infoSingleVote;

  /// No description provided for @infoVotingOpen.
  ///
  /// In en, this message translates to:
  /// **'Voting is open until the end of the match'**
  String get infoVotingOpen;

  /// No description provided for @gotIt.
  ///
  /// In en, this message translates to:
  /// **'Got it'**
  String get gotIt;

  /// No description provided for @ticketPendingAcceptance.
  ///
  /// In en, this message translates to:
  /// **'Ticket pending acceptance'**
  String get ticketPendingAcceptance;

  /// No description provided for @noTicketsAvailable.
  ///
  /// In en, this message translates to:
  /// **'No tickets available'**
  String get noTicketsAvailable;

  /// No description provided for @transferInProgress.
  ///
  /// In en, this message translates to:
  /// **'Transfer in progress...'**
  String get transferInProgress;

  /// No description provided for @transferredSuccessfullyTo.
  ///
  /// In en, this message translates to:
  /// **'transferred successfully to'**
  String get transferredSuccessfullyTo;

  /// No description provided for @transferError.
  ///
  /// In en, this message translates to:
  /// **'Transfer error'**
  String get transferError;

  /// No description provided for @enterRecipientEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter the email address of the person you want to transfer your tickets to'**
  String get enterRecipientEmail;

  /// No description provided for @emailExample.
  ///
  /// In en, this message translates to:
  /// **'example@mail.com'**
  String get emailExample;

  /// No description provided for @enterValidEmail.
  ///
  /// In en, this message translates to:
  /// **'Please enter a valid email.'**
  String get enterValidEmail;

  /// No description provided for @userNotFound.
  ///
  /// In en, this message translates to:
  /// **'User not found'**
  String get userNotFound;

  /// No description provided for @userNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'We couldn\'t find the user'**
  String get userNotFoundMessage;

  /// No description provided for @inviteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Would you like to invite them?'**
  String get inviteQuestion;

  /// No description provided for @invite.
  ///
  /// In en, this message translates to:
  /// **'Invite'**
  String get invite;

  /// No description provided for @invitationSentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Invitation sent successfully'**
  String get invitationSentSuccess;

  /// No description provided for @invitationError.
  ///
  /// In en, this message translates to:
  /// **'Invitation error'**
  String get invitationError;

  /// No description provided for @confirmationSend.
  ///
  /// In en, this message translates to:
  /// **'Confirmation of sending'**
  String get confirmationSend;

  /// No description provided for @aboutToSend.
  ///
  /// In en, this message translates to:
  /// **'You are about to send'**
  String get aboutToSend;

  /// No description provided for @irreversibleAction.
  ///
  /// In en, this message translates to:
  /// **'This action is irreversible.'**
  String get irreversibleAction;

  /// No description provided for @continueQuestion.
  ///
  /// In en, this message translates to:
  /// **'Do you want to continue?'**
  String get continueQuestion;

  /// No description provided for @selected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get selected;

  /// No description provided for @select.
  ///
  /// In en, this message translates to:
  /// **'Select'**
  String get select;

  /// No description provided for @transferTickets.
  ///
  /// In en, this message translates to:
  /// **'TRANSFER TICKETS'**
  String get transferTickets;

  /// No description provided for @eventEnded.
  ///
  /// In en, this message translates to:
  /// **'Event Ended'**
  String get eventEnded;

  /// No description provided for @qrCodeNotAuthorized.
  ///
  /// In en, this message translates to:
  /// **'QR code access is not authorized for this ticket category'**
  String get qrCodeNotAuthorized;

  /// No description provided for @ticketAlreadyUsed.
  ///
  /// In en, this message translates to:
  /// **'This ticket has already been used'**
  String get ticketAlreadyUsed;

  /// No description provided for @ticketAlreadyTransferred.
  ///
  /// In en, this message translates to:
  /// **'This ticket has already been transferred'**
  String get ticketAlreadyTransferred;

  /// No description provided for @usePhysicalTicket.
  ///
  /// In en, this message translates to:
  /// **'Please use your physical ticket'**
  String get usePhysicalTicket;

  /// No description provided for @qrCodeWillAppearBeforeMatch.
  ///
  /// In en, this message translates to:
  /// **'Your ticket QR code will appear before the match'**
  String get qrCodeWillAppearBeforeMatch;

  /// No description provided for @qrCodeNotAvailableForCategory.
  ///
  /// In en, this message translates to:
  /// **'QR code is not available for this ticket category'**
  String get qrCodeNotAvailableForCategory;

  /// No description provided for @receivedTransferPending.
  ///
  /// In en, this message translates to:
  /// **'You have received a ticket transfer. Please accept or decline.'**
  String get receivedTransferPending;

  /// No description provided for @ticketNotTransferable.
  ///
  /// In en, this message translates to:
  /// **'Non-transferable ticket'**
  String get ticketNotTransferable;

  /// No description provided for @ticketStatus.
  ///
  /// In en, this message translates to:
  /// **'Ticket status'**
  String get ticketStatus;

  /// No description provided for @statusNotPrinted.
  ///
  /// In en, this message translates to:
  /// **'Not printed'**
  String get statusNotPrinted;

  /// No description provided for @statusPrinted.
  ///
  /// In en, this message translates to:
  /// **'Printed'**
  String get statusPrinted;

  /// No description provided for @statusTransferred.
  ///
  /// In en, this message translates to:
  /// **'Transferred'**
  String get statusTransferred;

  /// No description provided for @statusUsed.
  ///
  /// In en, this message translates to:
  /// **'Already used'**
  String get statusUsed;

  /// No description provided for @statusUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get statusUnknown;

  /// No description provided for @eventStartsIn.
  ///
  /// In en, this message translates to:
  /// **'Event starts in:'**
  String get eventStartsIn;

  /// No description provided for @eventOngoing.
  ///
  /// In en, this message translates to:
  /// **'Event ongoing'**
  String get eventOngoing;

  /// No description provided for @invalidDate.
  ///
  /// In en, this message translates to:
  /// **'Invalid date'**
  String get invalidDate;

  /// No description provided for @days.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get days;

  /// No description provided for @hours.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get hours;

  /// No description provided for @min.
  ///
  /// In en, this message translates to:
  /// **'min'**
  String get min;

  /// No description provided for @sec.
  ///
  /// In en, this message translates to:
  /// **'s'**
  String get sec;

  /// No description provided for @at.
  ///
  /// In en, this message translates to:
  /// **'at'**
  String get at;

  /// No description provided for @gate.
  ///
  /// In en, this message translates to:
  /// **'GATE'**
  String get gate;

  /// No description provided for @access.
  ///
  /// In en, this message translates to:
  /// **'ACCESS'**
  String get access;

  /// No description provided for @block.
  ///
  /// In en, this message translates to:
  /// **'BLOCK'**
  String get block;

  /// No description provided for @seat.
  ///
  /// In en, this message translates to:
  /// **'SEAT'**
  String get seat;

  /// No description provided for @category.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get category;

  /// No description provided for @used.
  ///
  /// In en, this message translates to:
  /// **'USED'**
  String get used;

  /// No description provided for @acceptTransfer.
  ///
  /// In en, this message translates to:
  /// **'Accept transfer'**
  String get acceptTransfer;

  /// No description provided for @rejectTransfer.
  ///
  /// In en, this message translates to:
  /// **'Reject transfer'**
  String get rejectTransfer;

  /// No description provided for @transferAcceptedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Transfer accepted successfully'**
  String get transferAcceptedSuccess;

  /// No description provided for @acceptTransferError.
  ///
  /// In en, this message translates to:
  /// **'Error during acceptance'**
  String get acceptTransferError;

  /// No description provided for @rejectTransferError.
  ///
  /// In en, this message translates to:
  /// **'Error during rejection'**
  String get rejectTransferError;

  /// No description provided for @noTicketFound.
  ///
  /// In en, this message translates to:
  /// **'No ticket found'**
  String get noTicketFound;

  /// No description provided for @loadingError.
  ///
  /// In en, this message translates to:
  /// **'Loading error'**
  String get loadingError;

  /// No description provided for @transferredTicketWillAppearAfterAcceptance.
  ///
  /// In en, this message translates to:
  /// **'The transferred ticket will only appear after the recipient has accepted it'**
  String get transferredTicketWillAppearAfterAcceptance;

  /// No description provided for @acceptingTransfer.
  ///
  /// In en, this message translates to:
  /// **'Accepting transfer...'**
  String get acceptingTransfer;

  /// No description provided for @rejectingTransfer.
  ///
  /// In en, this message translates to:
  /// **'Rejecting transfer...'**
  String get rejectingTransfer;

  /// No description provided for @accept.
  ///
  /// In en, this message translates to:
  /// **'ACCEPT'**
  String get accept;

  /// No description provided for @reject.
  ///
  /// In en, this message translates to:
  /// **'REJECT'**
  String get reject;

  /// No description provided for @transferInformation.
  ///
  /// In en, this message translates to:
  /// **'Transfer information'**
  String get transferInformation;

  /// No description provided for @from.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get from;

  /// No description provided for @numberOfTickets.
  ///
  /// In en, this message translates to:
  /// **'Number of tickets'**
  String get numberOfTickets;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// No description provided for @transferRejectedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Transfer rejected successfully'**
  String get transferRejectedSuccess;

  /// No description provided for @pendingTransferReceived.
  ///
  /// In en, this message translates to:
  /// **'You have received a pending transfer.'**
  String get pendingTransferReceived;

  /// No description provided for @myTransfers.
  ///
  /// In en, this message translates to:
  /// **'My transfers'**
  String get myTransfers;

  /// No description provided for @loadingTransfers.
  ///
  /// In en, this message translates to:
  /// **'Loading your transfers...'**
  String get loadingTransfers;

  /// No description provided for @userNotConnected.
  ///
  /// In en, this message translates to:
  /// **'User not connected. Please reconnect.'**
  String get userNotConnected;

  /// No description provided for @unknownDate.
  ///
  /// In en, this message translates to:
  /// **'Unknown date'**
  String get unknownDate;

  /// No description provided for @statusPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get statusPending;

  /// No description provided for @statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get statusAccepted;

  /// No description provided for @statusRejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get statusRejected;

  /// No description provided for @noTransfersSent.
  ///
  /// In en, this message translates to:
  /// **'No transfers sent'**
  String get noTransfersSent;

  /// No description provided for @noTransfersSentMessage.
  ///
  /// In en, this message translates to:
  /// **'Tickets you have transferred will appear here'**
  String get noTransfersSentMessage;

  /// No description provided for @totalTransfers.
  ///
  /// In en, this message translates to:
  /// **'Total transfers'**
  String get totalTransfers;

  /// No description provided for @accepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get accepted;

  /// No description provided for @pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get pending;

  /// No description provided for @rejected.
  ///
  /// In en, this message translates to:
  /// **'Rejected'**
  String get rejected;

  /// No description provided for @recipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get recipient;

  /// No description provided for @winTickets.
  ///
  /// In en, this message translates to:
  /// **'Win Tickets'**
  String get winTickets;

  /// No description provided for @noQuizAvailableToday.
  ///
  /// In en, this message translates to:
  /// **'No quiz available today'**
  String get noQuizAvailableToday;

  /// No description provided for @unableToLoadQuizzes.
  ///
  /// In en, this message translates to:
  /// **'Unable to load quizzes'**
  String get unableToLoadQuizzes;

  /// No description provided for @alreadyParticipated.
  ///
  /// In en, this message translates to:
  /// **'You have already participated'**
  String get alreadyParticipated;

  /// No description provided for @alreadyParticipatedMessage.
  ///
  /// In en, this message translates to:
  /// **'You have already participated in this quiz.'**
  String get alreadyParticipatedMessage;

  /// No description provided for @missingInformation.
  ///
  /// In en, this message translates to:
  /// **'Missing information'**
  String get missingInformation;

  /// No description provided for @loginToSaveScore.
  ///
  /// In en, this message translates to:
  /// **'Log in to save your score'**
  String get loginToSaveScore;

  /// No description provided for @yourScoreOf.
  ///
  /// In en, this message translates to:
  /// **'Your score is'**
  String get yourScoreOf;

  /// No description provided for @hasBeenSaved.
  ///
  /// In en, this message translates to:
  /// **'has been saved'**
  String get hasBeenSaved;

  /// No description provided for @scoreNotSaved.
  ///
  /// In en, this message translates to:
  /// **'Your score could not be saved because you already played the quiz today.'**
  String get scoreNotSaved;

  /// No description provided for @easy.
  ///
  /// In en, this message translates to:
  /// **'Easy'**
  String get easy;

  /// No description provided for @medium.
  ///
  /// In en, this message translates to:
  /// **'Medium'**
  String get medium;

  /// No description provided for @hard.
  ///
  /// In en, this message translates to:
  /// **'Hard'**
  String get hard;

  /// No description provided for @expert.
  ///
  /// In en, this message translates to:
  /// **'Expert'**
  String get expert;

  /// No description provided for @veryGood.
  ///
  /// In en, this message translates to:
  /// **'Very good'**
  String get veryGood;

  /// No description provided for @notBad.
  ///
  /// In en, this message translates to:
  /// **'Not bad'**
  String get notBad;

  /// No description provided for @studyMore.
  ///
  /// In en, this message translates to:
  /// **'Study more'**
  String get studyMore;

  /// No description provided for @keepGoing.
  ///
  /// In en, this message translates to:
  /// **'Keep it up'**
  String get keepGoing;

  /// No description provided for @winnersList.
  ///
  /// In en, this message translates to:
  /// **'Winners list'**
  String get winnersList;

  /// No description provided for @youParticipatedInQuiz.
  ///
  /// In en, this message translates to:
  /// **'You participated in the quiz'**
  String get youParticipatedInQuiz;

  /// No description provided for @ticketsWillBeTransferred.
  ///
  /// In en, this message translates to:
  /// **'We will automatically transfer tickets to rewarded participants'**
  String get ticketsWillBeTransferred;

  /// No description provided for @questions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get questions;

  /// No description provided for @levels.
  ///
  /// In en, this message translates to:
  /// **'Levels'**
  String get levels;

  /// No description provided for @minutes.
  ///
  /// In en, this message translates to:
  /// **'Minutes'**
  String get minutes;

  /// No description provided for @secondsPerQuestion.
  ///
  /// In en, this message translates to:
  /// **'20 sec per question'**
  String get secondsPerQuestion;

  /// No description provided for @questionsToTestYourKnowledge.
  ///
  /// In en, this message translates to:
  /// **'questions to test your knowledge'**
  String get questionsToTestYourKnowledge;

  /// No description provided for @sponsor.
  ///
  /// In en, this message translates to:
  /// **'Sponsor'**
  String get sponsor;

  /// No description provided for @thisQuizIsSponsoredBy.
  ///
  /// In en, this message translates to:
  /// **'This quiz is sponsored by'**
  String get thisQuizIsSponsoredBy;

  /// No description provided for @youHaveAlreadyParticipated.
  ///
  /// In en, this message translates to:
  /// **'You have already participated in this quiz'**
  String get youHaveAlreadyParticipated;

  /// No description provided for @startQuiz.
  ///
  /// In en, this message translates to:
  /// **'Start quiz'**
  String get startQuiz;

  /// No description provided for @first.
  ///
  /// In en, this message translates to:
  /// **'1st'**
  String get first;

  /// No description provided for @second.
  ///
  /// In en, this message translates to:
  /// **'2nd'**
  String get second;

  /// No description provided for @third.
  ///
  /// In en, this message translates to:
  /// **'3rd'**
  String get third;

  /// No description provided for @fourth.
  ///
  /// In en, this message translates to:
  /// **'4th'**
  String get fourth;

  /// No description provided for @fifth.
  ///
  /// In en, this message translates to:
  /// **'5th'**
  String get fifth;

  /// No description provided for @th.
  ///
  /// In en, this message translates to:
  /// **'th'**
  String get th;

  /// No description provided for @place.
  ///
  /// In en, this message translates to:
  /// **'place'**
  String get place;

  /// No description provided for @correctAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get correctAnswer;

  /// No description provided for @wrongAnswer.
  ///
  /// In en, this message translates to:
  /// **'Wrong answer'**
  String get wrongAnswer;

  /// No description provided for @results.
  ///
  /// In en, this message translates to:
  /// **'RESULTS'**
  String get results;

  /// No description provided for @errorLoadingOrders.
  ///
  /// In en, this message translates to:
  /// **'Error loading orders'**
  String get errorLoadingOrders;

  /// No description provided for @failedToLoadOrderDetails.
  ///
  /// In en, this message translates to:
  /// **'Failed to load order details'**
  String get failedToLoadOrderDetails;

  /// No description provided for @orderDeletedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Order deleted successfully'**
  String get orderDeletedSuccess;

  /// No description provided for @failedToDeleteOrder.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete order'**
  String get failedToDeleteOrder;

  /// No description provided for @errorDeletingOrder.
  ///
  /// In en, this message translates to:
  /// **'Error deleting order'**
  String get errorDeletingOrder;

  /// No description provided for @statusNotProcessed.
  ///
  /// In en, this message translates to:
  /// **'Not processed'**
  String get statusNotProcessed;

  /// No description provided for @statusProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get statusProcessing;

  /// No description provided for @statusProcessed.
  ///
  /// In en, this message translates to:
  /// **'Processed'**
  String get statusProcessed;

  /// No description provided for @statusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get statusDelivered;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @statusNotPaid.
  ///
  /// In en, this message translates to:
  /// **'Not paid'**
  String get statusNotPaid;

  /// No description provided for @statusPaid.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get statusPaid;

  /// No description provided for @errorLoadingOrderDetails.
  ///
  /// In en, this message translates to:
  /// **'Error loading order details'**
  String get errorLoadingOrderDetails;

  /// No description provided for @ordersWillAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Your orders will appear here'**
  String get ordersWillAppearHere;

  /// No description provided for @goToStore.
  ///
  /// In en, this message translates to:
  /// **'Go to store'**
  String get goToStore;

  /// No description provided for @inProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get inProgress;

  /// No description provided for @delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get delivered;

  /// No description provided for @items.
  ///
  /// In en, this message translates to:
  /// **'items'**
  String get items;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get viewDetails;

  /// No description provided for @orderDetails.
  ///
  /// In en, this message translates to:
  /// **'Order details'**
  String get orderDetails;

  /// No description provided for @createdOn.
  ///
  /// In en, this message translates to:
  /// **'Created on'**
  String get createdOn;

  /// No description provided for @paidOn.
  ///
  /// In en, this message translates to:
  /// **'Paid on'**
  String get paidOn;

  /// No description provided for @noItemsFound.
  ///
  /// In en, this message translates to:
  /// **'No items found'**
  String get noItemsFound;

  /// No description provided for @unknownProduct.
  ///
  /// In en, this message translates to:
  /// **'Unknown product'**
  String get unknownProduct;

  /// No description provided for @unit.
  ///
  /// In en, this message translates to:
  /// **'unit'**
  String get unit;

  /// No description provided for @payNow.
  ///
  /// In en, this message translates to:
  /// **'Pay now'**
  String get payNow;

  /// No description provided for @whatWouldYouLikeToDo.
  ///
  /// In en, this message translates to:
  /// **'What would you like to do?'**
  String get whatWouldYouLikeToDo;

  /// No description provided for @chooseAnOptionBelow.
  ///
  /// In en, this message translates to:
  /// **'Choose an option below'**
  String get chooseAnOptionBelow;

  /// No description provided for @featureComingSoon.
  ///
  /// In en, this message translates to:
  /// **'This feature will be available soon.'**
  String get featureComingSoon;

  /// No description provided for @news.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get news;

  /// No description provided for @quiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get quiz;

  /// No description provided for @loginToAccessQuiz.
  ///
  /// In en, this message translates to:
  /// **'You need to be logged in to access the quiz.'**
  String get loginToAccessQuiz;

  /// No description provided for @logoutConfirmation.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to log out?'**
  String get logoutConfirmation;

  /// No description provided for @paymentSuccess.
  ///
  /// In en, this message translates to:
  /// **'Payment Successful'**
  String get paymentSuccess;

  /// No description provided for @paymentSuccessful.
  ///
  /// In en, this message translates to:
  /// **'Payment Successful!'**
  String get paymentSuccessful;

  /// No description provided for @amount.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amount;

  /// No description provided for @paymentType.
  ///
  /// In en, this message translates to:
  /// **'Payment type'**
  String get paymentType;

  /// No description provided for @viewMyOrders.
  ///
  /// In en, this message translates to:
  /// **'View my orders'**
  String get viewMyOrders;

  /// No description provided for @continueShoppingMessage.
  ///
  /// In en, this message translates to:
  /// **'Continue your experience and visit the official WAC store'**
  String get continueShoppingMessage;

  /// No description provided for @cmiPayment.
  ///
  /// In en, this message translates to:
  /// **'Secure Payment'**
  String get cmiPayment;

  /// No description provided for @connectingToPaymentGateway.
  ///
  /// In en, this message translates to:
  /// **'Connecting to payment gateway...'**
  String get connectingToPaymentGateway;

  /// No description provided for @paymentAcceptedMessage.
  ///
  /// In en, this message translates to:
  /// **'Your payment has been successfully accepted.'**
  String get paymentAcceptedMessage;

  /// No description provided for @visitStore.
  ///
  /// In en, this message translates to:
  /// **'Visit the Store'**
  String get visitStore;

  /// No description provided for @browserInitError.
  ///
  /// In en, this message translates to:
  /// **'Browser initialization error'**
  String get browserInitError;

  /// No description provided for @browserNotInitialized.
  ///
  /// In en, this message translates to:
  /// **'Browser not initialized'**
  String get browserNotInitialized;

  /// No description provided for @unexpectedCmiResponse.
  ///
  /// In en, this message translates to:
  /// **'Unexpected CMI response'**
  String get unexpectedCmiResponse;

  /// No description provided for @paymentLoadError.
  ///
  /// In en, this message translates to:
  /// **'Error loading payment'**
  String get paymentLoadError;

  /// No description provided for @initializingBrowser.
  ///
  /// In en, this message translates to:
  /// **'Initializing browser...'**
  String get initializingBrowser;

  /// No description provided for @paymentConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Payment Confirmed!'**
  String get paymentConfirmed;

  /// No description provided for @paymentProcessedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your payment has been processed successfully'**
  String get paymentProcessedSuccess;

  /// No description provided for @orderNumberTitle.
  ///
  /// In en, this message translates to:
  /// **'Order number'**
  String get orderNumberTitle;

  /// No description provided for @orderIdTitle.
  ///
  /// In en, this message translates to:
  /// **'Order ID'**
  String get orderIdTitle;

  /// No description provided for @amountTitle.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountTitle;

  /// No description provided for @paymentDate.
  ///
  /// In en, this message translates to:
  /// **'Payment date'**
  String get paymentDate;

  /// No description provided for @orderProcessedSuccess.
  ///
  /// In en, this message translates to:
  /// **'Your store order has been processed successfully.'**
  String get orderProcessedSuccess;

  /// No description provided for @backToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get backToHome;

  /// No description provided for @byPmg.
  ///
  /// In en, this message translates to:
  /// **'By PMG'**
  String get byPmg;

  /// No description provided for @ticketAlreadyScanned.
  ///
  /// In en, this message translates to:
  /// **'Ticket already scanned'**
  String get ticketAlreadyScanned;

  /// No description provided for @scannedFromOtherDevice.
  ///
  /// In en, this message translates to:
  /// **'This ticket was scanned from another device. Connect from Your proper Device'**
  String get scannedFromOtherDevice;

  /// No description provided for @scanDate.
  ///
  /// In en, this message translates to:
  /// **'Scan date'**
  String get scanDate;

  /// No description provided for @scanDoor.
  ///
  /// In en, this message translates to:
  /// **'Scan door'**
  String get scanDoor;

  /// No description provided for @scanDevice.
  ///
  /// In en, this message translates to:
  /// **'Device'**
  String get scanDevice;

  /// No description provided for @otherDevice.
  ///
  /// In en, this message translates to:
  /// **'Other device'**
  String get otherDevice;

  /// No description provided for @unknownDoor.
  ///
  /// In en, this message translates to:
  /// **'Unknown door'**
  String get unknownDoor;

  /// No description provided for @shareMyProfile.
  ///
  /// In en, this message translates to:
  /// **'Share my profile'**
  String get shareMyProfile;

  /// No description provided for @myProfile.
  ///
  /// In en, this message translates to:
  /// **'My profile'**
  String get myProfile;

  /// No description provided for @scanToGetContact.
  ///
  /// In en, this message translates to:
  /// **'Scan this code to get my contact information'**
  String get scanToGetContact;

  /// No description provided for @shareProfile.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get shareProfile;

  /// No description provided for @shareProfileMessage.
  ///
  /// In en, this message translates to:
  /// **'Hello, to transfer tickets to me, here is my profile on the Wydad Ticketing app : {email}'**
  String shareProfileMessage(String email);

  /// No description provided for @whatsappNotInstalled.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp is not installed on your device'**
  String get whatsappNotInstalled;

  /// No description provided for @user.
  ///
  /// In en, this message translates to:
  /// **'User'**
  String get user;

  /// No description provided for @phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get phone;

  /// No description provided for @scanQRCode.
  ///
  /// In en, this message translates to:
  /// **'Scan QR code'**
  String get scanQRCode;

  /// No description provided for @positionQRCodeInFrame.
  ///
  /// In en, this message translates to:
  /// **'Position the QR code in the frame'**
  String get positionQRCodeInFrame;

  /// No description provided for @invalidEmailFormat.
  ///
  /// In en, this message translates to:
  /// **'Invalid email format'**
  String get invalidEmailFormat;

  /// No description provided for @userNotInOrganization.
  ///
  /// In en, this message translates to:
  /// **'This user does not belong to your organization'**
  String get userNotInOrganization;

  /// No description provided for @errorCheckingEmail.
  ///
  /// In en, this message translates to:
  /// **'Error checking email'**
  String get errorCheckingEmail;

  /// No description provided for @individualTicketInfo.
  ///
  /// In en, this message translates to:
  /// **'Ticket is individual. Any person accompanying a child must purchase a ticket for them.'**
  String get individualTicketInfo;

  /// No description provided for @confirmTransfer.
  ///
  /// In en, this message translates to:
  /// **'Confirm Transfer'**
  String get confirmTransfer;

  /// No description provided for @to.
  ///
  /// In en, this message translates to:
  /// **'to'**
  String get to;

  /// No description provided for @confirmTransferButton.
  ///
  /// In en, this message translates to:
  /// **'Yes, Transfer'**
  String get confirmTransferButton;

  /// No description provided for @confirmTransferQuestion.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to proceed with this transfer?'**
  String get confirmTransferQuestion;

  /// No description provided for @day.
  ///
  /// In en, this message translates to:
  /// **'day'**
  String get day;

  /// No description provided for @day_plural.
  ///
  /// In en, this message translates to:
  /// **'days'**
  String get day_plural;

  /// No description provided for @hour.
  ///
  /// In en, this message translates to:
  /// **'hour'**
  String get hour;

  /// No description provided for @hour_plural.
  ///
  /// In en, this message translates to:
  /// **'hours'**
  String get hour_plural;

  /// No description provided for @minute.
  ///
  /// In en, this message translates to:
  /// **'minute'**
  String get minute;

  /// No description provided for @minute_plural.
  ///
  /// In en, this message translates to:
  /// **'minutes'**
  String get minute_plural;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNow;

  /// No description provided for @emailVerifiedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'✅ Email verified successfully'**
  String get emailVerifiedSuccessfully;

  /// No description provided for @selectForTransfer.
  ///
  /// In en, this message translates to:
  /// **'Select for transfer'**
  String get selectForTransfer;

  /// No description provided for @scannedAtBarrier.
  ///
  /// In en, this message translates to:
  /// **'Scanned at barrier'**
  String get scannedAtBarrier;

  /// No description provided for @scannedAtDoor.
  ///
  /// In en, this message translates to:
  /// **'Scanned at door'**
  String get scannedAtDoor;

  /// No description provided for @updateRequired.
  ///
  /// In en, this message translates to:
  /// **'Update Required'**
  String get updateRequired;

  /// No description provided for @updateRequiredMessage.
  ///
  /// In en, this message translates to:
  /// **'A new version of the application is available. Please update to continue.'**
  String get updateRequiredMessage;

  /// No description provided for @updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get updateNow;

  /// No description provided for @alreadyConnected.
  ///
  /// In en, this message translates to:
  /// **'You are already connected on another device.'**
  String get alreadyConnected;

  /// No description provided for @alreadyConnectedMessage.
  ///
  /// In en, this message translates to:
  /// **'You are already connected on another device.'**
  String get alreadyConnectedMessage;

  /// No description provided for @disconnectInstructions.
  ///
  /// In en, this message translates to:
  /// **'To reconnect, go to the site Wydad.ticketing.ma, then go to My Profile -> Security -> Log out from all devices.'**
  String get disconnectInstructions;

  /// No description provided for @checkBackLater.
  ///
  /// In en, this message translates to:
  /// **'Check back later'**
  String get checkBackLater;

  /// No description provided for @ongoing.
  ///
  /// In en, this message translates to:
  /// **'Ongoing'**
  String get ongoing;

  /// No description provided for @cartTitle.
  ///
  /// In en, this message translates to:
  /// **'Cart'**
  String get cartTitle;

  /// No description provided for @sizeGuide.
  ///
  /// In en, this message translates to:
  /// **'Size guide'**
  String get sizeGuide;

  /// No description provided for @deliveryHomeMorocco.
  ///
  /// In en, this message translates to:
  /// **'Home delivery across Morocco'**
  String get deliveryHomeMorocco;

  /// No description provided for @deliveryAndPayment.
  ///
  /// In en, this message translates to:
  /// **'Delivery and payment'**
  String get deliveryAndPayment;

  /// No description provided for @deliveryAddress.
  ///
  /// In en, this message translates to:
  /// **'Delivery address'**
  String get deliveryAddress;

  /// No description provided for @estimatedDelivery.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery'**
  String get estimatedDelivery;

  /// No description provided for @payWith.
  ///
  /// In en, this message translates to:
  /// **'Pay with'**
  String get payWith;

  /// No description provided for @balance.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balance;

  /// No description provided for @bankCard.
  ///
  /// In en, this message translates to:
  /// **'Bank card'**
  String get bankCard;

  /// No description provided for @totalInclDelivery.
  ///
  /// In en, this message translates to:
  /// **'Total, delivery included'**
  String get totalInclDelivery;

  /// No description provided for @payOrder.
  ///
  /// In en, this message translates to:
  /// **'Pay order'**
  String get payOrder;

  /// No description provided for @wydadAc.
  ///
  /// In en, this message translates to:
  /// **'WYDAD AC'**
  String get wydadAc;

  /// No description provided for @officialTicketing.
  ///
  /// In en, this message translates to:
  /// **'OFFICIAL TICKETING'**
  String get officialTicketing;

  /// No description provided for @eventsTitle.
  ///
  /// In en, this message translates to:
  /// **'EVENTS'**
  String get eventsTitle;

  /// No description provided for @reserveSeats.
  ///
  /// In en, this message translates to:
  /// **'Book your seats and subscription'**
  String get reserveSeats;

  /// No description provided for @reserve.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get reserve;

  /// No description provided for @wydadPay.
  ///
  /// In en, this message translates to:
  /// **'WYDAD PAY'**
  String get wydadPay;

  /// No description provided for @walletTagline.
  ///
  /// In en, this message translates to:
  /// **'Top up, transfer, pay'**
  String get walletTagline;

  /// No description provided for @activate.
  ///
  /// In en, this message translates to:
  /// **'Activate'**
  String get activate;

  /// No description provided for @balanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Balance'**
  String get balanceLabel;

  /// No description provided for @ticketplace.
  ///
  /// In en, this message translates to:
  /// **'TICKETPLACE'**
  String get ticketplace;

  /// No description provided for @ticketplaceSub.
  ///
  /// In en, this message translates to:
  /// **'Resale between fans'**
  String get ticketplaceSub;

  /// No description provided for @storeSub.
  ///
  /// In en, this message translates to:
  /// **'Jerseys and official products'**
  String get storeSub;

  /// No description provided for @newsSub.
  ///
  /// In en, this message translates to:
  /// **'All the club\'s news'**
  String get newsSub;

  /// No description provided for @fanZone.
  ///
  /// In en, this message translates to:
  /// **'FAN ZONE'**
  String get fanZone;

  /// No description provided for @fanZoneSub.
  ///
  /// In en, this message translates to:
  /// **'Quiz, votes, man of the match'**
  String get fanZoneSub;

  /// No description provided for @chooseStore.
  ///
  /// In en, this message translates to:
  /// **'Choose a store'**
  String get chooseStore;

  /// No description provided for @chooseStoreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Select the official Wydad AC store'**
  String get chooseStoreSubtitle;

  /// No description provided for @kappaSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Official Kappa store'**
  String get kappaSubtitle;

  /// No description provided for @wacBrand.
  ///
  /// In en, this message translates to:
  /// **'WAC BRAND'**
  String get wacBrand;

  /// No description provided for @wacBrandSubtitle.
  ///
  /// In en, this message translates to:
  /// **'wacofficialbrand.com'**
  String get wacBrandSubtitle;

  /// No description provided for @ticketplaceLabel.
  ///
  /// In en, this message translates to:
  /// **'Ticketplace'**
  String get ticketplaceLabel;

  /// No description provided for @howToTopUpQuestion.
  ///
  /// In en, this message translates to:
  /// **'How would you like to top up your account?'**
  String get howToTopUpQuestion;

  /// No description provided for @currentBalanceFormat.
  ///
  /// In en, this message translates to:
  /// **'Current balance: {balance} MAD'**
  String currentBalanceFormat(String balance);

  /// No description provided for @bankCardMethod.
  ///
  /// In en, this message translates to:
  /// **'Bank card'**
  String get bankCardMethod;

  /// No description provided for @bankCardMethodSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Top up using your bank card'**
  String get bankCardMethodSubtitle;

  /// No description provided for @bankTransferMethod.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get bankTransferMethod;

  /// No description provided for @bankTransferMethodSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Top up via bank transfer'**
  String get bankTransferMethodSubtitle;

  /// No description provided for @cashAtAgency.
  ///
  /// In en, this message translates to:
  /// **'Cash at an agency'**
  String get cashAtAgency;

  /// No description provided for @cashAgencyMethodSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Top up at an agency'**
  String get cashAgencyMethodSubtitle;

  /// No description provided for @topUpMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Top up my account'**
  String get topUpMyAccount;

  /// No description provided for @bankTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get bankTransferTitle;

  /// No description provided for @bankTransferDescription.
  ///
  /// In en, this message translates to:
  /// **'Make a bank transfer to your Wydad Pay account.'**
  String get bankTransferDescription;

  /// No description provided for @ribCopied.
  ///
  /// In en, this message translates to:
  /// **'Bank details copied'**
  String get ribCopied;

  /// No description provided for @copyRib.
  ///
  /// In en, this message translates to:
  /// **'Copy RIB'**
  String get copyRib;

  /// No description provided for @share.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get share;

  /// No description provided for @shareComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Sharing feature coming soon'**
  String get shareComingSoon;

  /// No description provided for @addBankAccount.
  ///
  /// In en, this message translates to:
  /// **'Add a bank account'**
  String get addBankAccount;

  /// No description provided for @addBankAccountDescription.
  ///
  /// In en, this message translates to:
  /// **'Add a bank account in your name to perform transactions.'**
  String get addBankAccountDescription;

  /// No description provided for @accountName.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get accountName;

  /// No description provided for @accountNameHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. My bank account'**
  String get accountNameHint;

  /// No description provided for @ribWithLength.
  ///
  /// In en, this message translates to:
  /// **'Bank account number ({length} digits)'**
  String ribWithLength(String length);

  /// No description provided for @ribHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your bank account number'**
  String get ribHint;

  /// No description provided for @associatedPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Associated phone number'**
  String get associatedPhoneNumber;

  /// No description provided for @phoneNumberHint.
  ///
  /// In en, this message translates to:
  /// **'E.g. 0612345678'**
  String get phoneNumberHint;

  /// No description provided for @accountNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Account name is required'**
  String get accountNameRequired;

  /// No description provided for @ribMustContain24Digits.
  ///
  /// In en, this message translates to:
  /// **'The bank account number must contain 24 digits'**
  String get ribMustContain24Digits;

  /// No description provided for @phoneNumberRequired.
  ///
  /// In en, this message translates to:
  /// **'Phone number is required'**
  String get phoneNumberRequired;

  /// No description provided for @addFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add account'**
  String get addFailed;

  /// No description provided for @saveBankAccount.
  ///
  /// In en, this message translates to:
  /// **'Save this account'**
  String get saveBankAccount;

  /// No description provided for @deleteAccountConfirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this account?'**
  String get deleteAccountConfirmationTitle;

  /// No description provided for @deleteAccountConfirmationMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the account \"{name}\"?'**
  String deleteAccountConfirmationMessage(String name);

  /// No description provided for @deleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete account'**
  String get deleteFailed;

  /// No description provided for @noBankAccount.
  ///
  /// In en, this message translates to:
  /// **'No bank account registered'**
  String get noBankAccount;

  /// No description provided for @noBankAccountDescription.
  ///
  /// In en, this message translates to:
  /// **'Add an account in your name to receive transfers and make withdrawals.'**
  String get noBankAccountDescription;

  /// No description provided for @myBankAccounts.
  ///
  /// In en, this message translates to:
  /// **'My bank accounts'**
  String get myBankAccounts;

  /// No description provided for @defaultAccountName.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get defaultAccountName;

  /// No description provided for @ribMaskedFormat.
  ///
  /// In en, this message translates to:
  /// **'•••• {rib}'**
  String ribMaskedFormat(String rib);

  /// No description provided for @myWalletRib.
  ///
  /// In en, this message translates to:
  /// **'My Wydad Pay bank details'**
  String get myWalletRib;

  /// No description provided for @accountHolder.
  ///
  /// In en, this message translates to:
  /// **'Account holder'**
  String get accountHolder;

  /// No description provided for @defaultAccountHolder.
  ///
  /// In en, this message translates to:
  /// **'Account holder'**
  String get defaultAccountHolder;

  /// No description provided for @bank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get bank;

  /// No description provided for @defaultBank.
  ///
  /// In en, this message translates to:
  /// **'Bank'**
  String get defaultBank;

  /// No description provided for @transferInfo1.
  ///
  /// In en, this message translates to:
  /// **'Use these bank details to transfer money to your Wydad Pay wallet.'**
  String get transferInfo1;

  /// No description provided for @transferInfo2.
  ///
  /// In en, this message translates to:
  /// **'Check the bank details before confirming your transfer.'**
  String get transferInfo2;

  /// No description provided for @transferInfo3.
  ///
  /// In en, this message translates to:
  /// **'The time required to receive the transfer depends on your bank.'**
  String get transferInfo3;

  /// No description provided for @walletTransferInvalidPhone.
  ///
  /// In en, this message translates to:
  /// **'Invalid phone number'**
  String get walletTransferInvalidPhone;

  /// No description provided for @walletTransferMinimumAmount.
  ///
  /// In en, this message translates to:
  /// **'The minimum amount is 10 MAD'**
  String get walletTransferMinimumAmount;

  /// No description provided for @walletTransferPinFourDigits.
  ///
  /// In en, this message translates to:
  /// **'The PIN must contain 4 digits'**
  String get walletTransferPinFourDigits;

  /// No description provided for @walletTransferFailed.
  ///
  /// In en, this message translates to:
  /// **'Transfer failed. Please try again.'**
  String get walletTransferFailed;

  /// No description provided for @walletTransferSuccess.
  ///
  /// In en, this message translates to:
  /// **'Transfer completed successfully'**
  String get walletTransferSuccess;

  /// No description provided for @walletTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Money transfer'**
  String get walletTransferTitle;

  /// No description provided for @walletTransferRecipientQuestion.
  ///
  /// In en, this message translates to:
  /// **'Who would you like to send money to?'**
  String get walletTransferRecipientQuestion;

  /// No description provided for @walletTransferRecipientWalletActive.
  ///
  /// In en, this message translates to:
  /// **'The recipient must have an active Wydad Pay account.'**
  String get walletTransferRecipientWalletActive;

  /// No description provided for @walletTransferPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get walletTransferPhoneNumber;

  /// No description provided for @walletTransferContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get walletTransferContinue;

  /// No description provided for @walletTransferAmountToSend.
  ///
  /// In en, this message translates to:
  /// **'Amount to send'**
  String get walletTransferAmountToSend;

  /// No description provided for @walletTransferOptionalMessage.
  ///
  /// In en, this message translates to:
  /// **'Optional message'**
  String get walletTransferOptionalMessage;

  /// No description provided for @walletTransferNoteHint.
  ///
  /// In en, this message translates to:
  /// **'Add a message'**
  String get walletTransferNoteHint;

  /// No description provided for @walletTransferYouSend.
  ///
  /// In en, this message translates to:
  /// **'You send'**
  String get walletTransferYouSend;

  /// No description provided for @walletTransferBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get walletTransferBeneficiary;

  /// No description provided for @walletTransferMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get walletTransferMessage;

  /// No description provided for @walletTransferEnterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get walletTransferEnterPin;

  /// No description provided for @walletTransferConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm transfer'**
  String get walletTransferConfirm;

  /// No description provided for @walletTransferCreditSent.
  ///
  /// In en, this message translates to:
  /// **'Your transfer has been sent successfully'**
  String get walletTransferCreditSent;

  /// No description provided for @walletTransferDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get walletTransferDate;

  /// No description provided for @walletTransferPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get walletTransferPhone;

  /// No description provided for @walletTransferReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get walletTransferReference;

  /// No description provided for @walletTransferBackToWallet.
  ///
  /// In en, this message translates to:
  /// **'Back to wallet'**
  String get walletTransferBackToWallet;

  /// No description provided for @walletTransferToRecipient.
  ///
  /// In en, this message translates to:
  /// **'Transfer to {recipient}'**
  String walletTransferToRecipient(String recipient);

  /// No description provided for @walletWithdrawMyWydadPayAccount.
  ///
  /// In en, this message translates to:
  /// **'My Wydad Pay account'**
  String get walletWithdrawMyWydadPayAccount;

  /// No description provided for @walletWithdrawBankAccount.
  ///
  /// In en, this message translates to:
  /// **'Bank account'**
  String get walletWithdrawBankAccount;

  /// No description provided for @walletWithdrawNoBankAccount.
  ///
  /// In en, this message translates to:
  /// **'No bank account registered'**
  String get walletWithdrawNoBankAccount;

  /// No description provided for @walletWithdrawPinFourDigits.
  ///
  /// In en, this message translates to:
  /// **'The PIN must contain 4 digits'**
  String get walletWithdrawPinFourDigits;

  /// No description provided for @walletWithdrawMinimumAmount.
  ///
  /// In en, this message translates to:
  /// **'The minimum amount is 50 MAD'**
  String get walletWithdrawMinimumAmount;

  /// No description provided for @walletWithdrawInsufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get walletWithdrawInsufficientBalance;

  /// No description provided for @walletWithdrawTransferFailed.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer failed. Please try again.'**
  String get walletWithdrawTransferFailed;

  /// No description provided for @walletWithdrawDeleteAccountTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete this bank account?'**
  String get walletWithdrawDeleteAccountTitle;

  /// No description provided for @walletWithdrawDeleteAccountMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to delete the account \"{name}\"?'**
  String walletWithdrawDeleteAccountMessage(String name);

  /// No description provided for @walletWithdrawCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get walletWithdrawCancel;

  /// No description provided for @walletWithdrawDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get walletWithdrawDelete;

  /// No description provided for @walletWithdrawDeleteFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to delete account'**
  String get walletWithdrawDeleteFailed;

  /// No description provided for @walletWithdrawBankTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw to a bank account'**
  String get walletWithdrawBankTitle;

  /// No description provided for @walletWithdrawDestinationAccount.
  ///
  /// In en, this message translates to:
  /// **'Destination account'**
  String get walletWithdrawDestinationAccount;

  /// No description provided for @walletWithdrawAddAnotherAccount.
  ///
  /// In en, this message translates to:
  /// **'Add another account'**
  String get walletWithdrawAddAnotherAccount;

  /// No description provided for @walletWithdrawAmount.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal amount'**
  String get walletWithdrawAmount;

  /// No description provided for @walletWithdrawBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance: {amount} MAD'**
  String walletWithdrawBalance(String amount);

  /// No description provided for @walletWithdrawEstimatedReception.
  ///
  /// In en, this message translates to:
  /// **'Estimated arrival'**
  String get walletWithdrawEstimatedReception;

  /// No description provided for @walletWithdrawEnterPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN'**
  String get walletWithdrawEnterPin;

  /// No description provided for @walletWithdrawButton.
  ///
  /// In en, this message translates to:
  /// **'Withdraw {amount} MAD'**
  String walletWithdrawButton(String amount);

  /// No description provided for @walletWithdrawInMyName.
  ///
  /// In en, this message translates to:
  /// **'In my name'**
  String get walletWithdrawInMyName;

  /// No description provided for @walletWithdrawRib.
  ///
  /// In en, this message translates to:
  /// **'Bank details: {rib}'**
  String walletWithdrawRib(String rib);

  /// No description provided for @walletWithdrawDefault.
  ///
  /// In en, this message translates to:
  /// **'Default'**
  String get walletWithdrawDefault;

  /// No description provided for @walletWithdrawEmptyAccounts.
  ///
  /// In en, this message translates to:
  /// **'No bank account available'**
  String get walletWithdrawEmptyAccounts;

  /// No description provided for @walletWithdrawTransferSent.
  ///
  /// In en, this message translates to:
  /// **'Your withdrawal request has been sent'**
  String get walletWithdrawTransferSent;

  /// No description provided for @walletWithdrawToAccount.
  ///
  /// In en, this message translates to:
  /// **'To account {name}'**
  String walletWithdrawToAccount(String name);

  /// No description provided for @walletWithdrawStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get walletWithdrawStatus;

  /// No description provided for @walletWithdrawProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get walletWithdrawProcessing;

  /// No description provided for @walletWithdrawDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get walletWithdrawDate;

  /// No description provided for @walletWithdrawEstimatedReceptionLabel.
  ///
  /// In en, this message translates to:
  /// **'Estimated processing time'**
  String get walletWithdrawEstimatedReceptionLabel;

  /// No description provided for @walletWithdrawEstimatedReceptionValue.
  ///
  /// In en, this message translates to:
  /// **'Depending on bank processing times'**
  String get walletWithdrawEstimatedReceptionValue;

  /// No description provided for @walletWithdrawBackToWallet.
  ///
  /// In en, this message translates to:
  /// **'Back to wallet'**
  String get walletWithdrawBackToWallet;

  /// No description provided for @walletWithdrawCashTitle.
  ///
  /// In en, this message translates to:
  /// **'Cash withdrawal'**
  String get walletWithdrawCashTitle;

  /// No description provided for @walletWithdrawAmountToWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Amount to withdraw'**
  String get walletWithdrawAmountToWithdraw;

  /// No description provided for @walletWithdrawCashBalance.
  ///
  /// In en, this message translates to:
  /// **'Balance: {balance} MAD'**
  String walletWithdrawCashBalance(String balance);

  /// No description provided for @walletWithdrawCashDescription.
  ///
  /// In en, this message translates to:
  /// **'Withdraw your money at any Chaabi Cash, Damane Cash or Tashilat agency.'**
  String get walletWithdrawCashDescription;

  /// No description provided for @walletWithdrawFailed.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal failed. Please try again.'**
  String get walletWithdrawFailed;

  /// No description provided for @walletWithdrawConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Connection error. Please try again.'**
  String get walletWithdrawConnectionError;

  /// No description provided for @walletWithdrawAgencyInstructions.
  ///
  /// In en, this message translates to:
  /// **'Show this code and your national ID at the counter to collect your money.'**
  String get walletWithdrawAgencyInstructions;

  /// No description provided for @walletWithdrawGetCode.
  ///
  /// In en, this message translates to:
  /// **'Get my withdrawal code'**
  String get walletWithdrawGetCode;

  /// No description provided for @walletWithdrawCodeInstructions.
  ///
  /// In en, this message translates to:
  /// **'Show this code and your national ID at the counter to collect your money.'**
  String get walletWithdrawCodeInstructions;

  /// No description provided for @walletWithdrawCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'WITHDRAWAL CODE'**
  String get walletWithdrawCodeLabel;

  /// No description provided for @walletWithdrawAmountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get walletWithdrawAmountLabel;

  /// No description provided for @walletWithdrawBlockedAmountInfo.
  ///
  /// In en, this message translates to:
  /// **'The amount is reserved from your balance. If you do not withdraw it before it expires, it will be returned to your balance.'**
  String get walletWithdrawBlockedAmountInfo;

  /// No description provided for @walletWithdrawBackToHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get walletWithdrawBackToHome;

  /// No description provided for @walletWithdrawChooseMethod.
  ///
  /// In en, this message translates to:
  /// **'Choose your withdrawal method'**
  String get walletWithdrawChooseMethod;

  /// No description provided for @walletWithdrawAvailableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available balance: {balance} MAD'**
  String walletWithdrawAvailableBalance(String balance);

  /// No description provided for @walletWithdrawBankSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Receive the money in your bank account'**
  String get walletWithdrawBankSubtitle;

  /// No description provided for @walletWithdrawCashAgency.
  ///
  /// In en, this message translates to:
  /// **'Cash withdrawal'**
  String get walletWithdrawCashAgency;

  /// No description provided for @walletWithdrawCashSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw money at a partner agency'**
  String get walletWithdrawCashSubtitle;

  /// No description provided for @walletWithdrawTitle.
  ///
  /// In en, this message translates to:
  /// **'Withdraw money'**
  String get walletWithdrawTitle;

  /// No description provided for @quizLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading quiz...'**
  String get quizLoading;

  /// No description provided for @quizQuestionProgress.
  ///
  /// In en, this message translates to:
  /// **'Question {current} of {total}'**
  String quizQuestionProgress(String current, String total);

  /// No description provided for @quizOfTheDay.
  ///
  /// In en, this message translates to:
  /// **'Quiz of the day'**
  String get quizOfTheDay;

  /// No description provided for @quizQuestionsAboutClub.
  ///
  /// In en, this message translates to:
  /// **'{count} questions about the club'**
  String quizQuestionsAboutClub(String count);

  /// No description provided for @quizQuestionsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} questions'**
  String quizQuestionsCount(String count);

  /// No description provided for @quizRewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get quizRewards;

  /// No description provided for @quizQuestionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get quizQuestionsLabel;

  /// No description provided for @quizPerQuestion.
  ///
  /// In en, this message translates to:
  /// **'Per question'**
  String get quizPerQuestion;

  /// No description provided for @quizDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get quizDuration;

  /// No description provided for @quizSeconds.
  ///
  /// In en, this message translates to:
  /// **'seconds'**
  String get quizSeconds;

  /// No description provided for @quizMinutes.
  ///
  /// In en, this message translates to:
  /// **'{count} minutes'**
  String quizMinutes(String count);

  /// No description provided for @quizCorrectAnswerLabel.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get quizCorrectAnswerLabel;

  /// No description provided for @quizYourAnswerLabel.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get quizYourAnswerLabel;

  /// No description provided for @quizAnswerQuickly.
  ///
  /// In en, this message translates to:
  /// **'Answer quickly!'**
  String get quizAnswerQuickly;

  /// No description provided for @quizGoodAnswers.
  ///
  /// In en, this message translates to:
  /// **'Correct answers'**
  String get quizGoodAnswers;

  /// No description provided for @quizPoints.
  ///
  /// In en, this message translates to:
  /// **'{points} points'**
  String quizPoints(String points);

  /// No description provided for @quizParticipatingInDraw.
  ///
  /// In en, this message translates to:
  /// **'You are entered into the prize draw'**
  String get quizParticipatingInDraw;

  /// No description provided for @quizDefaultReward.
  ///
  /// In en, this message translates to:
  /// **'Quiz reward'**
  String get quizDefaultReward;

  /// No description provided for @quizBackHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get quizBackHome;

  /// No description provided for @quizScoreSaved.
  ///
  /// In en, this message translates to:
  /// **'Your score of {score}/{total} has been saved'**
  String quizScoreSaved(String score, String total);

  /// No description provided for @quizTomorrowAt.
  ///
  /// In en, this message translates to:
  /// **'Next quiz tomorrow at'**
  String get quizTomorrowAt;

  /// No description provided for @quizCorrectAnswerExplanation.
  ///
  /// In en, this message translates to:
  /// **'The correct answer is: {answer}'**
  String quizCorrectAnswerExplanation(String answer);

  /// No description provided for @myAccount.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get myAccount;

  /// No description provided for @defaultAccountType.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get defaultAccountType;

  /// No description provided for @namePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get namePlaceholder;

  /// No description provided for @verified.
  ///
  /// In en, this message translates to:
  /// **'Verified'**
  String get verified;

  /// No description provided for @accountType.
  ///
  /// In en, this message translates to:
  /// **'Account type'**
  String get accountType;

  /// No description provided for @accountLevel.
  ///
  /// In en, this message translates to:
  /// **'Account level'**
  String get accountLevel;

  /// No description provided for @accountLevelWithValue.
  ///
  /// In en, this message translates to:
  /// **'Level {level}'**
  String accountLevelWithValue(String level);

  /// No description provided for @accountLimit.
  ///
  /// In en, this message translates to:
  /// **'Limit'**
  String get accountLimit;

  /// No description provided for @identityVerification.
  ///
  /// In en, this message translates to:
  /// **'Identity verification'**
  String get identityVerification;

  /// No description provided for @kycPhoneVerified.
  ///
  /// In en, this message translates to:
  /// **'Phone verified'**
  String get kycPhoneVerified;

  /// No description provided for @kycPersonalInfo.
  ///
  /// In en, this message translates to:
  /// **'Personal information'**
  String get kycPersonalInfo;

  /// No description provided for @kycAddress.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get kycAddress;

  /// No description provided for @kycCin.
  ///
  /// In en, this message translates to:
  /// **'National ID'**
  String get kycCin;

  /// No description provided for @kycSelfie.
  ///
  /// In en, this message translates to:
  /// **'Selfie'**
  String get kycSelfie;

  /// No description provided for @changePin.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get changePin;

  /// No description provided for @logoutWalletSession.
  ///
  /// In en, this message translates to:
  /// **'Log out of wallet'**
  String get logoutWalletSession;

  /// No description provided for @walletSessionClosed.
  ///
  /// In en, this message translates to:
  /// **'Wallet session closed'**
  String get walletSessionClosed;

  /// No description provided for @addAccountInMyName.
  ///
  /// In en, this message translates to:
  /// **'Add an account in my name'**
  String get addAccountInMyName;

  /// No description provided for @addAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Add a bank account in your name to perform your transactions easily.'**
  String get addAccountSubtitle;

  /// No description provided for @accountNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Account name'**
  String get accountNameLabel;

  /// No description provided for @ribLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank account number (RIB)'**
  String get ribLabel;

  /// No description provided for @useWalletPhone.
  ///
  /// In en, this message translates to:
  /// **'Use wallet phone number'**
  String get useWalletPhone;

  /// No description provided for @associatedPhoneLabel.
  ///
  /// In en, this message translates to:
  /// **'Associated phone number'**
  String get associatedPhoneLabel;

  /// No description provided for @phoneHintShort.
  ///
  /// In en, this message translates to:
  /// **'6 12 34 56 78'**
  String get phoneHintShort;

  /// No description provided for @ribWarning.
  ///
  /// In en, this message translates to:
  /// **'Check your bank account number carefully before saving. It cannot be changed afterwards.'**
  String get ribWarning;

  /// No description provided for @saveThisAccount.
  ///
  /// In en, this message translates to:
  /// **'Save this account'**
  String get saveThisAccount;

  /// No description provided for @newBankAccount.
  ///
  /// In en, this message translates to:
  /// **'New bank account'**
  String get newBankAccount;

  /// No description provided for @ribMustBe24Digits.
  ///
  /// In en, this message translates to:
  /// **'The bank account number must contain 24 digits'**
  String get ribMustBe24Digits;

  /// No description provided for @addBeneficiaryFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to add account'**
  String get addBeneficiaryFailed;

  /// No description provided for @receivePayment.
  ///
  /// In en, this message translates to:
  /// **'Receive payment'**
  String get receivePayment;

  /// No description provided for @accountManagement.
  ///
  /// In en, this message translates to:
  /// **'Account management'**
  String get accountManagement;

  /// No description provided for @payBill.
  ///
  /// In en, this message translates to:
  /// **'Pay a bill'**
  String get payBill;

  /// No description provided for @payMerchant.
  ///
  /// In en, this message translates to:
  /// **'Pay a merchant'**
  String get payMerchant;

  /// No description provided for @giftCards.
  ///
  /// In en, this message translates to:
  /// **'Gift cards'**
  String get giftCards;

  /// No description provided for @myCards.
  ///
  /// In en, this message translates to:
  /// **'My cards'**
  String get myCards;

  /// No description provided for @availableSection.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get availableSection;

  /// No description provided for @soonSection.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get soonSection;

  /// No description provided for @soonLabel.
  ///
  /// In en, this message translates to:
  /// **'SOON'**
  String get soonLabel;

  /// No description provided for @comingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'{label} coming soon'**
  String comingSoonMessage(String label);

  /// No description provided for @allServices.
  ///
  /// In en, this message translates to:
  /// **'All services'**
  String get allServices;

  /// No description provided for @mobileRecharge.
  ///
  /// In en, this message translates to:
  /// **'Mobile top-up'**
  String get mobileRecharge;

  /// No description provided for @topUp.
  ///
  /// In en, this message translates to:
  /// **'Top up'**
  String get topUp;

  /// No description provided for @transferAction.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transferAction;

  /// No description provided for @withdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get withdraw;

  /// No description provided for @history.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get history;

  /// No description provided for @myWalletAccounts.
  ///
  /// In en, this message translates to:
  /// **'My wallet accounts'**
  String get myWalletAccounts;

  /// No description provided for @eachAccountLinkedToPhone.
  ///
  /// In en, this message translates to:
  /// **'Each account is linked to a phone number.'**
  String get eachAccountLinkedToPhone;

  /// No description provided for @phoneMaskPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'•••• •••• ••'**
  String get phoneMaskPlaceholder;

  /// No description provided for @accountHolderBalance.
  ///
  /// In en, this message translates to:
  /// **'{holder} · {balance} MAD'**
  String accountHolderBalance(String holder, String balance);

  /// No description provided for @holder.
  ///
  /// In en, this message translates to:
  /// **'Account holder'**
  String get holder;

  /// No description provided for @balancePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'—'**
  String get balancePlaceholder;

  /// No description provided for @accountAddSoon.
  ///
  /// In en, this message translates to:
  /// **'Adding another account will be available soon'**
  String get accountAddSoon;

  /// No description provided for @addWalletAccount.
  ///
  /// In en, this message translates to:
  /// **'Add wallet account'**
  String get addWalletAccount;

  /// No description provided for @historyTitle.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get historyTitle;

  /// No description provided for @today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get today;

  /// No description provided for @filterRecharges.
  ///
  /// In en, this message translates to:
  /// **'Top-ups'**
  String get filterRecharges;

  /// No description provided for @filterSent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get filterSent;

  /// No description provided for @filterReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get filterReceived;

  /// No description provided for @filterCashOut.
  ///
  /// In en, this message translates to:
  /// **'Cash out'**
  String get filterCashOut;

  /// No description provided for @noTransactions.
  ///
  /// In en, this message translates to:
  /// **'No transactions'**
  String get noTransactions;

  /// No description provided for @levelLabel.
  ///
  /// In en, this message translates to:
  /// **'Level'**
  String get levelLabel;

  /// No description provided for @subscriptionComingSoonMessage.
  ///
  /// In en, this message translates to:
  /// **'Wydad Pay subscription will be available soon. Stay tuned!'**
  String get subscriptionComingSoonMessage;

  /// No description provided for @digitalWallet.
  ///
  /// In en, this message translates to:
  /// **'DIGITAL WALLET'**
  String get digitalWallet;

  /// No description provided for @verifiedBadge.
  ///
  /// In en, this message translates to:
  /// **'VERIFIED'**
  String get verifiedBadge;

  /// No description provided for @availableBalanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Available balance'**
  String get availableBalanceLabel;

  /// No description provided for @moreAction.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get moreAction;

  /// No description provided for @latestOperations.
  ///
  /// In en, this message translates to:
  /// **'Latest operations'**
  String get latestOperations;

  /// No description provided for @seeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get seeAll;

  /// No description provided for @noOperation.
  ///
  /// In en, this message translates to:
  /// **'No operation'**
  String get noOperation;

  /// No description provided for @subscriptionLabel.
  ///
  /// In en, this message translates to:
  /// **'SUBSCRIPTION'**
  String get subscriptionLabel;

  /// No description provided for @season2026_27.
  ///
  /// In en, this message translates to:
  /// **'Season 2026/27'**
  String get season2026_27;

  /// No description provided for @supporterNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Supporter name'**
  String get supporterNamePlaceholder;

  /// No description provided for @tribuneInfoPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Tribune • Seat'**
  String get tribuneInfoPlaceholder;

  /// No description provided for @showQRAccess.
  ///
  /// In en, this message translates to:
  /// **'Show QR access'**
  String get showQRAccess;

  /// No description provided for @nextMatch.
  ///
  /// In en, this message translates to:
  /// **'Next match'**
  String get nextMatch;

  /// No description provided for @resellMatch.
  ///
  /// In en, this message translates to:
  /// **'Resell match'**
  String get resellMatch;

  /// No description provided for @subscriptionDetails.
  ///
  /// In en, this message translates to:
  /// **'Subscription details'**
  String get subscriptionDetails;

  /// No description provided for @renewSubscription.
  ///
  /// In en, this message translates to:
  /// **'Renew subscription'**
  String get renewSubscription;

  /// No description provided for @amountToDeposit.
  ///
  /// In en, this message translates to:
  /// **'Amount to deposit'**
  String get amountToDeposit;

  /// No description provided for @cashAgencyDescription.
  ///
  /// In en, this message translates to:
  /// **'Cash deposit at an agency'**
  String get cashAgencyDescription;

  /// No description provided for @minAmount50.
  ///
  /// In en, this message translates to:
  /// **'The minimum amount is 50 MAD'**
  String get minAmount50;

  /// No description provided for @operationFailedContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Operation failed. Please contact support.'**
  String get operationFailedContactSupport;

  /// No description provided for @connectionErrorRetry.
  ///
  /// In en, this message translates to:
  /// **'Connection error. Please try again.'**
  String get connectionErrorRetry;

  /// No description provided for @cashAgencyInfo.
  ///
  /// In en, this message translates to:
  /// **'Show the code and your ID at any partner agency (Chaabi Cash, Damane Cash, Tashilat) to complete the deposit.'**
  String get cashAgencyInfo;

  /// No description provided for @getMyDepositCode.
  ///
  /// In en, this message translates to:
  /// **'Get my deposit code'**
  String get getMyDepositCode;

  /// No description provided for @presentCodeAndCin.
  ///
  /// In en, this message translates to:
  /// **'Show this code and your national ID at the counter.'**
  String get presentCodeAndCin;

  /// No description provided for @depositCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'DEPOSIT CODE'**
  String get depositCodeLabel;

  /// No description provided for @amountLabel.
  ///
  /// In en, this message translates to:
  /// **'Amount'**
  String get amountLabel;

  /// No description provided for @balanceWillBeCredited.
  ///
  /// In en, this message translates to:
  /// **'The amount will be credited to your balance once the deposit is verified.'**
  String get balanceWillBeCredited;

  /// No description provided for @cardsLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed to load cards'**
  String get cardsLoadFailed;

  /// No description provided for @amountBetween50And1000.
  ///
  /// In en, this message translates to:
  /// **'The amount must be between 50 and 1000 MAD'**
  String get amountBetween50And1000;

  /// No description provided for @loadingCardsInProgress.
  ///
  /// In en, this message translates to:
  /// **'Loading cards...'**
  String get loadingCardsInProgress;

  /// No description provided for @noSavedCard.
  ///
  /// In en, this message translates to:
  /// **'No saved card'**
  String get noSavedCard;

  /// No description provided for @pleaseSelectCard.
  ///
  /// In en, this message translates to:
  /// **'Please select a card'**
  String get pleaseSelectCard;

  /// No description provided for @invalidCvv.
  ///
  /// In en, this message translates to:
  /// **'Invalid CVV'**
  String get invalidCvv;

  /// No description provided for @genericErrorContactSupport.
  ///
  /// In en, this message translates to:
  /// **'An error occurred. Please contact support.'**
  String get genericErrorContactSupport;

  /// No description provided for @paymentCancelledOrFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment cancelled or failed'**
  String get paymentCancelledOrFailed;

  /// No description provided for @updatingBalance.
  ///
  /// In en, this message translates to:
  /// **'Updating balance...'**
  String get updatingBalance;

  /// No description provided for @rechargeAction.
  ///
  /// In en, this message translates to:
  /// **'Top up'**
  String get rechargeAction;

  /// No description provided for @topUpYourWalletAmount.
  ///
  /// In en, this message translates to:
  /// **'Top up your wallet'**
  String get topUpYourWalletAmount;

  /// No description provided for @transactionLimitLevel1.
  ///
  /// In en, this message translates to:
  /// **'Transaction limit: 1000 MAD (Level 1)'**
  String get transactionLimitLevel1;

  /// No description provided for @totalToPay.
  ///
  /// In en, this message translates to:
  /// **'Total to pay'**
  String get totalToPay;

  /// No description provided for @loadingCards.
  ///
  /// In en, this message translates to:
  /// **'Loading cards...'**
  String get loadingCards;

  /// No description provided for @retryLoadCards.
  ///
  /// In en, this message translates to:
  /// **'Retry loading cards'**
  String get retryLoadCards;

  /// No description provided for @noCardRefresh.
  ///
  /// In en, this message translates to:
  /// **'No card. Tap to refresh'**
  String get noCardRefresh;

  /// No description provided for @paymentCard.
  ///
  /// In en, this message translates to:
  /// **'Payment card'**
  String get paymentCard;

  /// No description provided for @selectCardToPay.
  ///
  /// In en, this message translates to:
  /// **'Select the card to pay {amount} MAD'**
  String selectCardToPay(String amount);

  /// No description provided for @noSavedCards.
  ///
  /// In en, this message translates to:
  /// **'No saved cards'**
  String get noSavedCards;

  /// No description provided for @addCardFromProfile.
  ///
  /// In en, this message translates to:
  /// **'Add a card from your profile'**
  String get addCardFromProfile;

  /// No description provided for @refresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get refresh;

  /// No description provided for @cardDefault.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get cardDefault;

  /// No description provided for @maskedPanPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'•••• •••• •••• ••••'**
  String get maskedPanPlaceholder;

  /// No description provided for @confirmationTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment confirmation'**
  String get confirmationTitle;

  /// No description provided for @enterCvvPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter your card\'s CVV'**
  String get enterCvvPrompt;

  /// No description provided for @cvvHint.
  ///
  /// In en, this message translates to:
  /// **'CVV'**
  String get cvvHint;

  /// No description provided for @rechargeDone.
  ///
  /// In en, this message translates to:
  /// **'Top-up complete!'**
  String get rechargeDone;

  /// No description provided for @rechargeSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Your wallet has been topped up successfully.'**
  String get rechargeSuccessMessage;

  /// No description provided for @rechargedAmount.
  ///
  /// In en, this message translates to:
  /// **'Recharged amount'**
  String get rechargedAmount;

  /// No description provided for @newBalance.
  ///
  /// In en, this message translates to:
  /// **'New balance'**
  String get newBalance;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @createYourAccount.
  ///
  /// In en, this message translates to:
  /// **'Create your account'**
  String get createYourAccount;

  /// No description provided for @registerSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Join the Wydad community and access all features'**
  String get registerSubtitle;

  /// No description provided for @emailHint.
  ///
  /// In en, this message translates to:
  /// **'your@email.com'**
  String get emailHint;

  /// No description provided for @phoneVerificationNote.
  ///
  /// In en, this message translates to:
  /// **'A verification code will be sent to this number'**
  String get phoneVerificationNote;

  /// No description provided for @passwordLabel.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get passwordLabel;

  /// No description provided for @passwordMinHint.
  ///
  /// In en, this message translates to:
  /// **'Minimum 6 characters'**
  String get passwordMinHint;

  /// No description provided for @passwordStrengthHint.
  ///
  /// In en, this message translates to:
  /// **'Use letters, numbers and symbols for a strong password'**
  String get passwordStrengthHint;

  /// No description provided for @confirmPasswordLabel.
  ///
  /// In en, this message translates to:
  /// **'Confirm password'**
  String get confirmPasswordLabel;

  /// No description provided for @confirmPasswordHint.
  ///
  /// In en, this message translates to:
  /// **'Re-enter your password'**
  String get confirmPasswordHint;

  /// No description provided for @acceptTermsText.
  ///
  /// In en, this message translates to:
  /// **'I accept the terms and conditions'**
  String get acceptTermsText;

  /// No description provided for @acceptTermsRequired.
  ///
  /// In en, this message translates to:
  /// **'You must accept the terms and conditions'**
  String get acceptTermsRequired;

  /// No description provided for @createMyAccount.
  ///
  /// In en, this message translates to:
  /// **'Create my account'**
  String get createMyAccount;

  /// No description provided for @alreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'Already registered? '**
  String get alreadyRegistered;

  /// No description provided for @loginLink.
  ///
  /// In en, this message translates to:
  /// **'Log in'**
  String get loginLink;

  /// No description provided for @welcomeBack.
  ///
  /// In en, this message translates to:
  /// **'Welcome back'**
  String get welcomeBack;

  /// No description provided for @loginSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Log in to access your tickets and wallet'**
  String get loginSubtitle;

  /// No description provided for @passwordHintLogin.
  ///
  /// In en, this message translates to:
  /// **'Enter your password'**
  String get passwordHintLogin;

  /// No description provided for @noAccountYet.
  ///
  /// In en, this message translates to:
  /// **'Don\'t have an account? '**
  String get noAccountYet;

  /// No description provided for @createAccountLink.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get createAccountLink;

  /// No description provided for @onboardingSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'All your tickets in one place'**
  String get onboardingSlide1Title;

  /// No description provided for @onboardingSlide1Text.
  ///
  /// In en, this message translates to:
  /// **'Buy, transfer and manage your Wydad match tickets directly from the app.'**
  String get onboardingSlide1Text;

  /// No description provided for @onboardingSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Wydad Pay, your digital wallet'**
  String get onboardingSlide2Title;

  /// No description provided for @onboardingSlide2Text.
  ///
  /// In en, this message translates to:
  /// **'Top up, transfer and pay easily with your secure Wydad Pay wallet.'**
  String get onboardingSlide2Text;

  /// No description provided for @onboardingSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Live the Wydad experience'**
  String get onboardingSlide3Title;

  /// No description provided for @onboardingSlide3Text.
  ///
  /// In en, this message translates to:
  /// **'Vote for your man of the match, play quizzes and win exclusive prizes.'**
  String get onboardingSlide3Text;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get alreadyHaveAccount;

  /// No description provided for @continueWithoutAccount.
  ///
  /// In en, this message translates to:
  /// **'Continue without account'**
  String get continueWithoutAccount;

  /// No description provided for @mockTicketplace.
  ///
  /// In en, this message translates to:
  /// **'TICKETPLACE'**
  String get mockTicketplace;

  /// No description provided for @mockResale.
  ///
  /// In en, this message translates to:
  /// **'Resale between fans'**
  String get mockResale;

  /// No description provided for @mockFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get mockFrom;

  /// No description provided for @mockFanZone.
  ///
  /// In en, this message translates to:
  /// **'FAN ZONE'**
  String get mockFanZone;

  /// No description provided for @mockManOfMatch.
  ///
  /// In en, this message translates to:
  /// **'Man of the match'**
  String get mockManOfMatch;

  /// No description provided for @mockLiveVote.
  ///
  /// In en, this message translates to:
  /// **'LIVE VOTE'**
  String get mockLiveVote;

  /// No description provided for @mockTicket.
  ///
  /// In en, this message translates to:
  /// **'TICKET'**
  String get mockTicket;

  /// No description provided for @mockPremium.
  ///
  /// In en, this message translates to:
  /// **'PREMIUM'**
  String get mockPremium;

  /// No description provided for @mockStadium.
  ///
  /// In en, this message translates to:
  /// **'Stadium'**
  String get mockStadium;

  /// No description provided for @mockGateSeat.
  ///
  /// In en, this message translates to:
  /// **'Gate A · Seat 24'**
  String get mockGateSeat;

  /// No description provided for @mockSubscription.
  ///
  /// In en, this message translates to:
  /// **'SUBSCRIPTION'**
  String get mockSubscription;

  /// No description provided for @mockSeason.
  ///
  /// In en, this message translates to:
  /// **'Season 2026/27'**
  String get mockSeason;

  /// No description provided for @mockWydadPay.
  ///
  /// In en, this message translates to:
  /// **'WYDAD PAY'**
  String get mockWydadPay;

  /// No description provided for @mockAvailableBalance.
  ///
  /// In en, this message translates to:
  /// **'Available balance'**
  String get mockAvailableBalance;

  /// No description provided for @mockTopUp.
  ///
  /// In en, this message translates to:
  /// **'Top up'**
  String get mockTopUp;

  /// No description provided for @mockTransfer.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get mockTransfer;

  /// No description provided for @mockWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get mockWithdraw;

  /// No description provided for @mockMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get mockMore;

  /// No description provided for @mockMatchPlayer.
  ///
  /// In en, this message translates to:
  /// **'Man of the match'**
  String get mockMatchPlayer;

  /// No description provided for @mockLive.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get mockLive;

  /// No description provided for @mockQuizOfDay.
  ///
  /// In en, this message translates to:
  /// **'Quiz of the day'**
  String get mockQuizOfDay;

  /// No description provided for @mockWinTickets.
  ///
  /// In en, this message translates to:
  /// **'Win tickets'**
  String get mockWinTickets;

  /// No description provided for @chooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose a category'**
  String get chooseCategory;

  /// No description provided for @quantityRequestedExceedsStock.
  ///
  /// In en, this message translates to:
  /// **'Requested: {requested}, available: {available}'**
  String quantityRequestedExceedsStock(String requested, String available);

  /// No description provided for @productUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Product unavailable'**
  String get productUnavailable;

  /// No description provided for @maillotsOfficiel.
  ///
  /// In en, this message translates to:
  /// **'OFFICIAL JERSEY'**
  String get maillotsOfficiel;

  /// No description provided for @visaMastercard3ds.
  ///
  /// In en, this message translates to:
  /// **'Visa / Mastercard · 3D Secure'**
  String get visaMastercard3ds;

  /// No description provided for @wydadPayLabel.
  ///
  /// In en, this message translates to:
  /// **'Wydad Pay'**
  String get wydadPayLabel;

  /// No description provided for @stadiumName.
  ///
  /// In en, this message translates to:
  /// **'Stade Mohammed V'**
  String get stadiumName;

  /// No description provided for @transfersButton.
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get transfersButton;

  /// No description provided for @matchPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get matchPlaceholder;

  /// No description provided for @pendingTransferLabel.
  ///
  /// In en, this message translates to:
  /// **'Pending transfers ({count})'**
  String pendingTransferLabel(String count);

  /// No description provided for @senderPlaceholder.
  ///
  /// In en, this message translates to:
  /// **'Supporter'**
  String get senderPlaceholder;

  /// No description provided for @receivedTicketFrom.
  ///
  /// In en, this message translates to:
  /// **'Ticket received from {name}'**
  String receivedTicketFrom(String name);

  /// No description provided for @inPendingLabel.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get inPendingLabel;

  /// No description provided for @transferAcceptInfo.
  ///
  /// In en, this message translates to:
  /// **'Accept the transfer to receive the ticket in your account.'**
  String get transferAcceptInfo;

  /// No description provided for @refuse.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get refuse;

  /// No description provided for @myOrdersSection.
  ///
  /// In en, this message translates to:
  /// **'My orders ({count})'**
  String myOrdersSection(String count);

  /// No description provided for @paidLabel.
  ///
  /// In en, this message translates to:
  /// **'Paid'**
  String get paidLabel;

  /// No description provided for @receivedLabel.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get receivedLabel;

  /// No description provided for @transferredLabel.
  ///
  /// In en, this message translates to:
  /// **'Transferred'**
  String get transferredLabel;

  /// No description provided for @walletLabel.
  ///
  /// In en, this message translates to:
  /// **'Wydad Pay'**
  String get walletLabel;

  /// No description provided for @paidOnPayment.
  ///
  /// In en, this message translates to:
  /// **'Paid on {date} · via {method}'**
  String paidOnPayment(String date, String method);

  /// No description provided for @ticketFallback.
  ///
  /// In en, this message translates to:
  /// **'Ticket'**
  String get ticketFallback;

  /// No description provided for @validLabel.
  ///
  /// In en, this message translates to:
  /// **'Valid'**
  String get validLabel;

  /// No description provided for @ticketNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'N°{number}'**
  String ticketNumberLabel(String number);

  /// No description provided for @billetterie.
  ///
  /// In en, this message translates to:
  /// **'TICKETING'**
  String get billetterie;

  /// No description provided for @maxPerAccount.
  ///
  /// In en, this message translates to:
  /// **'max per account'**
  String get maxPerAccount;

  /// No description provided for @available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get available;

  /// No description provided for @soldOut.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get soldOut;

  /// No description provided for @fewSeatsLeft.
  ///
  /// In en, this message translates to:
  /// **'Few seats left'**
  String get fewSeatsLeft;

  /// No description provided for @paymentMethodLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get paymentMethodLabel;

  /// No description provided for @insufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance'**
  String get insufficientBalance;

  /// No description provided for @pinCodeLabel.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get pinCodeLabel;

  /// No description provided for @pinCodeHint.
  ///
  /// In en, this message translates to:
  /// **'4-digit PIN'**
  String get pinCodeHint;

  /// No description provided for @cardBankLabel.
  ///
  /// In en, this message translates to:
  /// **'Bank card'**
  String get cardBankLabel;

  /// No description provided for @payByCard.
  ///
  /// In en, this message translates to:
  /// **'Pay securely by card'**
  String get payByCard;

  /// No description provided for @pinRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your 4-digit PIN'**
  String get pinRequired;

  /// No description provided for @genericErrorMsg.
  ///
  /// In en, this message translates to:
  /// **'An error occurred. Please try again.'**
  String get genericErrorMsg;

  /// No description provided for @processingTitle.
  ///
  /// In en, this message translates to:
  /// **'Processing payment...'**
  String get processingTitle;

  /// No description provided for @processingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Please wait a moment'**
  String get processingSubtitle;

  /// No description provided for @paymentSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Payment successful'**
  String get paymentSuccessTitle;

  /// No description provided for @paymentSuccessMessage.
  ///
  /// In en, this message translates to:
  /// **'Your payment has been processed successfully.'**
  String get paymentSuccessMessage;

  /// No description provided for @backToEvents.
  ///
  /// In en, this message translates to:
  /// **'Back to events'**
  String get backToEvents;

  /// No description provided for @myInfoSection.
  ///
  /// In en, this message translates to:
  /// **'MY INFORMATION'**
  String get myInfoSection;

  /// No description provided for @passwordSection.
  ///
  /// In en, this message translates to:
  /// **'PASSWORD'**
  String get passwordSection;

  /// No description provided for @supporterWac.
  ///
  /// In en, this message translates to:
  /// **'WAC Supporter'**
  String get supporterWac;

  /// No description provided for @cinHintFull.
  ///
  /// In en, this message translates to:
  /// **'Ex: BK123456'**
  String get cinHintFull;

  /// No description provided for @newPasswordHintMin.
  ///
  /// In en, this message translates to:
  /// **'Minimum 8 characters, 1 uppercase, 1 lowercase, 1 number'**
  String get newPasswordHintMin;

  /// No description provided for @inProgressSection.
  ///
  /// In en, this message translates to:
  /// **'IN PROGRESS'**
  String get inProgressSection;

  /// No description provided for @previousSection.
  ///
  /// In en, this message translates to:
  /// **'PREVIOUS'**
  String get previousSection;

  /// No description provided for @myOrdersTitle.
  ///
  /// In en, this message translates to:
  /// **'My Orders'**
  String get myOrdersTitle;

  /// No description provided for @orderLabel.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get orderLabel;

  /// No description provided for @itemsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} item(s)'**
  String itemsCount(String count);

  /// No description provided for @passedOn.
  ///
  /// In en, this message translates to:
  /// **'Placed on'**
  String get passedOn;

  /// No description provided for @deliveryExpected.
  ///
  /// In en, this message translates to:
  /// **'Estimated delivery'**
  String get deliveryExpected;

  /// No description provided for @carrier.
  ///
  /// In en, this message translates to:
  /// **'Carrier'**
  String get carrier;

  /// No description provided for @carrierName.
  ///
  /// In en, this message translates to:
  /// **'Wydad Express'**
  String get carrierName;

  /// No description provided for @deliveredStatus.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get deliveredStatus;

  /// No description provided for @stepConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get stepConfirmed;

  /// No description provided for @stepPrepared.
  ///
  /// In en, this message translates to:
  /// **'Prepared'**
  String get stepPrepared;

  /// No description provided for @stepShipped.
  ///
  /// In en, this message translates to:
  /// **'Shipped'**
  String get stepShipped;

  /// No description provided for @stepDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get stepDelivered;

  /// No description provided for @statusLabel.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get statusLabel;

  /// No description provided for @paymentLabel.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get paymentLabel;

  /// No description provided for @deliveryInfoSection.
  ///
  /// In en, this message translates to:
  /// **'DELIVERY INFO'**
  String get deliveryInfoSection;

  /// No description provided for @daysShort.
  ///
  /// In en, this message translates to:
  /// **'d'**
  String get daysShort;

  /// No description provided for @hoursShort.
  ///
  /// In en, this message translates to:
  /// **'h'**
  String get hoursShort;

  /// No description provided for @transferTicketTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer ticket'**
  String get transferTicketTitle;

  /// No description provided for @transferTicketPrompt.
  ///
  /// In en, this message translates to:
  /// **'Enter the recipient\'s email address'**
  String get transferTicketPrompt;

  /// No description provided for @errorCustomerId.
  ///
  /// In en, this message translates to:
  /// **'Error: customer ID missing'**
  String get errorCustomerId;

  /// No description provided for @transferDone.
  ///
  /// In en, this message translates to:
  /// **'Transfer completed'**
  String get transferDone;

  /// No description provided for @categoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get categoryLabel;

  /// No description provided for @ticketDetailTitle.
  ///
  /// In en, this message translates to:
  /// **'Ticket details'**
  String get ticketDetailTitle;

  /// No description provided for @ticketStatusLabel.
  ///
  /// In en, this message translates to:
  /// **'Ticket status'**
  String get ticketStatusLabel;

  /// No description provided for @transferTicket.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get transferTicket;

  /// No description provided for @wallet.
  ///
  /// In en, this message translates to:
  /// **'Wallet'**
  String get wallet;

  /// No description provided for @referenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get referenceLabel;

  /// No description provided for @maintenanceTitle.
  ///
  /// In en, this message translates to:
  /// **'Under maintenance'**
  String get maintenanceTitle;

  /// No description provided for @maintenanceMessage.
  ///
  /// In en, this message translates to:
  /// **'The application is currently under maintenance. Please try again later.'**
  String get maintenanceMessage;

  /// No description provided for @updateRequiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Update required'**
  String get updateRequiredTitle;

  /// No description provided for @updateOpenStore.
  ///
  /// In en, this message translates to:
  /// **'Opening store...'**
  String get updateOpenStore;

  /// No description provided for @supportUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'Support unavailable'**
  String get supportUnavailableTitle;

  /// No description provided for @supportUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Customer service is currently unavailable. Please try again later.'**
  String get supportUnavailableMessage;

  /// No description provided for @transferTicketsButton.
  ///
  /// In en, this message translates to:
  /// **'Transfer tickets'**
  String get transferTicketsButton;

  /// No description provided for @receivedTicketsSection.
  ///
  /// In en, this message translates to:
  /// **'Received tickets'**
  String get receivedTicketsSection;

  /// No description provided for @receivedFrom.
  ///
  /// In en, this message translates to:
  /// **'Received from'**
  String get receivedFrom;

  /// No description provided for @transferTicketsTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer tickets'**
  String get transferTicketsTitle;

  /// No description provided for @selectTicketsHint.
  ///
  /// In en, this message translates to:
  /// **'Check the tickets to send, one by one or a whole order at once.'**
  String get selectTicketsHint;

  /// No description provided for @selectAll.
  ///
  /// In en, this message translates to:
  /// **'Select all'**
  String get selectAll;

  /// No description provided for @deselectAll.
  ///
  /// In en, this message translates to:
  /// **'Deselect all'**
  String get deselectAll;

  /// No description provided for @unavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get unavailable;

  /// No description provided for @selectionLabel.
  ///
  /// In en, this message translates to:
  /// **'Selection'**
  String get selectionLabel;

  /// No description provided for @continueLabel.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueLabel;

  /// No description provided for @selectAtLeastOneTicket.
  ///
  /// In en, this message translates to:
  /// **'Select at least one ticket'**
  String get selectAtLeastOneTicket;

  /// No description provided for @unselectableNotice.
  ///
  /// In en, this message translates to:
  /// **'Tickets already transferred or on resale cannot be selected.'**
  String get unselectableNotice;

  /// No description provided for @qrWillAppear.
  ///
  /// In en, this message translates to:
  /// **'The QR code will appear 3 hours before the match'**
  String get qrWillAppear;

  /// No description provided for @availableIn.
  ///
  /// In en, this message translates to:
  /// **'Available in'**
  String get availableIn;

  /// No description provided for @kickoffIn.
  ///
  /// In en, this message translates to:
  /// **'Kickoff in'**
  String get kickoffIn;

  /// No description provided for @matchStarted.
  ///
  /// In en, this message translates to:
  /// **'Match started'**
  String get matchStarted;

  /// No description provided for @presentCodeAtEntrance.
  ///
  /// In en, this message translates to:
  /// **'Present this code at the entrance. Brightness increased automatically.'**
  String get presentCodeAtEntrance;

  /// No description provided for @transferExplanation.
  ///
  /// In en, this message translates to:
  /// **'Free transfer to a close one. Once sent, it cannot be cancelled: only the recipient can accept or refuse it.'**
  String get transferExplanation;

  /// No description provided for @ticketsToTransfer.
  ///
  /// In en, this message translates to:
  /// **'Tickets to transfer'**
  String get ticketsToTransfer;

  /// No description provided for @recipientEmail.
  ///
  /// In en, this message translates to:
  /// **'Recipient email'**
  String get recipientEmail;

  /// No description provided for @or.
  ///
  /// In en, this message translates to:
  /// **'or'**
  String get or;

  /// No description provided for @scanProfileQR.
  ///
  /// In en, this message translates to:
  /// **'Scan their profile QR code'**
  String get scanProfileQR;

  /// No description provided for @youWillSend.
  ///
  /// In en, this message translates to:
  /// **'You are about to send'**
  String get youWillSend;

  /// No description provided for @irreversibleWarning.
  ///
  /// In en, this message translates to:
  /// **'Irreversible action. Once sent, you will not be able to cancel this transfer. Only the recipient will be able to accept or refuse it.'**
  String get irreversibleWarning;

  /// No description provided for @transferHistory.
  ///
  /// In en, this message translates to:
  /// **'Transfer history'**
  String get transferHistory;

  /// No description provided for @sent.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get sent;

  /// No description provided for @received.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get received;

  /// No description provided for @noTransfers.
  ///
  /// In en, this message translates to:
  /// **'No transfers'**
  String get noTransfers;

  /// No description provided for @transferHistoryExplanation.
  ///
  /// In en, this message translates to:
  /// **'A transfer remains \"pending\" until the recipient responds. Only they can accept or refuse it: a sent transfer cannot be cancelled. Once accepted, the ticket is reissued in their name and the old QR code is no longer valid. If refused, the ticket returns to you.'**
  String get transferHistoryExplanation;

  /// No description provided for @ticketSingularLower.
  ///
  /// In en, this message translates to:
  /// **'ticket'**
  String get ticketSingularLower;

  /// No description provided for @saleOpenLabel.
  ///
  /// In en, this message translates to:
  /// **'SALE OPEN'**
  String get saleOpenLabel;

  /// No description provided for @saleClosedLabel.
  ///
  /// In en, this message translates to:
  /// **'SALE CLOSED'**
  String get saleClosedLabel;

  /// No description provided for @readMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get readMore;

  /// No description provided for @allEvents.
  ///
  /// In en, this message translates to:
  /// **'All events'**
  String get allEvents;

  /// No description provided for @allNews.
  ///
  /// In en, this message translates to:
  /// **'All news'**
  String get allNews;

  /// No description provided for @wpPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get wpPhoneNumber;

  /// No description provided for @wpAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get wpAll;

  /// No description provided for @wpCopy.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get wpCopy;

  /// No description provided for @wpShare.
  ///
  /// In en, this message translates to:
  /// **'Share'**
  String get wpShare;

  /// No description provided for @wpPinCode.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get wpPinCode;

  /// No description provided for @wpEnterPinToValidate.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN to confirm '**
  String get wpEnterPinToValidate;

  /// No description provided for @wpForgotPinQ.
  ///
  /// In en, this message translates to:
  /// **'Forgot your PIN?'**
  String get wpForgotPinQ;

  /// No description provided for @wpErrServer.
  ///
  /// In en, this message translates to:
  /// **'The server is not responding. Please try again.'**
  String get wpErrServer;

  /// No description provided for @wpErrNetwork.
  ///
  /// In en, this message translates to:
  /// **'Unable to connect. Check your network.'**
  String get wpErrNetwork;

  /// No description provided for @wpErrLoad.
  ///
  /// In en, this message translates to:
  /// **'Unable to load.'**
  String get wpErrLoad;

  /// No description provided for @wpErrOperation.
  ///
  /// In en, this message translates to:
  /// **'Operation failed.'**
  String get wpErrOperation;

  /// No description provided for @wpErrDelete.
  ///
  /// In en, this message translates to:
  /// **'Unable to delete.'**
  String get wpErrDelete;

  /// No description provided for @wpErrCreate.
  ///
  /// In en, this message translates to:
  /// **'Wallet creation failed.'**
  String get wpErrCreate;

  /// No description provided for @wpErrOtp.
  ///
  /// In en, this message translates to:
  /// **'Invalid or expired code.'**
  String get wpErrOtp;

  /// No description provided for @wpErrSetPin.
  ///
  /// In en, this message translates to:
  /// **'The PIN could not be saved.'**
  String get wpErrSetPin;

  /// No description provided for @wpErrLogin.
  ///
  /// In en, this message translates to:
  /// **'Unable to sign in.'**
  String get wpErrLogin;

  /// No description provided for @wpErrSendCode.
  ///
  /// In en, this message translates to:
  /// **'The code could not be sent.'**
  String get wpErrSendCode;

  /// No description provided for @wpErrResetPin.
  ///
  /// In en, this message translates to:
  /// **'The PIN could not be reset.'**
  String get wpErrResetPin;

  /// No description provided for @wpErrChangePin.
  ///
  /// In en, this message translates to:
  /// **'The PIN could not be changed.'**
  String get wpErrChangePin;

  /// No description provided for @wpErrLogout.
  ///
  /// In en, this message translates to:
  /// **'Unable to sign out.'**
  String get wpErrLogout;

  /// No description provided for @wpErrClose.
  ///
  /// In en, this message translates to:
  /// **'The wallet cannot be closed.'**
  String get wpErrClose;

  /// No description provided for @wpErrCardTopup.
  ///
  /// In en, this message translates to:
  /// **'Card top-up failed.'**
  String get wpErrCardTopup;

  /// No description provided for @wpErrReference.
  ///
  /// In en, this message translates to:
  /// **'The reference could not be generated.'**
  String get wpErrReference;

  /// No description provided for @wpErrRecipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient not found.'**
  String get wpErrRecipient;

  /// No description provided for @wpErrNumberNotFound.
  ///
  /// In en, this message translates to:
  /// **'This number does not exist.'**
  String get wpErrNumberNotFound;

  /// No description provided for @wpErrSend.
  ///
  /// In en, this message translates to:
  /// **'The transfer failed.'**
  String get wpErrSend;

  /// No description provided for @wpErrTransferImpossible.
  ///
  /// In en, this message translates to:
  /// **'Transfer not possible.'**
  String get wpErrTransferImpossible;

  /// No description provided for @wpErrTransfer.
  ///
  /// In en, this message translates to:
  /// **'The bank transfer failed.'**
  String get wpErrTransfer;

  /// No description provided for @wpErrWithdrawCode.
  ///
  /// In en, this message translates to:
  /// **'The withdrawal code could not be generated.'**
  String get wpErrWithdrawCode;

  /// No description provided for @wpErrAddAccount.
  ///
  /// In en, this message translates to:
  /// **'The account could not be added.'**
  String get wpErrAddAccount;

  /// No description provided for @wpErrKyc.
  ///
  /// In en, this message translates to:
  /// **'Verification unavailable.'**
  String get wpErrKyc;

  /// No description provided for @wpErrStatus.
  ///
  /// In en, this message translates to:
  /// **'Status unavailable.'**
  String get wpErrStatus;

  /// No description provided for @wpErrUpgrade.
  ///
  /// In en, this message translates to:
  /// **'The upgrade failed.'**
  String get wpErrUpgrade;

  /// No description provided for @wpEnterAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter an amount.'**
  String get wpEnterAmount;

  /// No description provided for @wpMinAmount.
  ///
  /// In en, this message translates to:
  /// **'Minimum amount: {tpMad}.'**
  String wpMinAmount(String tpMad);

  /// No description provided for @wpLimitPerOpLevel.
  ///
  /// In en, this message translates to:
  /// **'Limit per transaction: {tpMad} (level {level}).'**
  String wpLimitPerOpLevel(String tpMad, String level);

  /// No description provided for @wpInsufficientBalance.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance: you have {tpMad}.'**
  String wpInsufficientBalance(String tpMad);

  /// No description provided for @wpOpResale.
  ///
  /// In en, this message translates to:
  /// **'Ticketplace resale'**
  String get wpOpResale;

  /// No description provided for @wpTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get wpTickets;

  /// No description provided for @wpTopup.
  ///
  /// In en, this message translates to:
  /// **'Top-up'**
  String get wpTopup;

  /// No description provided for @wpSend.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get wpSend;

  /// No description provided for @wpReceived.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get wpReceived;

  /// No description provided for @wpWithdrawToBank.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal to my bank'**
  String get wpWithdrawToBank;

  /// No description provided for @wpCashWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Cash withdrawal'**
  String get wpCashWithdrawal;

  /// No description provided for @wpMobileTopup.
  ///
  /// In en, this message translates to:
  /// **'Mobile top-up'**
  String get wpMobileTopup;

  /// No description provided for @wpWacTicketing.
  ///
  /// In en, this message translates to:
  /// **'WAC ticketing'**
  String get wpWacTicketing;

  /// No description provided for @wpWalletTopup.
  ///
  /// In en, this message translates to:
  /// **'Wallet top-up'**
  String get wpWalletTopup;

  /// No description provided for @wpBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'Bank transfer'**
  String get wpBankTransfer;

  /// No description provided for @wpAgentCode.
  ///
  /// In en, this message translates to:
  /// **'Agent code'**
  String get wpAgentCode;

  /// No description provided for @wpPending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get wpPending;

  /// No description provided for @wpFailed.
  ///
  /// In en, this message translates to:
  /// **'Failed'**
  String get wpFailed;

  /// No description provided for @wpResaleCredit.
  ///
  /// In en, this message translates to:
  /// **'Resale credit'**
  String get wpResaleCredit;

  /// No description provided for @wpTicketPayment.
  ///
  /// In en, this message translates to:
  /// **'Ticket payment'**
  String get wpTicketPayment;

  /// No description provided for @wpReception.
  ///
  /// In en, this message translates to:
  /// **'Received money'**
  String get wpReception;

  /// No description provided for @wpWithdrawal.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal'**
  String get wpWithdrawal;

  /// No description provided for @wpToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get wpToday;

  /// No description provided for @wpYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get wpYesterday;

  /// No description provided for @wpPinWrongLeft.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN. {left} attempt(s) left.'**
  String wpPinWrongLeft(String left);

  /// No description provided for @wpPinWrong.
  ///
  /// In en, this message translates to:
  /// **'Wrong PIN.'**
  String get wpPinWrong;

  /// No description provided for @wpLockedLong.
  ///
  /// In en, this message translates to:
  /// **'Your wallet is temporarily locked after several wrong codes. Reset your PIN.'**
  String get wpLockedLong;

  /// No description provided for @wpPinWillBeAsked.
  ///
  /// In en, this message translates to:
  /// **'You will be asked for your PIN.'**
  String get wpPinWillBeAsked;

  /// No description provided for @wpBackToWallet.
  ///
  /// In en, this message translates to:
  /// **'Back to Wallet'**
  String get wpBackToWallet;

  /// No description provided for @wpReceiptTitle.
  ///
  /// In en, this message translates to:
  /// **'Wydad Pay receipt'**
  String get wpReceiptTitle;

  /// No description provided for @wpShareReceipt.
  ///
  /// In en, this message translates to:
  /// **'Share with receiver'**
  String get wpShareReceipt;

  /// No description provided for @wpDownloadReceipt.
  ///
  /// In en, this message translates to:
  /// **'Download receipt'**
  String get wpDownloadReceipt;

  /// No description provided for @wpCodesMismatch.
  ///
  /// In en, this message translates to:
  /// **'The two codes do not match. Try again.'**
  String get wpCodesMismatch;

  /// No description provided for @wpPinReset.
  ///
  /// In en, this message translates to:
  /// **'PIN reset.'**
  String get wpPinReset;

  /// No description provided for @wpForgotPin.
  ///
  /// In en, this message translates to:
  /// **'Forgot PIN'**
  String get wpForgotPin;

  /// No description provided for @wpSmsCode.
  ///
  /// In en, this message translates to:
  /// **'Code received by SMS'**
  String get wpSmsCode;

  /// No description provided for @wpEnterCodeSentTo.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to {wpMaskPhone}.'**
  String wpEnterCodeSentTo(String wpMaskPhone);

  /// No description provided for @wpEnterCodeSentToPretty.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to {wpPrettyPhone}.'**
  String wpEnterCodeSentToPretty(String wpPrettyPhone);

  /// No description provided for @wpEnterSmsCode.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code received by SMS.'**
  String get wpEnterSmsCode;

  /// No description provided for @wpResendCode.
  ///
  /// In en, this message translates to:
  /// **'Resend code'**
  String get wpResendCode;

  /// No description provided for @wpContinue.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get wpContinue;

  /// No description provided for @wpNewCodeCaps.
  ///
  /// In en, this message translates to:
  /// **'NEW CODE'**
  String get wpNewCodeCaps;

  /// No description provided for @wpNewPin.
  ///
  /// In en, this message translates to:
  /// **'New PIN'**
  String get wpNewPin;

  /// No description provided for @wpConfirmCode.
  ///
  /// In en, this message translates to:
  /// **'Confirm the code'**
  String get wpConfirmCode;

  /// No description provided for @wpAvoidSimple.
  ///
  /// In en, this message translates to:
  /// **'Avoid simple sequences like 1234'**
  String get wpAvoidSimple;

  /// No description provided for @wpEnterAgain.
  ///
  /// In en, this message translates to:
  /// **'Enter it a second time'**
  String get wpEnterAgain;

  /// No description provided for @wpAvoidSame.
  ///
  /// In en, this message translates to:
  /// **'Avoid 4 identical digits (e.g. 1111).'**
  String get wpAvoidSame;

  /// No description provided for @wpAvoidSequence.
  ///
  /// In en, this message translates to:
  /// **'Avoid a sequence of digits (e.g. 1234).'**
  String get wpAvoidSequence;

  /// No description provided for @wpWelcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Wydad Pay'**
  String get wpWelcomeTitle;

  /// No description provided for @wpWelcomeText.
  ///
  /// In en, this message translates to:
  /// **'Pay for your tickets and the Store, receive money from your resales and send credit to your loved ones.'**
  String get wpWelcomeText;

  /// No description provided for @wpSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get wpSignIn;

  /// No description provided for @wpHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have a Wydad Pay account'**
  String get wpHaveAccount;

  /// No description provided for @wpCreateAccount.
  ///
  /// In en, this message translates to:
  /// **'Create an account'**
  String get wpCreateAccount;

  /// No description provided for @wpQuickSignup.
  ///
  /// In en, this message translates to:
  /// **'Quick and free sign-up in 1 minute'**
  String get wpQuickSignup;

  /// No description provided for @wpPerkPay.
  ///
  /// In en, this message translates to:
  /// **'One-tap payment, confirmed with your PIN.'**
  String get wpPerkPay;

  /// No description provided for @wpPerkResale.
  ///
  /// In en, this message translates to:
  /// **'Money from your Ticketplace resales goes to your balance.'**
  String get wpPerkResale;

  /// No description provided for @wpMobileNumber.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get wpMobileNumber;

  /// No description provided for @wpFirstName.
  ///
  /// In en, this message translates to:
  /// **'First name'**
  String get wpFirstName;

  /// No description provided for @wpLastName.
  ///
  /// In en, this message translates to:
  /// **'Last name'**
  String get wpLastName;

  /// No description provided for @wpCinNumber.
  ///
  /// In en, this message translates to:
  /// **'National ID number'**
  String get wpCinNumber;

  /// No description provided for @wpCreateMyWallet.
  ///
  /// In en, this message translates to:
  /// **'Create my Wydad Pay'**
  String get wpCreateMyWallet;

  /// No description provided for @wpStep1of4.
  ///
  /// In en, this message translates to:
  /// **'STEP 1 OF 4'**
  String get wpStep1of4;

  /// No description provided for @wpCreateYourWallet.
  ///
  /// In en, this message translates to:
  /// **'Create your wallet'**
  String get wpCreateYourWallet;

  /// No description provided for @wpFillDetails.
  ///
  /// In en, this message translates to:
  /// **'Enter your details to activate your account.'**
  String get wpFillDetails;

  /// No description provided for @wpCinHint.
  ///
  /// In en, this message translates to:
  /// **'E.g.: BK123456'**
  String get wpCinHint;

  /// No description provided for @wpPhoneIdNote.
  ///
  /// In en, this message translates to:
  /// **'This phone number becomes your wallet ID: your loved ones send you money to this number.'**
  String get wpPhoneIdNote;

  /// No description provided for @wpContinueSignup.
  ///
  /// In en, this message translates to:
  /// **'Continue sign-up'**
  String get wpContinueSignup;

  /// No description provided for @wpAlreadyRegistered.
  ///
  /// In en, this message translates to:
  /// **'Already registered? '**
  String get wpAlreadyRegistered;

  /// No description provided for @wpNewCodeSent.
  ///
  /// In en, this message translates to:
  /// **'A new code has been sent.'**
  String get wpNewCodeSent;

  /// No description provided for @wpStep2of4.
  ///
  /// In en, this message translates to:
  /// **'STEP 2 OF 4'**
  String get wpStep2of4;

  /// No description provided for @wpEditMyInfo.
  ///
  /// In en, this message translates to:
  /// **'Edit my details'**
  String get wpEditMyInfo;

  /// No description provided for @wpVerify.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get wpVerify;

  /// No description provided for @wpReady.
  ///
  /// In en, this message translates to:
  /// **'Your Wydad Pay is ready. Top it up to pay for your tickets.'**
  String get wpReady;

  /// No description provided for @wpLastStep.
  ///
  /// In en, this message translates to:
  /// **'LAST STEP'**
  String get wpLastStep;

  /// No description provided for @wpStepXof4.
  ///
  /// In en, this message translates to:
  /// **'STEP {confirm43} OF 4'**
  String wpStepXof4(String confirm43);

  /// No description provided for @wpCreatePin.
  ///
  /// In en, this message translates to:
  /// **'Create your PIN'**
  String get wpCreatePin;

  /// No description provided for @wpPinUsage.
  ///
  /// In en, this message translates to:
  /// **'It will be required to confirm your transactions'**
  String get wpPinUsage;

  /// No description provided for @wpConnectedTo.
  ///
  /// In en, this message translates to:
  /// **'Connected to wallet {wpMaskPhone}.'**
  String wpConnectedTo(String wpMaskPhone);

  /// No description provided for @wpLockedShort.
  ///
  /// In en, this message translates to:
  /// **'Wallet temporarily locked. Use “Forgot your PIN?”.'**
  String get wpLockedShort;

  /// No description provided for @wpVerificationCaps.
  ///
  /// In en, this message translates to:
  /// **'VERIFICATION'**
  String get wpVerificationCaps;

  /// No description provided for @wpYourPin.
  ///
  /// In en, this message translates to:
  /// **'Your PIN'**
  String get wpYourPin;

  /// No description provided for @wpEnterPinOf.
  ///
  /// In en, this message translates to:
  /// **'Enter the PIN of your Wydad Pay {wpMaskPhone}'**
  String wpEnterPinOf(String wpMaskPhone);

  /// No description provided for @wpLoginTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign in to your wallet'**
  String get wpLoginTitle;

  /// No description provided for @wpLoginSub.
  ///
  /// In en, this message translates to:
  /// **'Enter the phone number linked to your Wydad Pay.'**
  String get wpLoginSub;

  /// No description provided for @wpNoWalletYet.
  ///
  /// In en, this message translates to:
  /// **'No wallet yet? '**
  String get wpNoWalletYet;

  /// No description provided for @wpTopUp.
  ///
  /// In en, this message translates to:
  /// **'Top up'**
  String get wpTopUp;

  /// No description provided for @wpHowTopup.
  ///
  /// In en, this message translates to:
  /// **'How would you like to top up your Wydad Pay?'**
  String get wpHowTopup;

  /// No description provided for @wpBankCard.
  ///
  /// In en, this message translates to:
  /// **'Bank card'**
  String get wpBankCard;

  /// No description provided for @wpInstantCards.
  ///
  /// In en, this message translates to:
  /// **'Instant · Visa, Mastercard'**
  String get wpInstantCards;

  /// No description provided for @wpFromYourBank.
  ///
  /// In en, this message translates to:
  /// **'From your bank, to the wallet’s RIB'**
  String get wpFromYourBank;

  /// No description provided for @wpCashAtAgency.
  ///
  /// In en, this message translates to:
  /// **'Cash at an agency'**
  String get wpCashAtAgency;

  /// No description provided for @wpLimitAtLevel.
  ///
  /// In en, this message translates to:
  /// **'Limit per transaction: {tpMad} at level {level}.'**
  String wpLimitAtLevel(String tpMad, String level);

  /// No description provided for @wpAvailableBalanceX.
  ///
  /// In en, this message translates to:
  /// **'Available balance: {tpMad}'**
  String wpAvailableBalanceX(String tpMad);

  /// No description provided for @wpLimitPerOpLevel2.
  ///
  /// In en, this message translates to:
  /// **'Limit per transaction: {tpMad} (level {level})'**
  String wpLimitPerOpLevel2(String tpMad, String level);

  /// No description provided for @wpByCard.
  ///
  /// In en, this message translates to:
  /// **'By bank card'**
  String get wpByCard;

  /// No description provided for @wpAmountToTopup.
  ///
  /// In en, this message translates to:
  /// **'Amount to top up'**
  String get wpAmountToTopup;

  /// No description provided for @wpPayWith.
  ///
  /// In en, this message translates to:
  /// **'Pay with'**
  String get wpPayWith;

  /// No description provided for @wpCards3ds.
  ///
  /// In en, this message translates to:
  /// **'Visa, Mastercard · 3D Secure payment'**
  String get wpCards3ds;

  /// No description provided for @wpCardNextStep.
  ///
  /// In en, this message translates to:
  /// **'Enter your card or choose a saved card in the next step.'**
  String get wpCardNextStep;

  /// No description provided for @wpPaymentCancelled.
  ///
  /// In en, this message translates to:
  /// **'The payment was cancelled or declined by your bank.'**
  String get wpPaymentCancelled;

  /// No description provided for @wpCardEnding.
  ///
  /// In en, this message translates to:
  /// **'Card •••• {substring}'**
  String wpCardEnding(String substring);

  /// No description provided for @wpTopupDone.
  ///
  /// In en, this message translates to:
  /// **'Top-up complete'**
  String get wpTopupDone;

  /// No description provided for @wpNewBalanceX.
  ///
  /// In en, this message translates to:
  /// **'New balance: {tpMad}'**
  String wpNewBalanceX(String tpMad);

  /// No description provided for @wpDate.
  ///
  /// In en, this message translates to:
  /// **'Date'**
  String get wpDate;

  /// No description provided for @wpMethod.
  ///
  /// In en, this message translates to:
  /// **'Method'**
  String get wpMethod;

  /// No description provided for @wpReference.
  ///
  /// In en, this message translates to:
  /// **'Reference'**
  String get wpReference;

  /// No description provided for @wpFees.
  ///
  /// In en, this message translates to:
  /// **'Fees'**
  String get wpFees;

  /// No description provided for @wpTotalToTopup.
  ///
  /// In en, this message translates to:
  /// **'Total to top up'**
  String get wpTotalToTopup;

  /// No description provided for @wpMyCards.
  ///
  /// In en, this message translates to:
  /// **'My cards'**
  String get wpMyCards;

  /// No description provided for @wpExpiresOn.
  ///
  /// In en, this message translates to:
  /// **'Expires {ccardExpiryDate}'**
  String wpExpiresOn(String ccardExpiryDate);

  /// No description provided for @wpNewCard.
  ///
  /// In en, this message translates to:
  /// **'New card'**
  String get wpNewCard;

  /// No description provided for @wpEnterAnotherCard.
  ///
  /// In en, this message translates to:
  /// **'Enter another card'**
  String get wpEnterAnotherCard;

  /// No description provided for @wpCardNumber.
  ///
  /// In en, this message translates to:
  /// **'Card number'**
  String get wpCardNumber;

  /// No description provided for @wpExpiry.
  ///
  /// In en, this message translates to:
  /// **'Expiry'**
  String get wpExpiry;

  /// No description provided for @wpSecure3ds.
  ///
  /// In en, this message translates to:
  /// **'3D Secure payment · Visa · Mastercard'**
  String get wpSecure3ds;

  /// No description provided for @wpConfirmTopup.
  ///
  /// In en, this message translates to:
  /// **'Confirm and top up'**
  String get wpConfirmTopup;

  /// No description provided for @wpEditAmount.
  ///
  /// In en, this message translates to:
  /// **'Change amount'**
  String get wpEditAmount;

  /// No description provided for @wpPartnerInstitution.
  ///
  /// In en, this message translates to:
  /// **'Partner payment institution'**
  String get wpPartnerInstitution;

  /// No description provided for @wpByBankTransfer.
  ///
  /// In en, this message translates to:
  /// **'By bank transfer'**
  String get wpByBankTransfer;

  /// No description provided for @wpRibTopupText.
  ///
  /// In en, this message translates to:
  /// **'Make a transfer from your bank to your wallet’s RIB. Your balance is credited on receipt.'**
  String get wpRibTopupText;

  /// No description provided for @wpDelayByBank.
  ///
  /// In en, this message translates to:
  /// **'Processing time depends on your bank.'**
  String get wpDelayByBank;

  /// No description provided for @wpTransferOwnName.
  ///
  /// In en, this message translates to:
  /// **'The transfer must come from an account in your name.'**
  String get wpTransferOwnName;

  /// No description provided for @wpNotifiedCredited.
  ///
  /// In en, this message translates to:
  /// **'You are notified as soon as the amount is credited.'**
  String get wpNotifiedCredited;

  /// No description provided for @wpMyWalletRibCaps.
  ///
  /// In en, this message translates to:
  /// **'MY WALLET RIB'**
  String get wpMyWalletRibCaps;

  /// No description provided for @wpRibPending.
  ///
  /// In en, this message translates to:
  /// **'RIB being assigned'**
  String get wpRibPending;

  /// No description provided for @wpRibCopied.
  ///
  /// In en, this message translates to:
  /// **'RIB copied'**
  String get wpRibCopied;

  /// No description provided for @wpRibShare.
  ///
  /// In en, this message translates to:
  /// **'My Wydad Pay RIB ({fullName}): {wpPrettyRib}'**
  String wpRibShare(String fullName, String wpPrettyRib);

  /// No description provided for @wpPaymentRefCaps.
  ///
  /// In en, this message translates to:
  /// **'PAYMENT REFERENCE'**
  String get wpPaymentRefCaps;

  /// No description provided for @wpShowRefPay.
  ///
  /// In en, this message translates to:
  /// **'Show this reference at an agency and pay '**
  String get wpShowRefPay;

  /// No description provided for @wpInCash.
  ///
  /// In en, this message translates to:
  /// **' in cash.'**
  String get wpInCash;

  /// No description provided for @wpValidUntil.
  ///
  /// In en, this message translates to:
  /// **'Valid until'**
  String get wpValidUntil;

  /// No description provided for @wpAcceptedAgencies.
  ///
  /// In en, this message translates to:
  /// **'Accepted agencies'**
  String get wpAcceptedAgencies;

  /// No description provided for @wpAmountToPay.
  ///
  /// In en, this message translates to:
  /// **'Amount to pay'**
  String get wpAmountToPay;

  /// No description provided for @wpCreditedOnAgencyPay.
  ///
  /// In en, this message translates to:
  /// **'Your balance is credited as soon as you pay at the agency. You will receive a notification.'**
  String get wpCreditedOnAgencyPay;

  /// No description provided for @wpAmountToDeposit.
  ///
  /// In en, this message translates to:
  /// **'Amount to deposit'**
  String get wpAmountToDeposit;

  /// No description provided for @wpDepositAtAgency.
  ///
  /// In en, this message translates to:
  /// **'Deposit this amount in cash at an agency '**
  String get wpDepositAtAgency;

  /// No description provided for @wpWithRefYouGet.
  ///
  /// In en, this message translates to:
  /// **', with the reference you will receive.'**
  String get wpWithRefYouGet;

  /// No description provided for @wpGetMyReference.
  ///
  /// In en, this message translates to:
  /// **'Get my reference'**
  String get wpGetMyReference;

  /// No description provided for @wpOr.
  ///
  /// In en, this message translates to:
  /// **' or '**
  String get wpOr;

  /// No description provided for @wpRefCopied.
  ///
  /// In en, this message translates to:
  /// **'Reference copied'**
  String get wpRefCopied;

  /// No description provided for @wpTransferVerb.
  ///
  /// In en, this message translates to:
  /// **'Transfer'**
  String get wpTransferVerb;

  /// No description provided for @wpWhoSendMoney.
  ///
  /// In en, this message translates to:
  /// **'Who do you want to send money to?'**
  String get wpWhoSendMoney;

  /// No description provided for @wpByPhone.
  ///
  /// In en, this message translates to:
  /// **'By phone number'**
  String get wpByPhone;

  /// No description provided for @wpInstantToWallet.
  ///
  /// In en, this message translates to:
  /// **'Instant, to another Wydad Pay'**
  String get wpInstantToWallet;

  /// No description provided for @wpByRib.
  ///
  /// In en, this message translates to:
  /// **'By RIB'**
  String get wpByRib;

  /// No description provided for @wpTransferToBankAccount.
  ///
  /// In en, this message translates to:
  /// **'Transfer to a bank account'**
  String get wpTransferToBankAccount;

  /// No description provided for @wpSendCredit.
  ///
  /// In en, this message translates to:
  /// **'Send credit'**
  String get wpSendCredit;

  /// No description provided for @wpSendToWhom.
  ///
  /// In en, this message translates to:
  /// **'Send to whom?'**
  String get wpSendToWhom;

  /// No description provided for @wpRecipientActive.
  ///
  /// In en, this message translates to:
  /// **'The recipient must have an active Wydad Pay.'**
  String get wpRecipientActive;

  /// No description provided for @wpRecent.
  ///
  /// In en, this message translates to:
  /// **'Recent'**
  String get wpRecent;

  /// No description provided for @wpConfirmSend.
  ///
  /// In en, this message translates to:
  /// **'Confirm transfer'**
  String get wpConfirmSend;

  /// No description provided for @wpYouSend.
  ///
  /// In en, this message translates to:
  /// **'You are sending'**
  String get wpYouSend;

  /// No description provided for @wpSendWarn.
  ///
  /// In en, this message translates to:
  /// **'A confirmed transfer cannot be cancelled. Check the recipient carefully.'**
  String get wpSendWarn;

  /// No description provided for @wpRecipient.
  ///
  /// In en, this message translates to:
  /// **'Recipient'**
  String get wpRecipient;

  /// No description provided for @wpPhone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get wpPhone;

  /// No description provided for @wpMessage.
  ///
  /// In en, this message translates to:
  /// **'Message'**
  String get wpMessage;

  /// No description provided for @wpFree.
  ///
  /// In en, this message translates to:
  /// **'Free'**
  String get wpFree;

  /// No description provided for @wpBalanceAfterSend.
  ///
  /// In en, this message translates to:
  /// **'Balance after transfer'**
  String get wpBalanceAfterSend;

  /// No description provided for @wpCreditSent.
  ///
  /// In en, this message translates to:
  /// **'Credit sent'**
  String get wpCreditSent;

  /// No description provided for @wpNewBalance.
  ///
  /// In en, this message translates to:
  /// **'New balance'**
  String get wpNewBalance;

  /// No description provided for @wpNewRecipient.
  ///
  /// In en, this message translates to:
  /// **'New recipient'**
  String get wpNewRecipient;

  /// No description provided for @wpAmountToSend.
  ///
  /// In en, this message translates to:
  /// **'Amount to send'**
  String get wpAmountToSend;

  /// No description provided for @wpMessageOptional.
  ///
  /// In en, this message translates to:
  /// **'Message (optional)'**
  String get wpMessageOptional;

  /// No description provided for @wpMessageHint.
  ///
  /// In en, this message translates to:
  /// **'E.g.: your seat for Saturday'**
  String get wpMessageHint;

  /// No description provided for @wpConfirmTransfer.
  ///
  /// In en, this message translates to:
  /// **'Confirm bank transfer'**
  String get wpConfirmTransfer;

  /// No description provided for @wpYouTransfer.
  ///
  /// In en, this message translates to:
  /// **'You are transferring'**
  String get wpYouTransfer;

  /// No description provided for @wpTransferWarn.
  ///
  /// In en, this message translates to:
  /// **'Check the name and RIB carefully: a confirmed transfer cannot be cancelled.'**
  String get wpTransferWarn;

  /// No description provided for @wpBeneficiary.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary'**
  String get wpBeneficiary;

  /// No description provided for @wpEstimatedReceipt.
  ///
  /// In en, this message translates to:
  /// **'Estimated arrival'**
  String get wpEstimatedReceipt;

  /// No description provided for @wpDependsOnBank.
  ///
  /// In en, this message translates to:
  /// **'Depends on the bank'**
  String get wpDependsOnBank;

  /// No description provided for @wpBalanceAfterTransfer.
  ///
  /// In en, this message translates to:
  /// **'Balance after transfer'**
  String get wpBalanceAfterTransfer;

  /// No description provided for @wpTransferSent.
  ///
  /// In en, this message translates to:
  /// **'Transfer sent'**
  String get wpTransferSent;

  /// No description provided for @wpStatus.
  ///
  /// In en, this message translates to:
  /// **'Status'**
  String get wpStatus;

  /// No description provided for @wpProcessing.
  ///
  /// In en, this message translates to:
  /// **'Processing'**
  String get wpProcessing;

  /// No description provided for @wpRibTransferTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer by RIB'**
  String get wpRibTransferTitle;

  /// No description provided for @wpBeneficiaryName.
  ///
  /// In en, this message translates to:
  /// **'Beneficiary name'**
  String get wpBeneficiaryName;

  /// No description provided for @wpFullNameHint.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get wpFullNameHint;

  /// No description provided for @wpRib24.
  ///
  /// In en, this message translates to:
  /// **'RIB (24 digits)'**
  String get wpRib24;

  /// No description provided for @wpDigitsOf24.
  ///
  /// In en, this message translates to:
  /// **'{n} digit(s) out of 24'**
  String wpDigitsOf24(String n);

  /// No description provided for @wpDigitsOf24b.
  ///
  /// In en, this message translates to:
  /// **'{length} digit(s) out of 24'**
  String wpDigitsOf24b(String length);

  /// No description provided for @wpEnter24Digits.
  ///
  /// In en, this message translates to:
  /// **'Enter the 24 digits of the RIB.'**
  String get wpEnter24Digits;

  /// No description provided for @wpAmountToTransfer.
  ///
  /// In en, this message translates to:
  /// **'Amount to transfer'**
  String get wpAmountToTransfer;

  /// No description provided for @wpReviewTransfer.
  ///
  /// In en, this message translates to:
  /// **'Review transfer'**
  String get wpReviewTransfer;

  /// No description provided for @wpWithdrawVerb.
  ///
  /// In en, this message translates to:
  /// **'Withdraw'**
  String get wpWithdrawVerb;

  /// No description provided for @wpAvailableBalanceColon.
  ///
  /// In en, this message translates to:
  /// **'Available balance: '**
  String get wpAvailableBalanceColon;

  /// No description provided for @wpToMyBankAccount.
  ///
  /// In en, this message translates to:
  /// **'To my bank account'**
  String get wpToMyBankAccount;

  /// No description provided for @wpTransferToOwnAccount.
  ///
  /// In en, this message translates to:
  /// **'Transfer to an account in your name'**
  String get wpTransferToOwnAccount;

  /// No description provided for @wpCashAtAgent.
  ///
  /// In en, this message translates to:
  /// **'Cash at an agent'**
  String get wpCashAtAgent;

  /// No description provided for @wpAddOwnAccount.
  ///
  /// In en, this message translates to:
  /// **'Add an account in my name'**
  String get wpAddOwnAccount;

  /// No description provided for @wpAccountHolder.
  ///
  /// In en, this message translates to:
  /// **'Account holder'**
  String get wpAccountHolder;

  /// No description provided for @wpSaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Save account'**
  String get wpSaveAccount;

  /// No description provided for @wpConfirmWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Confirm withdrawal'**
  String get wpConfirmWithdraw;

  /// No description provided for @wpYouWithdraw.
  ///
  /// In en, this message translates to:
  /// **'You are withdrawing'**
  String get wpYouWithdraw;

  /// No description provided for @wpWithdrawX.
  ///
  /// In en, this message translates to:
  /// **'Withdraw {tpMad}'**
  String wpWithdrawX(String tpMad);

  /// No description provided for @wpTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get wpTo;

  /// No description provided for @wpDependsOnYourBank.
  ///
  /// In en, this message translates to:
  /// **'Depends on your bank'**
  String get wpDependsOnYourBank;

  /// No description provided for @wpBalanceAfterWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Balance after withdrawal'**
  String get wpBalanceAfterWithdraw;

  /// No description provided for @wpWithdrawRequested.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal requested'**
  String get wpWithdrawRequested;

  /// No description provided for @wpToYourBankAccount.
  ///
  /// In en, this message translates to:
  /// **'to your bank account'**
  String get wpToYourBankAccount;

  /// No description provided for @wpDestinationAccount.
  ///
  /// In en, this message translates to:
  /// **'Destination account'**
  String get wpDestinationAccount;

  /// No description provided for @wpDefaultCaps.
  ///
  /// In en, this message translates to:
  /// **'DEFAULT'**
  String get wpDefaultCaps;

  /// No description provided for @wpAddMyBankAccount.
  ///
  /// In en, this message translates to:
  /// **'Add my bank account'**
  String get wpAddMyBankAccount;

  /// No description provided for @wpAddAnotherOwnAccount.
  ///
  /// In en, this message translates to:
  /// **'Add another account in my name'**
  String get wpAddAnotherOwnAccount;

  /// No description provided for @wpAmountToWithdraw.
  ///
  /// In en, this message translates to:
  /// **'Amount to withdraw'**
  String get wpAmountToWithdraw;

  /// No description provided for @wpGetMyCode.
  ///
  /// In en, this message translates to:
  /// **'Get my code'**
  String get wpGetMyCode;

  /// No description provided for @wpAgencies.
  ///
  /// In en, this message translates to:
  /// **'Agencies'**
  String get wpAgencies;

  /// No description provided for @wpCodeValidity.
  ///
  /// In en, this message translates to:
  /// **'Code validity'**
  String get wpCodeValidity;

  /// No description provided for @wpWithdrawCodeCaps.
  ///
  /// In en, this message translates to:
  /// **'WITHDRAWAL CODE'**
  String get wpWithdrawCodeCaps;

  /// No description provided for @wpShowCodeCin.
  ///
  /// In en, this message translates to:
  /// **'Show this code and your national ID at the counter to collect '**
  String get wpShowCodeCin;

  /// No description provided for @wpAmountBlocked.
  ///
  /// In en, this message translates to:
  /// **'Amount on hold'**
  String get wpAmountBlocked;

  /// No description provided for @wpBlockedNote.
  ///
  /// In en, this message translates to:
  /// **'The amount is held on your balance. If not withdrawn before expiry, it is returned to you.'**
  String get wpBlockedNote;

  /// No description provided for @wpWithdrawAtAgency.
  ///
  /// In en, this message translates to:
  /// **'Withdraw your cash at an agency '**
  String get wpWithdrawAtAgency;

  /// No description provided for @wpWithCodeYouGet.
  ///
  /// In en, this message translates to:
  /// **', with the code you will receive.'**
  String get wpWithCodeYouGet;

  /// No description provided for @wpGetWithdrawCode.
  ///
  /// In en, this message translates to:
  /// **'Get my withdrawal code'**
  String get wpGetWithdrawCode;

  /// No description provided for @wpCard.
  ///
  /// In en, this message translates to:
  /// **'Card'**
  String get wpCard;

  /// No description provided for @wpMyAccount.
  ///
  /// In en, this message translates to:
  /// **'My account'**
  String get wpMyAccount;

  /// No description provided for @wpCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get wpCompleted;

  /// No description provided for @wpSwitchWalletQ.
  ///
  /// In en, this message translates to:
  /// **'Switch wallet?'**
  String get wpSwitchWalletQ;

  /// No description provided for @wpSwitchText1.
  ///
  /// In en, this message translates to:
  /// **'You will be signed out of wallet '**
  String get wpSwitchText1;

  /// No description provided for @wpSwitchText2.
  ///
  /// In en, this message translates to:
  /// **'. You can then sign in to another account with its number and PIN.'**
  String get wpSwitchText2;

  /// No description provided for @wpSignOutAndSwitch.
  ///
  /// In en, this message translates to:
  /// **'Sign out and switch'**
  String get wpSignOutAndSwitch;

  /// No description provided for @wpCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get wpCancel;

  /// No description provided for @wpCloseWalletQ.
  ///
  /// In en, this message translates to:
  /// **'Close my wallet?'**
  String get wpCloseWalletQ;

  /// No description provided for @wpWithdrawFirst.
  ///
  /// In en, this message translates to:
  /// **'First withdraw your balance ('**
  String get wpWithdrawFirst;

  /// No description provided for @wpCloseFinal.
  ///
  /// In en, this message translates to:
  /// **'Closing is permanent: your account and payment services will be deactivated.'**
  String get wpCloseFinal;

  /// No description provided for @wpWithdrawMyBalance.
  ///
  /// In en, this message translates to:
  /// **'Withdraw my balance'**
  String get wpWithdrawMyBalance;

  /// No description provided for @wpClosePermanently.
  ///
  /// In en, this message translates to:
  /// **'Close permanently'**
  String get wpClosePermanently;

  /// No description provided for @wpAccountManagement.
  ///
  /// In en, this message translates to:
  /// **'Account management'**
  String get wpAccountManagement;

  /// No description provided for @wpMyWydadPay.
  ///
  /// In en, this message translates to:
  /// **'My Wydad Pay'**
  String get wpMyWydadPay;

  /// No description provided for @wpMyInfo.
  ///
  /// In en, this message translates to:
  /// **'My details'**
  String get wpMyInfo;

  /// No description provided for @wpInfoFromCreation.
  ///
  /// In en, this message translates to:
  /// **'Provided when the wallet was created.'**
  String get wpInfoFromCreation;

  /// No description provided for @wpLimitUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Limit upgrade'**
  String get wpLimitUpgrade;

  /// No description provided for @wpLimitUpgradeText.
  ///
  /// In en, this message translates to:
  /// **'Go from 1,000 MAD to 4,000 MAD or 20,000 MAD with biometric identity verification.'**
  String get wpLimitUpgradeText;

  /// No description provided for @wpUpgradeVerb.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get wpUpgradeVerb;

  /// No description provided for @wpLevelReviewCaps.
  ///
  /// In en, this message translates to:
  /// **'LEVEL {level} · UNDER REVIEW'**
  String wpLevelReviewCaps(String level);

  /// No description provided for @wpLevelCaps.
  ///
  /// In en, this message translates to:
  /// **'LEVEL {level}'**
  String wpLevelCaps(String level);

  /// No description provided for @wpSecretPin.
  ///
  /// In en, this message translates to:
  /// **'Secret PIN'**
  String get wpSecretPin;

  /// No description provided for @wpChangePinText.
  ///
  /// In en, this message translates to:
  /// **'Change your 4-digit PIN, used to secure and confirm your transactions.'**
  String get wpChangePinText;

  /// No description provided for @wpChangePinBtn.
  ///
  /// In en, this message translates to:
  /// **'Change PIN'**
  String get wpChangePinBtn;

  /// No description provided for @wpPinChanged.
  ///
  /// In en, this message translates to:
  /// **'Your PIN has been changed.'**
  String get wpPinChanged;

  /// No description provided for @wpSavedCards.
  ///
  /// In en, this message translates to:
  /// **'Saved cards'**
  String get wpSavedCards;

  /// No description provided for @wpSavedCardsText.
  ///
  /// In en, this message translates to:
  /// **'View and delete the bank cards saved for your top-ups.'**
  String get wpSavedCardsText;

  /// No description provided for @wpManageCards.
  ///
  /// In en, this message translates to:
  /// **'Manage my cards'**
  String get wpManageCards;

  /// No description provided for @wpSwitchWallet.
  ///
  /// In en, this message translates to:
  /// **'Switch wallet'**
  String get wpSwitchWallet;

  /// No description provided for @wpSwitchWalletText.
  ///
  /// In en, this message translates to:
  /// **'Sign out of this wallet to sign in to another Wydad Pay account.'**
  String get wpSwitchWalletText;

  /// No description provided for @wpWalletClosure.
  ///
  /// In en, this message translates to:
  /// **'Wallet closure'**
  String get wpWalletClosure;

  /// No description provided for @wpWalletClosureText.
  ///
  /// In en, this message translates to:
  /// **'Permanently close your Wydad Pay account. Your balance must be withdrawn first.'**
  String get wpWalletClosureText;

  /// No description provided for @wpCloseMyWallet.
  ///
  /// In en, this message translates to:
  /// **'Close my wallet'**
  String get wpCloseMyWallet;

  /// No description provided for @wpLevel1Req.
  ///
  /// In en, this message translates to:
  /// **'Phone number and national ID'**
  String get wpLevel1Req;

  /// No description provided for @wpLevel2Req.
  ///
  /// In en, this message translates to:
  /// **'Biometric verification: ID + selfie'**
  String get wpLevel2Req;

  /// No description provided for @wpLevel3Req.
  ///
  /// In en, this message translates to:
  /// **'Full biometric verification'**
  String get wpLevel3Req;

  /// No description provided for @wpKycLinkMissing.
  ///
  /// In en, this message translates to:
  /// **'The verification link was not received. Try again.'**
  String get wpKycLinkMissing;

  /// No description provided for @wpNowLevel.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! You are now at level {target}.'**
  String wpNowLevel(String target);

  /// No description provided for @wpKycSent.
  ///
  /// In en, this message translates to:
  /// **'Verification sent. We will notify you as soon as it is approved.'**
  String get wpKycSent;

  /// No description provided for @wpUpgrade.
  ///
  /// In en, this message translates to:
  /// **'Upgrade'**
  String get wpUpgrade;

  /// No description provided for @wpRaiseLimit.
  ///
  /// In en, this message translates to:
  /// **'Raise your limit'**
  String get wpRaiseLimit;

  /// No description provided for @wpLimitByLevel.
  ///
  /// In en, this message translates to:
  /// **'Limit per transaction based on your identity verification level.'**
  String get wpLimitByLevel;

  /// No description provided for @wpCurrent.
  ///
  /// In en, this message translates to:
  /// **'Current'**
  String get wpCurrent;

  /// No description provided for @wpPerOperation.
  ///
  /// In en, this message translates to:
  /// **'per transaction'**
  String get wpPerOperation;

  /// No description provided for @wpDocsEncrypted.
  ///
  /// In en, this message translates to:
  /// **'Your documents are encrypted and used only to verify your identity.'**
  String get wpDocsEncrypted;

  /// No description provided for @wpMaxLevel.
  ///
  /// In en, this message translates to:
  /// **'Maximum level reached'**
  String get wpMaxLevel;

  /// No description provided for @wpVerificationPending.
  ///
  /// In en, this message translates to:
  /// **'Verification in progress'**
  String get wpVerificationPending;

  /// No description provided for @wpGoToLevel.
  ///
  /// In en, this message translates to:
  /// **'Go to level {level1}'**
  String wpGoToLevel(String level1);

  /// No description provided for @wpIdVerification.
  ///
  /// In en, this message translates to:
  /// **'Identity verification'**
  String get wpIdVerification;

  /// No description provided for @wpKycDone.
  ///
  /// In en, this message translates to:
  /// **'I have finished the verification'**
  String get wpKycDone;

  /// No description provided for @wpPinDifferent.
  ///
  /// In en, this message translates to:
  /// **'Choose a code different from the current one.'**
  String get wpPinDifferent;

  /// No description provided for @wpLockedTooMany.
  ///
  /// In en, this message translates to:
  /// **'Wallet locked after too many attempts. Reset your PIN.'**
  String get wpLockedTooMany;

  /// No description provided for @wpCurrentPinWrong.
  ///
  /// In en, this message translates to:
  /// **'Current PIN is wrong. {remainingAttempts} attempt(s) left.'**
  String wpCurrentPinWrong(String remainingAttempts);

  /// No description provided for @wpEnter4DigitPin.
  ///
  /// In en, this message translates to:
  /// **'Enter your 4-digit PIN'**
  String get wpEnter4DigitPin;

  /// No description provided for @wpCurrentPin.
  ///
  /// In en, this message translates to:
  /// **'Current PIN'**
  String get wpCurrentPin;

  /// No description provided for @wpChangeMyPin.
  ///
  /// In en, this message translates to:
  /// **'Change my PIN'**
  String get wpChangeMyPin;

  /// No description provided for @wpStepXof3.
  ///
  /// In en, this message translates to:
  /// **'STEP {step} OF 3'**
  String wpStepXof3(String step);

  /// No description provided for @wpDeleteCardQ.
  ///
  /// In en, this message translates to:
  /// **'Delete this card?'**
  String get wpDeleteCardQ;

  /// No description provided for @wpCardWillBeRemoved.
  ///
  /// In en, this message translates to:
  /// **'{cardschemeCarte} {cardmaskedPan} will no longer be offered for your top-ups.'**
  String wpCardWillBeRemoved(String cardschemeCarte, String cardmaskedPan);

  /// No description provided for @wpCardWillBeRemoved2.
  ///
  /// In en, this message translates to:
  /// **'{cardscheme} {cardmaskedPan} will no longer be offered for your top-ups.'**
  String wpCardWillBeRemoved2(String cardscheme, String cardmaskedPan);

  /// No description provided for @wpDeleteCard.
  ///
  /// In en, this message translates to:
  /// **'Delete card'**
  String get wpDeleteCard;

  /// No description provided for @wpCardDeleted.
  ///
  /// In en, this message translates to:
  /// **'Card deleted.'**
  String get wpCardDeleted;

  /// No description provided for @wpSavedCardsSub.
  ///
  /// In en, this message translates to:
  /// **'Bank cards saved for your top-ups.'**
  String get wpSavedCardsSub;

  /// No description provided for @wpNoSavedCard.
  ///
  /// In en, this message translates to:
  /// **'No saved card'**
  String get wpNoSavedCard;

  /// No description provided for @wpEnterCardNextTopup.
  ///
  /// In en, this message translates to:
  /// **'You will enter your card at your next top-up.'**
  String get wpEnterCardNextTopup;

  /// No description provided for @wpExpiresOn2.
  ///
  /// In en, this message translates to:
  /// **'Expires {cardcardExpiryDate}'**
  String wpExpiresOn2(String cardcardExpiryDate);

  /// No description provided for @wpDelete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get wpDelete;

  /// No description provided for @wpCardNotStored.
  ///
  /// In en, this message translates to:
  /// **'The full card number is never stored in the app.'**
  String get wpCardNotStored;

  /// No description provided for @wpChoosePinToFinish.
  ///
  /// In en, this message translates to:
  /// **'Choose your PIN to finish activation.'**
  String get wpChoosePinToFinish;

  /// No description provided for @wpLatestOpsCaps.
  ///
  /// In en, this message translates to:
  /// **'LATEST TRANSACTIONS'**
  String get wpLatestOpsCaps;

  /// No description provided for @wpSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all ›'**
  String get wpSeeAll;

  /// No description provided for @wpNoOperation.
  ///
  /// In en, this message translates to:
  /// **'No transactions'**
  String get wpNoOperation;

  /// No description provided for @wpTopupToStart.
  ///
  /// In en, this message translates to:
  /// **'Top up your wallet to get started.'**
  String get wpTopupToStart;

  /// No description provided for @wpAvailableBalanceCaps.
  ///
  /// In en, this message translates to:
  /// **'AVAILABLE BALANCE'**
  String get wpAvailableBalanceCaps;

  /// No description provided for @wpLevelLimit.
  ///
  /// In en, this message translates to:
  /// **'Level {level} · limit {tpMad} ›'**
  String wpLevelLimit(String level, String tpMad);

  /// No description provided for @wpMore.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get wpMore;

  /// No description provided for @wpTopups.
  ///
  /// In en, this message translates to:
  /// **'Top-ups'**
  String get wpTopups;

  /// No description provided for @wpSends.
  ///
  /// In en, this message translates to:
  /// **'Sent'**
  String get wpSends;

  /// No description provided for @wpReceivedPl.
  ///
  /// In en, this message translates to:
  /// **'Received'**
  String get wpReceivedPl;

  /// No description provided for @wpWithdrawals.
  ///
  /// In en, this message translates to:
  /// **'Withdrawals'**
  String get wpWithdrawals;

  /// No description provided for @wpHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get wpHistory;

  /// No description provided for @wpTotalInCaps.
  ///
  /// In en, this message translates to:
  /// **'TOTAL IN'**
  String get wpTotalInCaps;

  /// No description provided for @wpTotalOutCaps.
  ///
  /// In en, this message translates to:
  /// **'TOTAL OUT'**
  String get wpTotalOutCaps;

  /// No description provided for @wpNoOpOfType.
  ///
  /// In en, this message translates to:
  /// **'No transactions of this type yet.'**
  String get wpNoOpOfType;

  /// No description provided for @wpLabel.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get wpLabel;

  /// No description provided for @wpDetail.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get wpDetail;

  /// No description provided for @wpResaleNote.
  ///
  /// In en, this message translates to:
  /// **'Sale price minus resale fees (5%). Details are in “My listings” in the Ticketplace.'**
  String get wpResaleNote;

  /// No description provided for @wpTicketsNote.
  ///
  /// In en, this message translates to:
  /// **'Your tickets are in the match’s “My tickets”, from Events.'**
  String get wpTicketsNote;

  /// No description provided for @wpReportProblem.
  ///
  /// In en, this message translates to:
  /// **'Report a problem'**
  String get wpReportProblem;

  /// No description provided for @wpComplaintBody.
  ///
  /// In en, this message translates to:
  /// **'Wydad Pay complaint\n{receipt}'**
  String wpComplaintBody(String receipt);

  /// No description provided for @wpComplaint.
  ///
  /// In en, this message translates to:
  /// **'Wydad Pay complaint'**
  String get wpComplaint;

  /// No description provided for @wpTransferInitiated.
  ///
  /// In en, this message translates to:
  /// **'Transfer initiated'**
  String get wpTransferInitiated;

  /// No description provided for @wpBankProcessing.
  ///
  /// In en, this message translates to:
  /// **'Being processed by the bank'**
  String get wpBankProcessing;

  /// No description provided for @wpReceivedOnAccount.
  ///
  /// In en, this message translates to:
  /// **'Received in your account'**
  String get wpReceivedOnAccount;

  /// No description provided for @wpCardTransferCash.
  ///
  /// In en, this message translates to:
  /// **'Card, transfer or cash'**
  String get wpCardTransferCash;

  /// No description provided for @wpToNumberOrRib.
  ///
  /// In en, this message translates to:
  /// **'To a number or a RIB'**
  String get wpToNumberOrRib;

  /// No description provided for @wpToBankOrAgent.
  ///
  /// In en, this message translates to:
  /// **'To my bank or at an agent'**
  String get wpToBankOrAgent;

  /// No description provided for @wpReceive.
  ///
  /// In en, this message translates to:
  /// **'Receive'**
  String get wpReceive;

  /// No description provided for @wpByPhoneOrRib.
  ///
  /// In en, this message translates to:
  /// **'By phone number or RIB'**
  String get wpByPhoneOrRib;

  /// No description provided for @wpAllYourOps.
  ///
  /// In en, this message translates to:
  /// **'All your transactions'**
  String get wpAllYourOps;

  /// No description provided for @wpLevelPinInfo.
  ///
  /// In en, this message translates to:
  /// **'Level, PIN, details'**
  String get wpLevelPinInfo;

  /// No description provided for @wpPayBill.
  ///
  /// In en, this message translates to:
  /// **'Pay a bill'**
  String get wpPayBill;

  /// No description provided for @wpPayMerchant.
  ///
  /// In en, this message translates to:
  /// **'Pay a merchant'**
  String get wpPayMerchant;

  /// No description provided for @wpGiftCards.
  ///
  /// In en, this message translates to:
  /// **'Gift cards'**
  String get wpGiftCards;

  /// No description provided for @wpAllServices.
  ///
  /// In en, this message translates to:
  /// **'All services'**
  String get wpAllServices;

  /// No description provided for @wpReceivePayment.
  ///
  /// In en, this message translates to:
  /// **'Receive a payment'**
  String get wpReceivePayment;

  /// No description provided for @wpSoonCaps.
  ///
  /// In en, this message translates to:
  /// **'COMING SOON'**
  String get wpSoonCaps;

  /// No description provided for @wpSoonAvailable.
  ///
  /// In en, this message translates to:
  /// **'{s1}: coming soon to your Wallet.'**
  String wpSoonAvailable(String s1);

  /// No description provided for @wpReceiveText.
  ///
  /// In en, this message translates to:
  /// **'To get paid, give your loved ones the phone number linked to your wallet or its RIB.'**
  String get wpReceiveText;

  /// No description provided for @wpMyNumber.
  ///
  /// In en, this message translates to:
  /// **'My number'**
  String get wpMyNumber;

  /// No description provided for @wpMyRib.
  ///
  /// In en, this message translates to:
  /// **'My RIB'**
  String get wpMyRib;

  /// No description provided for @wpMyWalletNumberCaps.
  ///
  /// In en, this message translates to:
  /// **'MY WALLET NUMBER'**
  String get wpMyWalletNumberCaps;

  /// No description provided for @wpNumberCopied.
  ///
  /// In en, this message translates to:
  /// **'Number copied'**
  String get wpNumberCopied;

  /// No description provided for @wpSendMeMoney.
  ///
  /// In en, this message translates to:
  /// **'Send me money on my Wydad Pay: {wpPrettyPhone}'**
  String wpSendMeMoney(String wpPrettyPhone);

  /// No description provided for @wpReceivePhoneNote.
  ///
  /// In en, this message translates to:
  /// **'Instant from another Wydad Pay: the sender chooses “Transfer › By phone number”.'**
  String get wpReceivePhoneNote;

  /// No description provided for @wpReceiveRibNote.
  ///
  /// In en, this message translates to:
  /// **'From any bank, by transfer. Timing depends on the sender’s bank.'**
  String get wpReceiveRibNote;

  /// No description provided for @wpNotifiedMoneyArrives.
  ///
  /// In en, this message translates to:
  /// **'You are notified as soon as the money reaches your balance.'**
  String get wpNotifiedMoneyArrives;

  /// No description provided for @wpOpsRange.
  ///
  /// In en, this message translates to:
  /// **'Transactions {v} to {v2} of {total}'**
  String wpOpsRange(String v, String v2, String total);

  /// No description provided for @wpCardWillBeRemoved3.
  ///
  /// In en, this message translates to:
  /// **'{wpCard} {cardmaskedPan} will no longer be offered for your top-ups.'**
  String wpCardWillBeRemoved3(String wpCard, String cardmaskedPan);

  /// No description provided for @wpOperation.
  ///
  /// In en, this message translates to:
  /// **'Transaction'**
  String get wpOperation;

  /// No description provided for @wpLevel1.
  ///
  /// In en, this message translates to:
  /// **'Level 1'**
  String get wpLevel1;

  /// No description provided for @wpLevel2.
  ///
  /// In en, this message translates to:
  /// **'Level 2'**
  String get wpLevel2;

  /// No description provided for @wpLevel3.
  ///
  /// In en, this message translates to:
  /// **'Level 3'**
  String get wpLevel3;

  /// No description provided for @tpAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get tpAll;

  /// No description provided for @tpFootball.
  ///
  /// In en, this message translates to:
  /// **'Football'**
  String get tpFootball;

  /// No description provided for @tpBasketball.
  ///
  /// In en, this message translates to:
  /// **'Basketball'**
  String get tpBasketball;

  /// No description provided for @tpEvents.
  ///
  /// In en, this message translates to:
  /// **'Events'**
  String get tpEvents;

  /// No description provided for @tpEventTypeCaps.
  ///
  /// In en, this message translates to:
  /// **'EVENT TYPE'**
  String get tpEventTypeCaps;

  /// No description provided for @tpTicketing.
  ///
  /// In en, this message translates to:
  /// **'Ticketing'**
  String get tpTicketing;

  /// No description provided for @tpTickets.
  ///
  /// In en, this message translates to:
  /// **'Tickets'**
  String get tpTickets;

  /// No description provided for @tpPrice.
  ///
  /// In en, this message translates to:
  /// **'Price'**
  String get tpPrice;

  /// No description provided for @tpReview.
  ///
  /// In en, this message translates to:
  /// **'Review'**
  String get tpReview;

  /// No description provided for @tpPinCode.
  ///
  /// In en, this message translates to:
  /// **'PIN code'**
  String get tpPinCode;

  /// No description provided for @tpEnterPinToPay.
  ///
  /// In en, this message translates to:
  /// **'Enter your PIN to pay '**
  String get tpEnterPinToPay;

  /// No description provided for @tpWithWydadPay.
  ///
  /// In en, this message translates to:
  /// **' with Wydad Pay.'**
  String get tpWithWydadPay;

  /// No description provided for @tpNothingDebited.
  ///
  /// In en, this message translates to:
  /// **'Nothing is charged before you confirm.'**
  String get tpNothingDebited;

  /// No description provided for @tpRemoveOfferQ.
  ///
  /// In en, this message translates to:
  /// **'Remove the listing?'**
  String get tpRemoveOfferQ;

  /// No description provided for @tpRemoveOfferText.
  ///
  /// In en, this message translates to:
  /// **'Your listing will no longer be visible on the Ticketplace. Your tickets become valid again immediately and their QR code is shown again.'**
  String get tpRemoveOfferText;

  /// No description provided for @tpRemoveOffer.
  ///
  /// In en, this message translates to:
  /// **'Remove listing'**
  String get tpRemoveOffer;

  /// No description provided for @tpKeepOffer.
  ///
  /// In en, this message translates to:
  /// **'Keep listing'**
  String get tpKeepOffer;

  /// No description provided for @tpRemoveOfferFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to remove the listing (already sold or reserved).'**
  String get tpRemoveOfferFailed;

  /// No description provided for @tpEnterValidAmount.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid amount.'**
  String get tpEnterValidAmount;

  /// No description provided for @tpMinimumX.
  ///
  /// In en, this message translates to:
  /// **'Minimum {tpMad}.'**
  String tpMinimumX(String tpMad);

  /// No description provided for @tpMaximumX.
  ///
  /// In en, this message translates to:
  /// **'Maximum {tpMad} (2 × the price paid).'**
  String tpMaximumX(String tpMad);

  /// No description provided for @tpEditPrice.
  ///
  /// In en, this message translates to:
  /// **'Change price'**
  String get tpEditPrice;

  /// No description provided for @tpBetweenXY.
  ///
  /// In en, this message translates to:
  /// **'between {tpMad} and {tpMad2}'**
  String tpBetweenXY(String tpMad, String tpMad2);

  /// No description provided for @tpServiceFee5.
  ///
  /// In en, this message translates to:
  /// **'Service fee (5%)'**
  String get tpServiceFee5;

  /// No description provided for @tpYouWillReceive.
  ///
  /// In en, this message translates to:
  /// **'You will receive'**
  String get tpYouWillReceive;

  /// No description provided for @tpSavePrice.
  ///
  /// In en, this message translates to:
  /// **'Save price'**
  String get tpSavePrice;

  /// No description provided for @tpEditImpossible.
  ///
  /// In en, this message translates to:
  /// **'Cannot edit: remove the listing, then put your tickets back on sale.'**
  String get tpEditImpossible;

  /// No description provided for @tpEditFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to edit the listing.'**
  String get tpEditFailed;

  /// No description provided for @tpRepublishFailed.
  ///
  /// In en, this message translates to:
  /// **'The listing was removed but republishing failed.'**
  String get tpRepublishFailed;

  /// No description provided for @tpResellTickets.
  ///
  /// In en, this message translates to:
  /// **'Resell tickets'**
  String get tpResellTickets;

  /// No description provided for @tpNeedWalletTitle.
  ///
  /// In en, this message translates to:
  /// **'You need a Wydad Pay to resell'**
  String get tpNeedWalletTitle;

  /// No description provided for @tpNeedWalletText.
  ///
  /// In en, this message translates to:
  /// **'Money from your sales is paid into your Wydad Pay. You don’t have one yet: create it, then resume your resale.'**
  String get tpNeedWalletText;

  /// No description provided for @tpPaidOnSale.
  ///
  /// In en, this message translates to:
  /// **'Paid as soon as it sells'**
  String get tpPaidOnSale;

  /// No description provided for @tpPaidOnSaleText.
  ///
  /// In en, this message translates to:
  /// **'The amount is credited as soon as a fan buys your tickets.'**
  String get tpPaidOnSaleText;

  /// No description provided for @tpUsableEverywhere.
  ///
  /// In en, this message translates to:
  /// **'Usable everywhere in the app'**
  String get tpUsableEverywhere;

  /// No description provided for @tpUsableEverywhereText.
  ///
  /// In en, this message translates to:
  /// **'Tickets, Store, mobile top-up, or withdrawal to your bank.'**
  String get tpUsableEverywhereText;

  /// No description provided for @tpPinSecured.
  ///
  /// In en, this message translates to:
  /// **'Secured by PIN'**
  String get tpPinSecured;

  /// No description provided for @tpPinSecuredText.
  ///
  /// In en, this message translates to:
  /// **'Every outgoing transaction is confirmed with your code.'**
  String get tpPinSecuredText;

  /// No description provided for @tpOpensCreation.
  ///
  /// In en, this message translates to:
  /// **'Opens wallet creation, then brings you back here.'**
  String get tpOpensCreation;

  /// No description provided for @tpLater.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get tpLater;

  /// No description provided for @tpMatchesOnResale.
  ///
  /// In en, this message translates to:
  /// **'Matches on resale'**
  String get tpMatchesOnResale;

  /// No description provided for @tpNMatches.
  ///
  /// In en, this message translates to:
  /// **'{length} match(es)'**
  String tpNMatches(String length);

  /// No description provided for @tpNoMatchOnResale.
  ///
  /// In en, this message translates to:
  /// **'No matches on resale at the moment.'**
  String get tpNoMatchOnResale;

  /// No description provided for @tpNoMatchTypeOnResale.
  ///
  /// In en, this message translates to:
  /// **'No matches of this type on resale at the moment.'**
  String get tpNoMatchTypeOnResale;

  /// No description provided for @tpOfficialResale.
  ///
  /// In en, this message translates to:
  /// **'Official resale'**
  String get tpOfficialResale;

  /// No description provided for @tpHeroTitle.
  ///
  /// In en, this message translates to:
  /// **'You missed the sale, not the match!'**
  String get tpHeroTitle;

  /// No description provided for @tpHeroText.
  ///
  /// In en, this message translates to:
  /// **'Fans resell their tickets at capped prices and with full security.'**
  String get tpHeroText;

  /// No description provided for @tpSeeOffersDown.
  ///
  /// In en, this message translates to:
  /// **'See listings ↓'**
  String get tpSeeOffersDown;

  /// No description provided for @tpMyListings.
  ///
  /// In en, this message translates to:
  /// **'My listings'**
  String get tpMyListings;

  /// No description provided for @tpCheckedTickets.
  ///
  /// In en, this message translates to:
  /// **'Verified tickets'**
  String get tpCheckedTickets;

  /// No description provided for @tpSecureTransfer.
  ///
  /// In en, this message translates to:
  /// **'Secure transfer'**
  String get tpSecureTransfer;

  /// No description provided for @tpProtectedPayment.
  ///
  /// In en, this message translates to:
  /// **'Protected payment'**
  String get tpProtectedPayment;

  /// No description provided for @tpSeeOffers.
  ///
  /// In en, this message translates to:
  /// **'See listings'**
  String get tpSeeOffers;

  /// No description provided for @tpResaleUntil.
  ///
  /// In en, this message translates to:
  /// **'Resale until {close}'**
  String tpResaleUntil(String close);

  /// No description provided for @tpSupporter.
  ///
  /// In en, this message translates to:
  /// **'Fan'**
  String get tpSupporter;

  /// No description provided for @tpASupporter.
  ///
  /// In en, this message translates to:
  /// **'a fan'**
  String get tpASupporter;

  /// No description provided for @tpSortRecent.
  ///
  /// In en, this message translates to:
  /// **'Most recent'**
  String get tpSortRecent;

  /// No description provided for @tpSortPriceAsc.
  ///
  /// In en, this message translates to:
  /// **'Price: low to high'**
  String get tpSortPriceAsc;

  /// No description provided for @tpSortPriceDesc.
  ///
  /// In en, this message translates to:
  /// **'Price: high to low'**
  String get tpSortPriceDesc;

  /// No description provided for @tpFilterSort.
  ///
  /// In en, this message translates to:
  /// **'Filter and sort'**
  String get tpFilterSort;

  /// No description provided for @tpSortByCaps.
  ///
  /// In en, this message translates to:
  /// **'SORT BY'**
  String get tpSortByCaps;

  /// No description provided for @tpCategoryCaps.
  ///
  /// In en, this message translates to:
  /// **'CATEGORY'**
  String get tpCategoryCaps;

  /// No description provided for @tpAllFem.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get tpAllFem;

  /// No description provided for @tpTicketCountCaps.
  ///
  /// In en, this message translates to:
  /// **'NUMBER OF TICKETS'**
  String get tpTicketCountCaps;

  /// No description provided for @tpAllMasc.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get tpAllMasc;

  /// No description provided for @tpMaxBudgetCaps.
  ///
  /// In en, this message translates to:
  /// **'MAXIMUM BUDGET (WHOLE LISTING)'**
  String get tpMaxBudgetCaps;

  /// No description provided for @tpNoLimit.
  ///
  /// In en, this message translates to:
  /// **'No limit'**
  String get tpNoLimit;

  /// No description provided for @tpShowNOffers.
  ///
  /// In en, this message translates to:
  /// **'Show {length} listing(s)'**
  String tpShowNOffers(String length);

  /// No description provided for @tpReset.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get tpReset;

  /// No description provided for @tpOfferDetails.
  ///
  /// In en, this message translates to:
  /// **'Listing details'**
  String get tpOfferDetails;

  /// No description provided for @tpMatch.
  ///
  /// In en, this message translates to:
  /// **'Match'**
  String get tpMatch;

  /// No description provided for @tpCategory.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get tpCategory;

  /// No description provided for @tpAccess.
  ///
  /// In en, this message translates to:
  /// **'Entrance'**
  String get tpAccess;

  /// No description provided for @tpTicketCount.
  ///
  /// In en, this message translates to:
  /// **'Number of tickets'**
  String get tpTicketCount;

  /// No description provided for @tpSeller.
  ///
  /// In en, this message translates to:
  /// **'Seller'**
  String get tpSeller;

  /// No description provided for @tpSellerVerified.
  ///
  /// In en, this message translates to:
  /// **'{tpSupporter} · verified'**
  String tpSellerVerified(String tpSupporter);

  /// No description provided for @tpOfferPrice.
  ///
  /// In en, this message translates to:
  /// **'Listing price'**
  String get tpOfferPrice;

  /// No description provided for @tpServiceFee7.
  ///
  /// In en, this message translates to:
  /// **'Service fee (7%)'**
  String get tpServiceFee7;

  /// No description provided for @tpTotalAmount.
  ///
  /// In en, this message translates to:
  /// **'Total amount'**
  String get tpTotalAmount;

  /// No description provided for @tpWholeOfferNote.
  ///
  /// In en, this message translates to:
  /// **'The listing is bought as a whole. The tickets are reissued in your name and the seller’s are deactivated.'**
  String get tpWholeOfferNote;

  /// No description provided for @tpBuy.
  ///
  /// In en, this message translates to:
  /// **'Buy'**
  String get tpBuy;

  /// No description provided for @tpResaleOpenUntil.
  ///
  /// In en, this message translates to:
  /// **'Resale open until {close}'**
  String tpResaleOpenUntil(String close);

  /// No description provided for @tpNoOfferForMatch.
  ///
  /// In en, this message translates to:
  /// **'No listings for this match yet.'**
  String get tpNoOfferForMatch;

  /// No description provided for @tpNoOfferFilters.
  ///
  /// In en, this message translates to:
  /// **'No listings match your filters.'**
  String get tpNoOfferFilters;

  /// No description provided for @tpResetFilters.
  ///
  /// In en, this message translates to:
  /// **'Reset filters'**
  String get tpResetFilters;

  /// No description provided for @tpFilters.
  ///
  /// In en, this message translates to:
  /// **'Filters'**
  String get tpFilters;

  /// No description provided for @tpNOffers.
  ///
  /// In en, this message translates to:
  /// **'{count} listings'**
  String tpNOffers(String count);

  /// No description provided for @tpNOffer.
  ///
  /// In en, this message translates to:
  /// **'{count} listing'**
  String tpNOffer(String count);

  /// No description provided for @tpBySeller.
  ///
  /// In en, this message translates to:
  /// **'by {tpASupporter}'**
  String tpBySeller(String tpASupporter);

  /// No description provided for @tpPerTicket.
  ///
  /// In en, this message translates to:
  /// **'{tpMad} / ticket'**
  String tpPerTicket(String tpMad);

  /// No description provided for @tpOneTicket.
  ///
  /// In en, this message translates to:
  /// **'1 ticket'**
  String get tpOneTicket;

  /// No description provided for @tpOffersRange.
  ///
  /// In en, this message translates to:
  /// **'Listings {v} to {v2} of {total}'**
  String tpOffersRange(String v, String v2, String total);

  /// No description provided for @tpRedirectBank.
  ///
  /// In en, this message translates to:
  /// **'You will be redirected to the bank’s secure payment page to pay '**
  String get tpRedirectBank;

  /// No description provided for @tpContinueToPayment.
  ///
  /// In en, this message translates to:
  /// **'Continue to payment'**
  String get tpContinueToPayment;

  /// No description provided for @tpPaymentFailedRetry.
  ///
  /// In en, this message translates to:
  /// **'The payment did not go through. Try again.'**
  String get tpPaymentFailedRetry;

  /// No description provided for @tpPaymentNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'The payment was not confirmed.'**
  String get tpPaymentNotConfirmed;

  /// No description provided for @tpCardOrderFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to create the order for card payment.'**
  String get tpCardOrderFailed;

  /// No description provided for @tpErrorOccurred.
  ///
  /// In en, this message translates to:
  /// **'An error occurred: {e}'**
  String tpErrorOccurred(String e);

  /// No description provided for @tpPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get tpPaymentFailed;

  /// No description provided for @tpSummaryPayment.
  ///
  /// In en, this message translates to:
  /// **'Summary and payment'**
  String get tpSummaryPayment;

  /// No description provided for @tpOfferNotFound.
  ///
  /// In en, this message translates to:
  /// **'Listing not found'**
  String get tpOfferNotFound;

  /// No description provided for @tpReservationExpired.
  ///
  /// In en, this message translates to:
  /// **'Reservation expired: the listing is available again.'**
  String get tpReservationExpired;

  /// No description provided for @tpReservedFor.
  ///
  /// In en, this message translates to:
  /// **'Listing reserved for you for '**
  String get tpReservedFor;

  /// No description provided for @tpYourOrder.
  ///
  /// In en, this message translates to:
  /// **'Your order'**
  String get tpYourOrder;

  /// No description provided for @tpIssuedAfterPayment.
  ///
  /// In en, this message translates to:
  /// **'The tickets are issued in your name after payment. The seller’s are deactivated.'**
  String get tpIssuedAfterPayment;

  /// No description provided for @tpPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'Payment method'**
  String get tpPaymentMethod;

  /// No description provided for @tpLoadingBalance.
  ///
  /// In en, this message translates to:
  /// **'Loading balance…'**
  String get tpLoadingBalance;

  /// No description provided for @tpWalletNotActive.
  ///
  /// In en, this message translates to:
  /// **'Wydad Pay not activated'**
  String get tpWalletNotActive;

  /// No description provided for @tpCardsSecure.
  ///
  /// In en, this message translates to:
  /// **'Visa, Mastercard · secure payment'**
  String get tpCardsSecure;

  /// No description provided for @tpInsufficientMissing.
  ///
  /// In en, this message translates to:
  /// **'Insufficient balance: {tpMad} missing. Top up your Wydad Pay or pay by card.'**
  String tpInsufficientMissing(String tpMad);

  /// No description provided for @tpAcceptTerms.
  ///
  /// In en, this message translates to:
  /// **'I accept the Ticketplace terms. Tickets bought on resale can be neither exchanged nor refunded.'**
  String get tpAcceptTerms;

  /// No description provided for @tpPayX.
  ///
  /// In en, this message translates to:
  /// **'Pay {tpMad}'**
  String tpPayX(String tpMad);

  /// No description provided for @tpBackToOffers.
  ///
  /// In en, this message translates to:
  /// **'Back to listings'**
  String get tpBackToOffers;

  /// No description provided for @tpPaymentConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Payment confirmed'**
  String get tpPaymentConfirmed;

  /// No description provided for @tpTicketsInYourName.
  ///
  /// In en, this message translates to:
  /// **'Your {n} {cat} tickets are in your name. Find them in this match’s “My tickets”.'**
  String tpTicketsInYourName(String n, String cat);

  /// No description provided for @tpTicketInYourName.
  ///
  /// In en, this message translates to:
  /// **'Your {cat} ticket is in your name. Find it in this match’s “My tickets”.'**
  String tpTicketInYourName(String cat);

  /// No description provided for @tpOrder.
  ///
  /// In en, this message translates to:
  /// **'Order'**
  String get tpOrder;

  /// No description provided for @tpPaidWith.
  ///
  /// In en, this message translates to:
  /// **'Paid with'**
  String get tpPaidWith;

  /// No description provided for @tpSeeMyTickets.
  ///
  /// In en, this message translates to:
  /// **'See my tickets'**
  String get tpSeeMyTickets;

  /// No description provided for @tpBackToTicketplace.
  ///
  /// In en, this message translates to:
  /// **'Back to the Ticketplace'**
  String get tpBackToTicketplace;

  /// No description provided for @tpNewPriceSaved.
  ///
  /// In en, this message translates to:
  /// **'New price saved: {tpMad}.'**
  String tpNewPriceSaved(String tpMad);

  /// No description provided for @tpOfferRemoved.
  ///
  /// In en, this message translates to:
  /// **'Listing removed. Your tickets are valid again.'**
  String get tpOfferRemoved;

  /// No description provided for @tpMyListingsSub.
  ///
  /// In en, this message translates to:
  /// **'The tickets you resell on the Ticketplace.'**
  String get tpMyListingsSub;

  /// No description provided for @tpActiveN.
  ///
  /// In en, this message translates to:
  /// **'Active ({length})'**
  String tpActiveN(String length);

  /// No description provided for @tpEndedN.
  ///
  /// In en, this message translates to:
  /// **'Ended ({length})'**
  String tpEndedN(String length);

  /// No description provided for @tpNoActiveListing.
  ///
  /// In en, this message translates to:
  /// **'No active listings'**
  String get tpNoActiveListing;

  /// No description provided for @tpNoEndedListing.
  ///
  /// In en, this message translates to:
  /// **'No ended listings'**
  String get tpNoEndedListing;

  /// No description provided for @tpHowToResell.
  ///
  /// In en, this message translates to:
  /// **'To resell tickets, open “My tickets” from your match card in Ticketing.'**
  String get tpHowToResell;

  /// No description provided for @tpGoToTicketing.
  ///
  /// In en, this message translates to:
  /// **'Go to Ticketing'**
  String get tpGoToTicketing;

  /// No description provided for @tpReserved.
  ///
  /// In en, this message translates to:
  /// **'Reserved'**
  String get tpReserved;

  /// No description provided for @tpListedOn.
  ///
  /// In en, this message translates to:
  /// **'Listed on {d}'**
  String tpListedOn(String d);

  /// No description provided for @tpSoldPaid.
  ///
  /// In en, this message translates to:
  /// **'Sold · paid'**
  String get tpSoldPaid;

  /// No description provided for @tpSoldOn.
  ///
  /// In en, this message translates to:
  /// **'Sold on {d}'**
  String tpSoldOn(String d);

  /// No description provided for @tpRemoved.
  ///
  /// In en, this message translates to:
  /// **'Removed'**
  String get tpRemoved;

  /// No description provided for @tpRemovedOn.
  ///
  /// In en, this message translates to:
  /// **'Removed on {d}'**
  String tpRemovedOn(String d);

  /// No description provided for @tpExpired.
  ///
  /// In en, this message translates to:
  /// **'Expired'**
  String get tpExpired;

  /// No description provided for @tpNoBuyerRemovedOn.
  ///
  /// In en, this message translates to:
  /// **'No buyer, removed on {d}'**
  String tpNoBuyerRemovedOn(String d);

  /// No description provided for @tpOnSale.
  ///
  /// In en, this message translates to:
  /// **'On sale'**
  String get tpOnSale;

  /// No description provided for @tpAutoRemoveOn.
  ///
  /// In en, this message translates to:
  /// **'auto-removal on {replaceAll}'**
  String tpAutoRemoveOn(String replaceAll);

  /// No description provided for @tpRemove.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get tpRemove;

  /// No description provided for @tpSeeOrder.
  ///
  /// In en, this message translates to:
  /// **'See order ›'**
  String get tpSeeOrder;

  /// No description provided for @tpBeingPaid.
  ///
  /// In en, this message translates to:
  /// **'A fan is paying for your listing. It cannot be edited in the meantime (10 min maximum).'**
  String get tpBeingPaid;

  /// No description provided for @tpTicketNName.
  ///
  /// In en, this message translates to:
  /// **'Ticket {i1} · {ticketName}'**
  String tpTicketNName(String i1, String ticketName);

  /// No description provided for @tpTicketN.
  ///
  /// In en, this message translates to:
  /// **'Ticket {i1}'**
  String tpTicketN(String i1);

  /// No description provided for @tpMinPricePl.
  ///
  /// In en, this message translates to:
  /// **'The amount cannot be lower than {tpMad}, the price paid for these tickets.'**
  String tpMinPricePl(String tpMad);

  /// No description provided for @tpMinPriceSg.
  ///
  /// In en, this message translates to:
  /// **'The amount cannot be lower than {tpMad}, the price paid for this ticket.'**
  String tpMinPriceSg(String tpMad);

  /// No description provided for @tpMaxPrice.
  ///
  /// In en, this message translates to:
  /// **'The amount cannot exceed {tpMad}, i.e. twice the price paid.'**
  String tpMaxPrice(String tpMad);

  /// No description provided for @tpListingFailed.
  ///
  /// In en, this message translates to:
  /// **'Listing failed. Try again.'**
  String get tpListingFailed;

  /// No description provided for @tpContinueWithN.
  ///
  /// In en, this message translates to:
  /// **'Continue with {n} tickets'**
  String tpContinueWithN(String n);

  /// No description provided for @tpContinueWith1.
  ///
  /// In en, this message translates to:
  /// **'Continue with 1 ticket'**
  String get tpContinueWith1;

  /// No description provided for @tpChooseAtLeastOne.
  ///
  /// In en, this message translates to:
  /// **'Choose at least one ticket'**
  String get tpChooseAtLeastOne;

  /// No description provided for @tpPutOnSale.
  ///
  /// In en, this message translates to:
  /// **'Put on sale'**
  String get tpPutOnSale;

  /// No description provided for @tpSeeMyOrder.
  ///
  /// In en, this message translates to:
  /// **'See my order'**
  String get tpSeeMyOrder;

  /// No description provided for @tpWhichTickets.
  ///
  /// In en, this message translates to:
  /// **'Which tickets do you want to resell?'**
  String get tpWhichTickets;

  /// No description provided for @tpOrderX.
  ///
  /// In en, this message translates to:
  /// **'Order {orderRef}'**
  String tpOrderX(String orderRef);

  /// No description provided for @tpTicketsToResell.
  ///
  /// In en, this message translates to:
  /// **'Tickets to resell'**
  String get tpTicketsToResell;

  /// No description provided for @tpOneOfferNote.
  ///
  /// In en, this message translates to:
  /// **'The chosen tickets form a single listing, bought as a whole.'**
  String get tpOneOfferNote;

  /// No description provided for @tpPricePaid.
  ///
  /// In en, this message translates to:
  /// **'Price paid'**
  String get tpPricePaid;

  /// No description provided for @tpMaximum.
  ///
  /// In en, this message translates to:
  /// **'Maximum'**
  String get tpMaximum;

  /// No description provided for @tpAtWhatPrice.
  ///
  /// In en, this message translates to:
  /// **'At what price?'**
  String get tpAtWhatPrice;

  /// No description provided for @tpOriginalPriceNCaps.
  ///
  /// In en, this message translates to:
  /// **'ORIGINAL PRICE · {n} TICKETS'**
  String tpOriginalPriceNCaps(String n);

  /// No description provided for @tpOriginalPrice1Caps.
  ///
  /// In en, this message translates to:
  /// **'ORIGINAL PRICE · 1 TICKET'**
  String get tpOriginalPrice1Caps;

  /// No description provided for @tpMaxAllowedCaps.
  ///
  /// In en, this message translates to:
  /// **'MAXIMUM ALLOWED AMOUNT'**
  String get tpMaxAllowedCaps;

  /// No description provided for @tpOfferTotal.
  ///
  /// In en, this message translates to:
  /// **'Total listing amount'**
  String get tpOfferTotal;

  /// No description provided for @tpBetween.
  ///
  /// In en, this message translates to:
  /// **'Between '**
  String get tpBetween;

  /// No description provided for @tpAnd.
  ///
  /// In en, this message translates to:
  /// **' and '**
  String get tpAnd;

  /// No description provided for @tpForTheseN.
  ///
  /// In en, this message translates to:
  /// **' for these {n} tickets.'**
  String tpForTheseN(String n);

  /// No description provided for @tpForThisTicket.
  ///
  /// In en, this message translates to:
  /// **' for this ticket.'**
  String get tpForThisTicket;

  /// No description provided for @tpWhatYouGet.
  ///
  /// In en, this message translates to:
  /// **'What you receive'**
  String get tpWhatYouGet;

  /// No description provided for @tpServiceFeeX.
  ///
  /// In en, this message translates to:
  /// **'Service fee ({feePct})'**
  String tpServiceFeeX(String feePct);

  /// No description provided for @tpYouGetAfterResale.
  ///
  /// In en, this message translates to:
  /// **'You will receive after the resale'**
  String get tpYouGetAfterResale;

  /// No description provided for @tpPricePerTicket.
  ///
  /// In en, this message translates to:
  /// **'Price per ticket'**
  String get tpPricePerTicket;

  /// No description provided for @tpBlockedDuringSale.
  ///
  /// In en, this message translates to:
  /// **'During the sale, these tickets are locked: QR code hidden, transfer disabled.'**
  String get tpBlockedDuringSale;

  /// No description provided for @tpNoBuyerAt.
  ///
  /// In en, this message translates to:
  /// **'If there is no buyer by {close} (2 h before kick-off), the listing is removed and my tickets become valid again.'**
  String tpNoBuyerAt(String close);

  /// No description provided for @tpNoBuyer2h.
  ///
  /// In en, this message translates to:
  /// **'If there is no buyer 2 h before kick-off, the listing is removed and my tickets become valid again.'**
  String get tpNoBuyer2h;

  /// No description provided for @tpCheckYourOffer.
  ///
  /// In en, this message translates to:
  /// **'Check your listing'**
  String get tpCheckYourOffer;

  /// No description provided for @tpSeats.
  ///
  /// In en, this message translates to:
  /// **'Seats'**
  String get tpSeats;

  /// No description provided for @tpNTicketsOnSale.
  ///
  /// In en, this message translates to:
  /// **'Your {n} tickets are on sale'**
  String tpNTicketsOnSale(String n);

  /// No description provided for @tpTicketOnSale.
  ///
  /// In en, this message translates to:
  /// **'Your ticket is on sale'**
  String get tpTicketOnSale;

  /// No description provided for @tpOfferVisible.
  ///
  /// In en, this message translates to:
  /// **'Your listing is visible on the Ticketplace. You will be notified as soon as a fan buys it.'**
  String get tpOfferVisible;

  /// No description provided for @tpAutoRemoval.
  ///
  /// In en, this message translates to:
  /// **'Automatic removal'**
  String get tpAutoRemoval;

  /// No description provided for @btNoCardStored.
  ///
  /// In en, this message translates to:
  /// **'. No card is stored.'**
  String get btNoCardStored;

  /// No description provided for @btOrderFailed.
  ///
  /// In en, this message translates to:
  /// **'The order could not be created. Try again.'**
  String get btOrderFailed;

  /// No description provided for @btServerCheckTickets.
  ///
  /// In en, this message translates to:
  /// **'The server is not responding. Check “My tickets” before trying again.'**
  String get btServerCheckTickets;

  /// No description provided for @btTopupX.
  ///
  /// In en, this message translates to:
  /// **'Top up {tpMad}'**
  String btTopupX(String tpMad);

  /// No description provided for @btBackToMatches.
  ///
  /// In en, this message translates to:
  /// **'Back to matches'**
  String get btBackToMatches;

  /// No description provided for @btBuyTickets.
  ///
  /// In en, this message translates to:
  /// **'Buy tickets'**
  String get btBuyTickets;

  /// No description provided for @btMatchLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load this match.'**
  String get btMatchLoadFailed;

  /// No description provided for @btRetry.
  ///
  /// In en, this message translates to:
  /// **'Retry'**
  String get btRetry;

  /// No description provided for @btChooseCategory.
  ///
  /// In en, this message translates to:
  /// **'Choose your category'**
  String get btChooseCategory;

  /// No description provided for @btNoCategory.
  ///
  /// In en, this message translates to:
  /// **'No category on sale for this match.'**
  String get btNoCategory;

  /// No description provided for @btSoldOut.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get btSoldOut;

  /// No description provided for @btFewSeats.
  ///
  /// In en, this message translates to:
  /// **'Few seats left'**
  String get btFewSeats;

  /// No description provided for @btAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get btAvailable;

  /// No description provided for @btMaxPerFan.
  ///
  /// In en, this message translates to:
  /// **'{maxQty} maximum per fan per match'**
  String btMaxPerFan(String maxQty);

  /// No description provided for @btPayment.
  ///
  /// In en, this message translates to:
  /// **'Payment'**
  String get btPayment;

  /// No description provided for @btUnitPrice.
  ///
  /// In en, this message translates to:
  /// **'Unit price'**
  String get btUnitPrice;

  /// No description provided for @btTotalToPay.
  ///
  /// In en, this message translates to:
  /// **'Total to pay'**
  String get btTotalToPay;

  /// No description provided for @btCreateWalletOneTap.
  ///
  /// In en, this message translates to:
  /// **'Create your Wydad Pay to pay in one tap.'**
  String get btCreateWalletOneTap;

  /// No description provided for @btCreate.
  ///
  /// In en, this message translates to:
  /// **'Create'**
  String get btCreate;

  /// No description provided for @btMissingOnWallet.
  ///
  /// In en, this message translates to:
  /// **'{tpMad} is missing on your Wydad Pay.'**
  String btMissingOnWallet(String tpMad);

  /// No description provided for @btCashReservedNote.
  ///
  /// In en, this message translates to:
  /// **'Your tickets are reserved while you pay at the agency. Without payment within the stated time, the reservation is cancelled.'**
  String get btCashReservedNote;

  /// No description provided for @btCashPayment.
  ///
  /// In en, this message translates to:
  /// **'Cash payment'**
  String get btCashPayment;

  /// No description provided for @btYourPaymentRefCaps.
  ///
  /// In en, this message translates to:
  /// **'YOUR PAYMENT REFERENCE'**
  String get btYourPaymentRefCaps;

  /// No description provided for @btShowRefAgency.
  ///
  /// In en, this message translates to:
  /// **'Show this reference at a Chaabi Cash or Damane Cash agency with '**
  String get btShowRefAgency;

  /// No description provided for @btReservedUntil.
  ///
  /// In en, this message translates to:
  /// **'Tickets reserved until '**
  String get btReservedUntil;

  /// No description provided for @btToPayAtAgency.
  ///
  /// In en, this message translates to:
  /// **'To pay at the agency'**
  String get btToPayAtAgency;

  /// No description provided for @btTicketCatCaps.
  ///
  /// In en, this message translates to:
  /// **'TICKET · {toUpperCase}'**
  String btTicketCatCaps(String toUpperCase);

  /// No description provided for @btConfirmed.
  ///
  /// In en, this message translates to:
  /// **'Confirmed'**
  String get btConfirmed;

  /// No description provided for @btBooked.
  ///
  /// In en, this message translates to:
  /// **'You’re booked!'**
  String get btBooked;

  /// No description provided for @btNTicketsInMyTickets.
  ///
  /// In en, this message translates to:
  /// **'Your {qty} tickets are in “My tickets”. The QR code will activate before kick-off.'**
  String btNTicketsInMyTickets(String qty);

  /// No description provided for @btTicketInMyTickets.
  ///
  /// In en, this message translates to:
  /// **'Your ticket is in “My tickets”. The QR code will activate before kick-off.'**
  String get btTicketInMyTickets;

  /// No description provided for @btTicketForSomeone.
  ///
  /// In en, this message translates to:
  /// **'Is a ticket for someone else?'**
  String get btTicketForSomeone;

  /// No description provided for @btTransferIt.
  ///
  /// In en, this message translates to:
  /// **'Transfer it, they will receive it in their app.'**
  String get btTransferIt;

  /// No description provided for @btNoMatchType.
  ///
  /// In en, this message translates to:
  /// **'No matches of this type at the moment.'**
  String get btNoMatchType;

  /// No description provided for @btUpcomingMatches.
  ///
  /// In en, this message translates to:
  /// **'Upcoming matches'**
  String get btUpcomingMatches;

  /// No description provided for @btPastMatches.
  ///
  /// In en, this message translates to:
  /// **'Past matches'**
  String get btPastMatches;

  /// No description provided for @btBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get btBook;

  /// No description provided for @btClosed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get btClosed;

  /// No description provided for @btTransfers.
  ///
  /// In en, this message translates to:
  /// **'Transfers'**
  String get btTransfers;

  /// No description provided for @btGateX.
  ///
  /// In en, this message translates to:
  /// **'Gate {porte}'**
  String btGateX(String porte);

  /// No description provided for @btBlockX.
  ///
  /// In en, this message translates to:
  /// **'Block {bloc}'**
  String btBlockX(String bloc);

  /// No description provided for @btRowX.
  ///
  /// In en, this message translates to:
  /// **'Row {rang}'**
  String btRowX(String rang);

  /// No description provided for @btSeatX.
  ///
  /// In en, this message translates to:
  /// **'Seat {place}'**
  String btSeatX(String place);

  /// No description provided for @btTransferAccepted.
  ///
  /// In en, this message translates to:
  /// **'Transfer accepted: the tickets are in your name.'**
  String get btTransferAccepted;

  /// No description provided for @btTransferRejected.
  ///
  /// In en, this message translates to:
  /// **'Transfer declined.'**
  String get btTransferRejected;

  /// No description provided for @btYourFanId.
  ///
  /// In en, this message translates to:
  /// **'Your Fan ID'**
  String get btYourFanId;

  /// No description provided for @btFanIdRequired.
  ///
  /// In en, this message translates to:
  /// **'This match requires a Fan ID to accept tickets.'**
  String get btFanIdRequired;

  /// No description provided for @btAcceptTransfer.
  ///
  /// In en, this message translates to:
  /// **'Accept transfer'**
  String get btAcceptTransfer;

  /// No description provided for @btMyTicketsCaps.
  ///
  /// In en, this message translates to:
  /// **'MY TICKETS'**
  String get btMyTicketsCaps;

  /// No description provided for @btChooseTicketsNext.
  ///
  /// In en, this message translates to:
  /// **'You choose the tickets in the next step.'**
  String get btChooseTicketsNext;

  /// No description provided for @btBoughtOnTicketplace.
  ///
  /// In en, this message translates to:
  /// **'Bought on the Ticketplace'**
  String get btBoughtOnTicketplace;

  /// No description provided for @btOrderRef.
  ///
  /// In en, this message translates to:
  /// **'Order {ref}'**
  String btOrderRef(String ref);

  /// No description provided for @btTicketNName.
  ///
  /// In en, this message translates to:
  /// **'Ticket {indexOf} · {ticketName}'**
  String btTicketNName(String indexOf, String ticketName);

  /// No description provided for @btTicketN.
  ///
  /// In en, this message translates to:
  /// **'Ticket {indexOf}'**
  String btTicketN(String indexOf);

  /// No description provided for @btOnResale.
  ///
  /// In en, this message translates to:
  /// **'On resale'**
  String get btOnResale;

  /// No description provided for @btOrderRefCaps.
  ///
  /// In en, this message translates to:
  /// **'ORDER {ref}'**
  String btOrderRefCaps(String ref);

  /// No description provided for @btChooseTicketsPriceNext.
  ///
  /// In en, this message translates to:
  /// **'You choose the tickets and price in the next step.'**
  String get btChooseTicketsPriceNext;

  /// No description provided for @btOnSaleNCaps.
  ///
  /// In en, this message translates to:
  /// **'ON SALE ON THE TICKETPLACE · {n} TICKETS'**
  String btOnSaleNCaps(String n);

  /// No description provided for @btOnSale1Caps.
  ///
  /// In en, this message translates to:
  /// **'ON SALE ON THE TICKETPLACE · 1 TICKET'**
  String get btOnSale1Caps;

  /// No description provided for @btSalePriceCaps.
  ///
  /// In en, this message translates to:
  /// **'SALE PRICE'**
  String get btSalePriceCaps;

  /// No description provided for @btYouWillReceiveCaps.
  ///
  /// In en, this message translates to:
  /// **'YOU WILL RECEIVE'**
  String get btYouWillReceiveCaps;

  /// No description provided for @btBeingPaid.
  ///
  /// In en, this message translates to:
  /// **'A fan is paying for your listing. It cannot be edited in the meantime.'**
  String get btBeingPaid;

  /// No description provided for @btAutoRemoveAt.
  ///
  /// In en, this message translates to:
  /// **'Automatic removal on {close} if there is no buyer. Your tickets will then become valid again.'**
  String btAutoRemoveAt(String close);

  /// No description provided for @btAutoRemove2h.
  ///
  /// In en, this message translates to:
  /// **'Automatic removal 2 h before the match if there is no buyer. Your tickets will then become valid again.'**
  String get btAutoRemove2h;

  /// No description provided for @btCannotResellBought.
  ///
  /// In en, this message translates to:
  /// **'Tickets bought on the Ticketplace cannot be resold.'**
  String get btCannotResellBought;

  /// No description provided for @btResaleClosed.
  ///
  /// In en, this message translates to:
  /// **'Resale is closed for this match (it ends 2 h before kick-off).'**
  String get btResaleClosed;

  /// No description provided for @btSeeTicket.
  ///
  /// In en, this message translates to:
  /// **'See ticket ›'**
  String get btSeeTicket;

  /// No description provided for @trToLine.
  ///
  /// In en, this message translates to:
  /// **' to\n'**
  String get trToLine;

  /// No description provided for @trInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Invalid email address.'**
  String get trInvalidEmail;

  /// No description provided for @trNotToYourself.
  ///
  /// In en, this message translates to:
  /// **'You cannot transfer tickets to yourself.'**
  String get trNotToYourself;

  /// No description provided for @trCannotVerifyEmail.
  ///
  /// In en, this message translates to:
  /// **'Unable to verify this email.'**
  String get trCannotVerifyEmail;

  /// No description provided for @trNotRegistered.
  ///
  /// In en, this message translates to:
  /// **'This fan is not registered on the club app.'**
  String get trNotRegistered;

  /// No description provided for @trInviteFailed.
  ///
  /// In en, this message translates to:
  /// **'The invitation could not be sent.'**
  String get trInviteFailed;

  /// No description provided for @trTransferFailed.
  ///
  /// In en, this message translates to:
  /// **'The transfer failed.'**
  String get trTransferFailed;

  /// No description provided for @trCannotCancel.
  ///
  /// In en, this message translates to:
  /// **'Unable to cancel this transfer.'**
  String get trCannotCancel;

  /// No description provided for @trCannotAccept.
  ///
  /// In en, this message translates to:
  /// **'Unable to accept this transfer.'**
  String get trCannotAccept;

  /// No description provided for @trCannotReject.
  ///
  /// In en, this message translates to:
  /// **'Unable to decline this transfer.'**
  String get trCannotReject;

  /// No description provided for @trOrderX.
  ///
  /// In en, this message translates to:
  /// **'Order {startsWith}'**
  String trOrderX(String startsWith);

  /// No description provided for @trBlockX.
  ///
  /// In en, this message translates to:
  /// **'Block {secteur}'**
  String trBlockX(String secteur);

  /// No description provided for @trTicketNCat.
  ///
  /// In en, this message translates to:
  /// **'Ticket {counter} · {cat}'**
  String trTicketNCat(String counter, String cat);

  /// No description provided for @trTicketN.
  ///
  /// In en, this message translates to:
  /// **'Ticket {counter}'**
  String trTicketN(String counter);

  /// No description provided for @trNoAccountEmail.
  ///
  /// In en, this message translates to:
  /// **'No Wydad account uses this email.'**
  String get trNoAccountEmail;

  /// No description provided for @trConfirmQ.
  ///
  /// In en, this message translates to:
  /// **'Confirm the transfer?'**
  String get trConfirmQ;

  /// No description provided for @trYouWillSend.
  ///
  /// In en, this message translates to:
  /// **'You are about to send '**
  String get trYouWillSend;

  /// No description provided for @trNTickets.
  ///
  /// In en, this message translates to:
  /// **'{n} tickets'**
  String trNTickets(String n);

  /// No description provided for @trIrreversible.
  ///
  /// In en, this message translates to:
  /// **'Irreversible action. '**
  String get trIrreversible;

  /// No description provided for @trOnceSent.
  ///
  /// In en, this message translates to:
  /// **'Once sent, you can no longer cancel this transfer. Only the recipient can accept or decline it.'**
  String get trOnceSent;

  /// No description provided for @trConfirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm transfer'**
  String get trConfirm;

  /// No description provided for @trSeatLine.
  ///
  /// In en, this message translates to:
  /// **'Gate {dataporte} · Block {datasecteur} · Seat {dataplace}'**
  String trSeatLine(String dataporte, String datasecteur, String dataplace);

  /// No description provided for @trTransferTickets.
  ///
  /// In en, this message translates to:
  /// **'Transfer tickets'**
  String get trTransferTickets;

  /// No description provided for @trFreeNote.
  ///
  /// In en, this message translates to:
  /// **'Free transfer to someone close to you. Once sent, it cannot be cancelled: only the recipient can accept or decline it.'**
  String get trFreeNote;

  /// No description provided for @trTicketsToTransfer.
  ///
  /// In en, this message translates to:
  /// **'Tickets to transfer'**
  String get trTicketsToTransfer;

  /// No description provided for @trEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get trEdit;

  /// No description provided for @trRecipientEmail.
  ///
  /// In en, this message translates to:
  /// **'Recipient’s email'**
  String get trRecipientEmail;

  /// No description provided for @trEmailHint.
  ///
  /// In en, this message translates to:
  /// **'example@mail.com'**
  String get trEmailHint;

  /// No description provided for @trRecipientVerifiedX.
  ///
  /// In en, this message translates to:
  /// **'Recipient verified: {recipientName}'**
  String trRecipientVerifiedX(String recipientName);

  /// No description provided for @trRecipientVerified.
  ///
  /// In en, this message translates to:
  /// **'Recipient verified'**
  String get trRecipientVerified;

  /// No description provided for @trScanQr.
  ///
  /// In en, this message translates to:
  /// **'Scan their profile QR code'**
  String get trScanQr;

  /// No description provided for @trSelectTicket.
  ///
  /// In en, this message translates to:
  /// **'Select a ticket'**
  String get trSelectTicket;

  /// No description provided for @trTransferN.
  ///
  /// In en, this message translates to:
  /// **'Transfer {n} tickets'**
  String trTransferN(String n);

  /// No description provided for @trTransfer1.
  ///
  /// In en, this message translates to:
  /// **'Transfer 1 ticket'**
  String get trTransfer1;

  /// No description provided for @trUnknownDate.
  ///
  /// In en, this message translates to:
  /// **'Unknown date'**
  String get trUnknownDate;

  /// No description provided for @trPendingStatus.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get trPendingStatus;

  /// No description provided for @trAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get trAccepted;

  /// No description provided for @trRejected.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get trRejected;

  /// No description provided for @trUnknown.
  ///
  /// In en, this message translates to:
  /// **'Unknown'**
  String get trUnknown;

  /// No description provided for @trDetails.
  ///
  /// In en, this message translates to:
  /// **'Transfer details'**
  String get trDetails;

  /// No description provided for @trEventCaps.
  ///
  /// In en, this message translates to:
  /// **'EVENT'**
  String get trEventCaps;

  /// No description provided for @trInfoCaps.
  ///
  /// In en, this message translates to:
  /// **'TRANSFER DETAILS'**
  String get trInfoCaps;

  /// No description provided for @trDate.
  ///
  /// In en, this message translates to:
  /// **'Transfer date'**
  String get trDate;

  /// No description provided for @trTicketCount.
  ///
  /// In en, this message translates to:
  /// **'Number of tickets'**
  String get trTicketCount;

  /// No description provided for @trTransferredCaps.
  ///
  /// In en, this message translates to:
  /// **'TRANSFERRED TICKETS · {length}'**
  String trTransferredCaps(String length);

  /// No description provided for @trUnknownNumber.
  ///
  /// In en, this message translates to:
  /// **'Unknown No.'**
  String get trUnknownNumber;

  /// No description provided for @trSeatLine2.
  ///
  /// In en, this message translates to:
  /// **'Gate {porte} • Sector {secteur} • Seat {place}'**
  String trSeatLine2(String porte, String secteur, String place);

  /// No description provided for @trMustRegisterFirst.
  ///
  /// In en, this message translates to:
  /// **' - The user must sign up first'**
  String get trMustRegisterFirst;

  /// No description provided for @trServerError.
  ///
  /// In en, this message translates to:
  /// **'Server error: {statusCode}'**
  String trServerError(String statusCode);

  /// No description provided for @homeVersionLine.
  ///
  /// In en, this message translates to:
  /// **'Current version: {currentAppVersion}  •  Required: {versionRequired}'**
  String homeVersionLine(String currentAppVersion, String versionRequired);

  /// No description provided for @homeSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get homeSeeAll;

  /// No description provided for @homeNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get homeNews;

  /// No description provided for @homeWalletTagline.
  ///
  /// In en, this message translates to:
  /// **'Pay · Transfer · Top up'**
  String get homeWalletTagline;

  /// No description provided for @home24OffersCaps.
  ///
  /// In en, this message translates to:
  /// **'24 LISTINGS'**
  String get home24OffersCaps;

  /// No description provided for @homeStand.
  ///
  /// In en, this message translates to:
  /// **'Stand'**
  String get homeStand;

  /// No description provided for @homePitch.
  ///
  /// In en, this message translates to:
  /// **'Pitch side'**
  String get homePitch;

  /// No description provided for @homeNew2627.
  ///
  /// In en, this message translates to:
  /// **'NEW 26/27'**
  String get homeNew2627;

  /// No description provided for @homeKappaJerseys.
  ///
  /// In en, this message translates to:
  /// **'Official Kappa jerseys'**
  String get homeKappaJerseys;

  /// No description provided for @homeVipTicketCaps.
  ///
  /// In en, this message translates to:
  /// **'VIP TICKET TO WIN'**
  String get homeVipTicketCaps;

  /// No description provided for @homeQuizVoteCaps.
  ///
  /// In en, this message translates to:
  /// **'QUIZ · MAN OF THE MATCH VOTE'**
  String get homeQuizVoteCaps;

  /// No description provided for @homeBrandText.
  ///
  /// In en, this message translates to:
  /// **'The lifestyle collection on wacofficialbrand.com'**
  String get homeBrandText;

  /// No description provided for @homeSaleOpenCaps.
  ///
  /// In en, this message translates to:
  /// **'SALE OPEN'**
  String get homeSaleOpenCaps;

  /// No description provided for @homeSaleClosedCaps.
  ///
  /// In en, this message translates to:
  /// **'SALE CLOSED'**
  String get homeSaleClosedCaps;

  /// No description provided for @homeNewsOfficialCaps.
  ///
  /// In en, this message translates to:
  /// **'NEWS · OFFICIAL PAGE'**
  String get homeNewsOfficialCaps;

  /// No description provided for @homeSeeNews.
  ///
  /// In en, this message translates to:
  /// **'See the news'**
  String get homeSeeNews;

  /// No description provided for @homeVisitPage.
  ///
  /// In en, this message translates to:
  /// **'Visit the page'**
  String get homeVisitPage;

  /// No description provided for @homeClose.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get homeClose;

  /// No description provided for @nwLink.
  ///
  /// In en, this message translates to:
  /// **'Link'**
  String get nwLink;

  /// No description provided for @nwRefresh.
  ///
  /// In en, this message translates to:
  /// **'Refresh'**
  String get nwRefresh;

  /// No description provided for @nwOpenInBrowser.
  ///
  /// In en, this message translates to:
  /// **'Open in browser'**
  String get nwOpenInBrowser;

  /// No description provided for @nwExternalLink.
  ///
  /// In en, this message translates to:
  /// **'External link'**
  String get nwExternalLink;

  /// No description provided for @nwVideoLoadError.
  ///
  /// In en, this message translates to:
  /// **'Video loading error'**
  String get nwVideoLoadError;

  /// No description provided for @nwVideo.
  ///
  /// In en, this message translates to:
  /// **'Video'**
  String get nwVideo;

  /// No description provided for @nwCannotLoadVideo.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the video'**
  String get nwCannotLoadVideo;

  /// No description provided for @nwNoVideo.
  ///
  /// In en, this message translates to:
  /// **'No video available'**
  String get nwNoVideo;

  /// No description provided for @nwFullscreen.
  ///
  /// In en, this message translates to:
  /// **'Full screen'**
  String get nwFullscreen;

  /// No description provided for @nwLoadingVideo.
  ///
  /// In en, this message translates to:
  /// **'Loading video...'**
  String get nwLoadingVideo;

  /// No description provided for @nwNoDescription.
  ///
  /// In en, this message translates to:
  /// **'No description'**
  String get nwNoDescription;

  /// No description provided for @nwErrorCode.
  ///
  /// In en, this message translates to:
  /// **'Error: {statusCode}'**
  String nwErrorCode(String statusCode);

  /// No description provided for @nwErrorX.
  ///
  /// In en, this message translates to:
  /// **'Error: {e}'**
  String nwErrorX(String e);

  /// No description provided for @nwYears.
  ///
  /// In en, this message translates to:
  /// **'{y} years'**
  String nwYears(String y);

  /// No description provided for @nwYear.
  ///
  /// In en, this message translates to:
  /// **'{y} year'**
  String nwYear(String y);

  /// No description provided for @nwMonths.
  ///
  /// In en, this message translates to:
  /// **'{v} months'**
  String nwMonths(String v);

  /// No description provided for @nwDays.
  ///
  /// In en, this message translates to:
  /// **'{inDays} days'**
  String nwDays(String inDays);

  /// No description provided for @nwDay.
  ///
  /// In en, this message translates to:
  /// **'{inDays} day'**
  String nwDay(String inDays);

  /// No description provided for @nwJustNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get nwJustNow;

  /// No description provided for @nwWydadNews.
  ///
  /// In en, this message translates to:
  /// **'Wydad news'**
  String get nwWydadNews;

  /// No description provided for @nwSearchNews.
  ///
  /// In en, this message translates to:
  /// **'Search the news...'**
  String get nwSearchNews;

  /// No description provided for @nwLoadError.
  ///
  /// In en, this message translates to:
  /// **'Loading error'**
  String get nwLoadError;

  /// No description provided for @nwCannotLoadNews.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the news'**
  String get nwCannotLoadNews;

  /// No description provided for @nwNoNews.
  ///
  /// In en, this message translates to:
  /// **'No news found'**
  String get nwNoNews;

  /// No description provided for @nwNoResultFor.
  ///
  /// In en, this message translates to:
  /// **'No results for \"{searchQuery}\"'**
  String nwNoResultFor(String searchQuery);

  /// No description provided for @nwNoPostsYet.
  ///
  /// In en, this message translates to:
  /// **'The Wydad page has not published any news yet'**
  String get nwNoPostsYet;

  /// No description provided for @nwClearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get nwClearSearch;

  /// No description provided for @nwNewsItem.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get nwNewsItem;

  /// No description provided for @nwOfficialPage.
  ///
  /// In en, this message translates to:
  /// **'Official Wydad page'**
  String get nwOfficialPage;

  /// No description provided for @nwPhotos.
  ///
  /// In en, this message translates to:
  /// **'Photos'**
  String get nwPhotos;

  /// No description provided for @nwSeeOnFacebook.
  ///
  /// In en, this message translates to:
  /// **'See on Facebook'**
  String get nwSeeOnFacebook;

  /// No description provided for @qzQuiz.
  ///
  /// In en, this message translates to:
  /// **'Quiz'**
  String get qzQuiz;

  /// No description provided for @qzCorrectAnswerX.
  ///
  /// In en, this message translates to:
  /// **'Correct answer: {qcorrectAnswer}'**
  String qzCorrectAnswerX(String qcorrectAnswer);

  /// No description provided for @qzLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading quiz...'**
  String get qzLoading;

  /// No description provided for @qzQuestionXofY.
  ///
  /// In en, this message translates to:
  /// **'Question {currentQuestionIndex1} / {length}'**
  String qzQuestionXofY(String currentQuestionIndex1, String length);

  /// No description provided for @qzToday.
  ///
  /// In en, this message translates to:
  /// **'Quiz of the day'**
  String get qzToday;

  /// No description provided for @qzNQuestionsClub.
  ///
  /// In en, this message translates to:
  /// **'{length} questions about the club'**
  String qzNQuestionsClub(String length);

  /// No description provided for @qzNQuestions.
  ///
  /// In en, this message translates to:
  /// **'{length} questions'**
  String qzNQuestions(String length);

  /// No description provided for @qzRewards.
  ///
  /// In en, this message translates to:
  /// **'Rewards'**
  String get qzRewards;

  /// No description provided for @qzQuestions.
  ///
  /// In en, this message translates to:
  /// **'Questions'**
  String get qzQuestions;

  /// No description provided for @qzPerQuestion.
  ///
  /// In en, this message translates to:
  /// **'Per question'**
  String get qzPerQuestion;

  /// No description provided for @qzDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get qzDuration;

  /// No description provided for @qzCorrectAnswer.
  ///
  /// In en, this message translates to:
  /// **'Correct answer'**
  String get qzCorrectAnswer;

  /// No description provided for @qzYourAnswer.
  ///
  /// In en, this message translates to:
  /// **'Your answer'**
  String get qzYourAnswer;

  /// No description provided for @qzAnswerFast.
  ///
  /// In en, this message translates to:
  /// **'Answer quickly: the faster you are, the more points you earn.'**
  String get qzAnswerFast;

  /// No description provided for @qzCorrectAnswers.
  ///
  /// In en, this message translates to:
  /// **'correct answers'**
  String get qzCorrectAnswers;

  /// No description provided for @qzPlusPoints.
  ///
  /// In en, this message translates to:
  /// **'+{score30} points'**
  String qzPlusPoints(String score30);

  /// No description provided for @qzInDraw.
  ///
  /// In en, this message translates to:
  /// **'You are entered in the draw'**
  String get qzInDraw;

  /// No description provided for @qz2Tickets.
  ///
  /// In en, this message translates to:
  /// **'2 tickets for the next match'**
  String get qz2Tickets;

  /// No description provided for @qzBackHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get qzBackHome;

  /// No description provided for @qzScoreSaved.
  ///
  /// In en, this message translates to:
  /// **'Score saved · {yourScoreOf} {score}/{length}'**
  String qzScoreSaved(String yourScoreOf, String score, String length);

  /// No description provided for @qzNewTomorrow.
  ///
  /// In en, this message translates to:
  /// **'New quiz tomorrow at 12:00'**
  String get qzNewTomorrow;

  /// No description provided for @cbCustomer.
  ///
  /// In en, this message translates to:
  /// **'Customer'**
  String get cbCustomer;

  /// No description provided for @cbServiceUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Service temporarily unavailable.'**
  String get cbServiceUnavailable;

  /// No description provided for @cbConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Connection error. Check your network.'**
  String get cbConnectionError;

  /// No description provided for @cbGreeting.
  ///
  /// In en, this message translates to:
  /// **'I am the PMG ticketing advisor, please describe your problem.'**
  String get cbGreeting;

  /// No description provided for @cbSendFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to send the message.'**
  String get cbSendFailed;

  /// No description provided for @cbAdvisorUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Advisor unavailable'**
  String get cbAdvisorUnavailable;

  /// No description provided for @cbHours.
  ///
  /// In en, this message translates to:
  /// **'Our advisors are available from 9 am to 11 pm. Please try again during opening hours.'**
  String get cbHours;

  /// No description provided for @cbEnded.
  ///
  /// In en, this message translates to:
  /// **'Conversation ended'**
  String get cbEnded;

  /// No description provided for @cbEndedText.
  ///
  /// In en, this message translates to:
  /// **'The advisor has ended the conversation. Thank you for your visit.'**
  String get cbEndedText;

  /// No description provided for @cbAdvisor.
  ///
  /// In en, this message translates to:
  /// **'Advisor'**
  String get cbAdvisor;

  /// No description provided for @cbAssistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get cbAssistant;

  /// No description provided for @cbOnline.
  ///
  /// In en, this message translates to:
  /// **'Online'**
  String get cbOnline;

  /// No description provided for @cbWriteMessage.
  ///
  /// In en, this message translates to:
  /// **'Write a message...'**
  String get cbWriteMessage;

  /// No description provided for @bqMainPartner.
  ///
  /// In en, this message translates to:
  /// **'Main partner'**
  String get bqMainPartner;

  /// No description provided for @bqOfficialPartner.
  ///
  /// In en, this message translates to:
  /// **'Official partner'**
  String get bqOfficialPartner;

  /// No description provided for @bqOfficialBrand.
  ///
  /// In en, this message translates to:
  /// **'Official brand'**
  String get bqOfficialBrand;

  /// No description provided for @bqOfficialKit.
  ///
  /// In en, this message translates to:
  /// **'Official kit supplier · Official WAC Store'**
  String get bqOfficialKit;

  /// No description provided for @bqLeavingApp.
  ///
  /// In en, this message translates to:
  /// **'You are leaving the WAC app to open the {nom} website.'**
  String bqLeavingApp(String nom);

  /// No description provided for @bqSiteUnavailable.
  ///
  /// In en, this message translates to:
  /// **'The {nom} website is not available yet.'**
  String bqSiteUnavailable(String nom);

  /// No description provided for @bqOpenSite.
  ///
  /// In en, this message translates to:
  /// **'Open the website'**
  String get bqOpenSite;

  /// No description provided for @bqStayInApp.
  ///
  /// In en, this message translates to:
  /// **'Stay in the app'**
  String get bqStayInApp;

  /// No description provided for @bqWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to the Wydad Store. Find the club’s official shops and our partners’ offers.'**
  String get bqWelcome;

  /// No description provided for @bqWacStoresCaps.
  ///
  /// In en, this message translates to:
  /// **'WAC STORES'**
  String get bqWacStoresCaps;

  /// No description provided for @bqIconView.
  ///
  /// In en, this message translates to:
  /// **'Icon view'**
  String get bqIconView;

  /// No description provided for @bqBannerView.
  ///
  /// In en, this message translates to:
  /// **'Banner view'**
  String get bqBannerView;

  /// No description provided for @bqOurPartnersCaps.
  ///
  /// In en, this message translates to:
  /// **'OUR PARTNERS'**
  String get bqOurPartnersCaps;

  /// No description provided for @bqPartnersLoadFailed.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the partners.'**
  String get bqPartnersLoadFailed;

  /// No description provided for @smSeatDetails.
  ///
  /// In en, this message translates to:
  /// **'Seat details'**
  String get smSeatDetails;

  /// No description provided for @smNumber.
  ///
  /// In en, this message translates to:
  /// **'Number'**
  String get smNumber;

  /// No description provided for @smBuySeat.
  ///
  /// In en, this message translates to:
  /// **'Buy this seat'**
  String get smBuySeat;

  /// No description provided for @smSeatReserved.
  ///
  /// In en, this message translates to:
  /// **'This seat is reserved'**
  String get smSeatReserved;

  /// No description provided for @smSeatUnavailable.
  ///
  /// In en, this message translates to:
  /// **'This seat is not available'**
  String get smSeatUnavailable;

  /// No description provided for @smSold.
  ///
  /// In en, this message translates to:
  /// **'Sold'**
  String get smSold;

  /// No description provided for @smSelected.
  ///
  /// In en, this message translates to:
  /// **'Selected'**
  String get smSelected;

  /// No description provided for @smSeatAdded.
  ///
  /// In en, this message translates to:
  /// **'Seat {label} added to cart'**
  String smSeatAdded(String label);

  /// No description provided for @smChooseSeat.
  ///
  /// In en, this message translates to:
  /// **'Choose your seat'**
  String get smChooseSeat;

  /// No description provided for @epNamePlaceholder.
  ///
  /// In en, this message translates to:
  /// **'[FIRST LAST NAME]'**
  String get epNamePlaceholder;

  /// No description provided for @prSlide1Title.
  ///
  /// In en, this message translates to:
  /// **'Your matches, in your pocket'**
  String get prSlide1Title;

  /// No description provided for @prSlide1Text.
  ///
  /// In en, this message translates to:
  /// **'Tickets, resale and QR code in one place.'**
  String get prSlide1Text;

  /// No description provided for @prSlide2Title.
  ///
  /// In en, this message translates to:
  /// **'Pay for everything, everywhere'**
  String get prSlide2Title;

  /// No description provided for @prSlide2Text.
  ///
  /// In en, this message translates to:
  /// **'Top up, transfer and pay in one tap.'**
  String get prSlide2Text;

  /// No description provided for @prSlide3Title.
  ///
  /// In en, this message translates to:
  /// **'Live every match'**
  String get prSlide3Title;

  /// No description provided for @prSlide3Text.
  ///
  /// In en, this message translates to:
  /// **'Vote, play and win tickets.'**
  String get prSlide3Text;

  /// No description provided for @prSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get prSkip;

  /// No description provided for @prNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get prNext;

  /// No description provided for @prHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'I already have an account'**
  String get prHaveAccount;

  /// No description provided for @prContinueNoAccount.
  ///
  /// In en, this message translates to:
  /// **'Continue without an account'**
  String get prContinueNoAccount;

  /// No description provided for @fmGoalkeeper.
  ///
  /// In en, this message translates to:
  /// **'Goalkeeper'**
  String get fmGoalkeeper;

  /// No description provided for @fmMorocco.
  ///
  /// In en, this message translates to:
  /// **'Morocco'**
  String get fmMorocco;

  /// No description provided for @fmCenterBack.
  ///
  /// In en, this message translates to:
  /// **'Centre-back'**
  String get fmCenterBack;

  /// No description provided for @fmNetherlands.
  ///
  /// In en, this message translates to:
  /// **'Netherlands'**
  String get fmNetherlands;

  /// No description provided for @fmBrazil.
  ///
  /// In en, this message translates to:
  /// **'Brazil'**
  String get fmBrazil;

  /// No description provided for @fmLeftBack.
  ///
  /// In en, this message translates to:
  /// **'Left-back'**
  String get fmLeftBack;

  /// No description provided for @fmRightBack.
  ///
  /// In en, this message translates to:
  /// **'Right-back'**
  String get fmRightBack;

  /// No description provided for @fmDefMid.
  ///
  /// In en, this message translates to:
  /// **'Defensive midfielder'**
  String get fmDefMid;

  /// No description provided for @fmCenterMid.
  ///
  /// In en, this message translates to:
  /// **'Central midfielder'**
  String get fmCenterMid;

  /// No description provided for @fmLeftWing.
  ///
  /// In en, this message translates to:
  /// **'Left winger'**
  String get fmLeftWing;

  /// No description provided for @fmRightWing.
  ///
  /// In en, this message translates to:
  /// **'Right winger'**
  String get fmRightWing;

  /// No description provided for @fmStriker.
  ///
  /// In en, this message translates to:
  /// **'Striker'**
  String get fmStriker;

  /// No description provided for @fmLineupCaps.
  ///
  /// In en, this message translates to:
  /// **'TEAM LINE-UP'**
  String get fmLineupCaps;

  /// No description provided for @fmSubstitute.
  ///
  /// In en, this message translates to:
  /// **'Substitute'**
  String get fmSubstitute;

  /// No description provided for @fmUnknownPlayer.
  ///
  /// In en, this message translates to:
  /// **'Unknown player'**
  String get fmUnknownPlayer;

  /// No description provided for @fmNationality.
  ///
  /// In en, this message translates to:
  /// **'Nationality'**
  String get fmNationality;

  /// No description provided for @fmAge.
  ///
  /// In en, this message translates to:
  /// **'Age'**
  String get fmAge;

  /// No description provided for @fmAgeYears.
  ///
  /// In en, this message translates to:
  /// **'{player} years'**
  String fmAgeYears(String player);

  /// No description provided for @fmRate.
  ///
  /// In en, this message translates to:
  /// **'Rate'**
  String get fmRate;

  /// No description provided for @fmReplace.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get fmReplace;

  /// No description provided for @fpPaymentFailed.
  ///
  /// In en, this message translates to:
  /// **'Payment failed'**
  String get fpPaymentFailed;

  /// No description provided for @fpPaymentFailedExcl.
  ///
  /// In en, this message translates to:
  /// **'Payment failed!'**
  String get fpPaymentFailedExcl;

  /// No description provided for @fpPaymentErrorText.
  ///
  /// In en, this message translates to:
  /// **'An error occurred during payment. Please try again.'**
  String get fpPaymentErrorText;

  /// No description provided for @fpBackToEvents.
  ///
  /// In en, this message translates to:
  /// **'Back to events'**
  String get fpBackToEvents;

  /// No description provided for @thEvent.
  ///
  /// In en, this message translates to:
  /// **'Event'**
  String get thEvent;

  /// No description provided for @ldLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading...'**
  String get ldLoading;

  /// No description provided for @fmAgeYears2.
  ///
  /// In en, this message translates to:
  /// **'{playerage} years'**
  String fmAgeYears2(String playerage);

  /// No description provided for @mnPlayer.
  ///
  /// In en, this message translates to:
  /// **'Player'**
  String get mnPlayer;

  /// No description provided for @swShowCode.
  ///
  /// In en, this message translates to:
  /// **'Show this code at the entrance. Brightness is increased automatically.'**
  String get swShowCode;

  /// No description provided for @swKickoffDH.
  ///
  /// In en, this message translates to:
  /// **'Kick-off in {inDays} d {remainder} h'**
  String swKickoffDH(String inDays, String remainder);

  /// No description provided for @swKickoffHM.
  ///
  /// In en, this message translates to:
  /// **'Kick-off in {inHours} h {remainder}'**
  String swKickoffHM(String inHours, String remainder);

  /// No description provided for @swKickoffM.
  ///
  /// In en, this message translates to:
  /// **'Kick-off in {inMinutes} min'**
  String swKickoffM(String inMinutes);

  /// No description provided for @swKickoffSoon.
  ///
  /// In en, this message translates to:
  /// **'Kick-off imminent'**
  String get swKickoffSoon;

  /// No description provided for @swHolder.
  ///
  /// In en, this message translates to:
  /// **'{holder} · Holder'**
  String swHolder(String holder);

  /// No description provided for @swAvailableIn.
  ///
  /// In en, this message translates to:
  /// **'Available in {remaining}'**
  String swAvailableIn(String remaining);

  /// No description provided for @swAccessCaps.
  ///
  /// In en, this message translates to:
  /// **'ENTRANCE'**
  String get swAccessCaps;

  /// No description provided for @swTicketXofY.
  ///
  /// In en, this message translates to:
  /// **'Ticket {currentIndex1} / {total}'**
  String swTicketXofY(String currentIndex1, String total);

  /// No description provided for @swIndividualTicket.
  ///
  /// In en, this message translates to:
  /// **'Each ticket is individual and admits one person only. Each accompanied child must have their own ticket.'**
  String get swIndividualTicket;

  /// No description provided for @swResellN.
  ///
  /// In en, this message translates to:
  /// **'Resell {length}'**
  String swResellN(String length);

  /// No description provided for @swResell.
  ///
  /// In en, this message translates to:
  /// **'Resell'**
  String get swResell;

  /// No description provided for @swResaleClosed.
  ///
  /// In en, this message translates to:
  /// **'Resale is closed (less than 2 h before the match).'**
  String get swResaleClosed;

  /// No description provided for @swNowOnSale.
  ///
  /// In en, this message translates to:
  /// **'Your tickets are now on sale on the Ticketplace!'**
  String get swNowOnSale;

  /// No description provided for @swMon.
  ///
  /// In en, this message translates to:
  /// **'Mon.'**
  String get swMon;

  /// No description provided for @swTue.
  ///
  /// In en, this message translates to:
  /// **'Tue.'**
  String get swTue;

  /// No description provided for @swWed.
  ///
  /// In en, this message translates to:
  /// **'Wed.'**
  String get swWed;

  /// No description provided for @swThu.
  ///
  /// In en, this message translates to:
  /// **'Thu.'**
  String get swThu;

  /// No description provided for @swFri.
  ///
  /// In en, this message translates to:
  /// **'Fri.'**
  String get swFri;

  /// No description provided for @swSat.
  ///
  /// In en, this message translates to:
  /// **'Sat.'**
  String get swSat;

  /// No description provided for @swSun.
  ///
  /// In en, this message translates to:
  /// **'Sun.'**
  String get swSun;

  /// No description provided for @swCountDHM.
  ///
  /// In en, this message translates to:
  /// **'{days}d {hours}h {minutes}min'**
  String swCountDHM(String days, String hours, String minutes);

  /// No description provided for @swCountHM.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}min'**
  String swCountHM(String hours, String minutes);

  /// No description provided for @swCountMS.
  ///
  /// In en, this message translates to:
  /// **'{minutes}min {seconds}s'**
  String swCountMS(String minutes, String seconds);

  /// No description provided for @swNothingToResell.
  ///
  /// In en, this message translates to:
  /// **'No ticket in this order can be resold.'**
  String get swNothingToResell;

  /// No description provided for @pfErrLoad.
  ///
  /// In en, this message translates to:
  /// **'Unable to load your profile.'**
  String get pfErrLoad;

  /// No description provided for @pfErrSave.
  ///
  /// In en, this message translates to:
  /// **'Your details could not be saved.'**
  String get pfErrSave;

  /// No description provided for @pfErrLogoutOthers.
  ///
  /// In en, this message translates to:
  /// **'The other devices could not be signed out.'**
  String get pfErrLogoutOthers;

  /// No description provided for @pfErrDelete.
  ///
  /// In en, this message translates to:
  /// **'Account deletion failed.'**
  String get pfErrDelete;

  /// No description provided for @pfAppLanguage.
  ///
  /// In en, this message translates to:
  /// **'App language'**
  String get pfAppLanguage;

  /// No description provided for @pfLangArabic.
  ///
  /// In en, this message translates to:
  /// **'Language: العربية. The app switches to right-to-left display.'**
  String get pfLangArabic;

  /// No description provided for @pfLangX.
  ///
  /// In en, this message translates to:
  /// **'Language: {value}.'**
  String pfLangX(String value);

  /// No description provided for @pfArabicRtl.
  ///
  /// In en, this message translates to:
  /// **'In Arabic, the whole app is displayed right to left.'**
  String get pfArabicRtl;

  /// No description provided for @pfLogoutQ.
  ///
  /// In en, this message translates to:
  /// **'Sign out?'**
  String get pfLogoutQ;

  /// No description provided for @pfLogoutText.
  ///
  /// In en, this message translates to:
  /// **'Your tickets stay on your account. To show them on match day, sign in again with your email and password.'**
  String get pfLogoutText;

  /// No description provided for @pfSignMeOut.
  ///
  /// In en, this message translates to:
  /// **'Sign me out'**
  String get pfSignMeOut;

  /// No description provided for @pfTermsSoon.
  ///
  /// In en, this message translates to:
  /// **'The terms of use will soon be available in the app.'**
  String get pfTermsSoon;

  /// No description provided for @pfProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get pfProfile;

  /// No description provided for @pfFanWac.
  ///
  /// In en, this message translates to:
  /// **'Fan · WAC'**
  String get pfFanWac;

  /// No description provided for @pfShareProfile.
  ///
  /// In en, this message translates to:
  /// **'Share my profile'**
  String get pfShareProfile;

  /// No description provided for @pfInfoSub.
  ///
  /// In en, this message translates to:
  /// **'Name, phone, ID, password'**
  String get pfInfoSub;

  /// No description provided for @pfSecurity.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get pfSecurity;

  /// No description provided for @pfSecuritySub.
  ///
  /// In en, this message translates to:
  /// **'Connected device, sign out other devices'**
  String get pfSecuritySub;

  /// No description provided for @pfPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get pfPreferences;

  /// No description provided for @pfNotifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get pfNotifications;

  /// No description provided for @pfPushWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'Push and WhatsApp'**
  String get pfPushWhatsapp;

  /// No description provided for @pfLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get pfLanguage;

  /// No description provided for @pfHelp.
  ///
  /// In en, this message translates to:
  /// **'Help'**
  String get pfHelp;

  /// No description provided for @pfHelpContact.
  ///
  /// In en, this message translates to:
  /// **'Help and contact'**
  String get pfHelpContact;

  /// No description provided for @pfHelpSub.
  ///
  /// In en, this message translates to:
  /// **'FAQ, WhatsApp, email'**
  String get pfHelpSub;

  /// No description provided for @pfTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms and privacy'**
  String get pfTerms;

  /// No description provided for @pfLogout.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get pfLogout;

  /// No description provided for @pfAppWac.
  ///
  /// In en, this message translates to:
  /// **'WAC app'**
  String get pfAppWac;

  /// No description provided for @pfAppVersion.
  ///
  /// In en, this message translates to:
  /// **'WAC app · version {version}'**
  String pfAppVersion(String version);

  /// No description provided for @pfIdX.
  ///
  /// In en, this message translates to:
  /// **'ID · WAC-{id}'**
  String pfIdX(String id);

  /// No description provided for @pfQrText.
  ///
  /// In en, this message translates to:
  /// **'Have someone close to you scan this code to transfer you a ticket. You will then need to accept the transfer.'**
  String get pfQrText;

  /// No description provided for @pfShareIdText.
  ///
  /// In en, this message translates to:
  /// **'Hello, to send me tickets through the Wydad Ticketing app, please use the following email address: {mail}'**
  String pfShareIdText(String mail);

  /// No description provided for @pfShareId.
  ///
  /// In en, this message translates to:
  /// **'Share my ID'**
  String get pfShareId;

  /// No description provided for @pfEnterFirstName.
  ///
  /// In en, this message translates to:
  /// **'Enter your first name.'**
  String get pfEnterFirstName;

  /// No description provided for @pfEnterLastName.
  ///
  /// In en, this message translates to:
  /// **'Enter your last name.'**
  String get pfEnterLastName;

  /// No description provided for @pfMoroccanNumber.
  ///
  /// In en, this message translates to:
  /// **'9-digit Moroccan number.'**
  String get pfMoroccanNumber;

  /// No description provided for @pfCinFormat.
  ///
  /// In en, this message translates to:
  /// **'Expected format: 1 or 2 letters then digits, e.g. BK123456.'**
  String get pfCinFormat;

  /// No description provided for @pfEnterCurrentPw.
  ///
  /// In en, this message translates to:
  /// **'Enter your current password.'**
  String get pfEnterCurrentPw;

  /// No description provided for @pfPwRules.
  ///
  /// In en, this message translates to:
  /// **'At least 8 characters, with an uppercase letter and a digit.'**
  String get pfPwRules;

  /// No description provided for @pfPwDifferent.
  ///
  /// In en, this message translates to:
  /// **'Choose a password different from the current one.'**
  String get pfPwDifferent;

  /// No description provided for @pfSavedWithPw.
  ///
  /// In en, this message translates to:
  /// **'Details and password saved.'**
  String get pfSavedWithPw;

  /// No description provided for @pfSaved.
  ///
  /// In en, this message translates to:
  /// **'Details saved.'**
  String get pfSaved;

  /// No description provided for @pfEmailLocked.
  ///
  /// In en, this message translates to:
  /// **'The email cannot be changed. '**
  String get pfEmailLocked;

  /// No description provided for @pfContactSupport.
  ///
  /// In en, this message translates to:
  /// **'Contact support'**
  String get pfContactSupport;

  /// No description provided for @pfIdCardNumber.
  ///
  /// In en, this message translates to:
  /// **'National ID number'**
  String get pfIdCardNumber;

  /// No description provided for @pfPassword.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get pfPassword;

  /// No description provided for @pfCurrentPassword.
  ///
  /// In en, this message translates to:
  /// **'Current password'**
  String get pfCurrentPassword;

  /// No description provided for @pfNewPassword.
  ///
  /// In en, this message translates to:
  /// **'New password'**
  String get pfNewPassword;

  /// No description provided for @pf8Chars.
  ///
  /// In en, this message translates to:
  /// **'8 characters minimum'**
  String get pf8Chars;

  /// No description provided for @pfLeaveEmpty.
  ///
  /// In en, this message translates to:
  /// **'Leave these fields empty if you are not changing your password.'**
  String get pfLeaveEmpty;

  /// No description provided for @pfSave.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get pfSave;

  /// No description provided for @pfDeleteQ.
  ///
  /// In en, this message translates to:
  /// **'Delete my account?'**
  String get pfDeleteQ;

  /// No description provided for @pfDeleteText.
  ///
  /// In en, this message translates to:
  /// **'Deletion is permanent. Your upcoming tickets and your Ticketplace listings will be lost. Your Wydad Pay must be closed separately.'**
  String get pfDeleteText;

  /// No description provided for @pfPwToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Enter your password to confirm'**
  String get pfPwToConfirm;

  /// No description provided for @pfDeletePermanently.
  ///
  /// In en, this message translates to:
  /// **'Delete permanently'**
  String get pfDeletePermanently;

  /// No description provided for @pfEnterPwToConfirm.
  ///
  /// In en, this message translates to:
  /// **'Enter your password to confirm.'**
  String get pfEnterPwToConfirm;

  /// No description provided for @pfSecurityIntro.
  ///
  /// In en, this message translates to:
  /// **'Manage your account security and active sessions.'**
  String get pfSecurityIntro;

  /// No description provided for @pfOneDevice1.
  ///
  /// In en, this message translates to:
  /// **'Your account can only be signed in on '**
  String get pfOneDevice1;

  /// No description provided for @pfOneDevice2.
  ///
  /// In en, this message translates to:
  /// **'one phone at a time'**
  String get pfOneDevice2;

  /// No description provided for @pfOneDevice3.
  ///
  /// In en, this message translates to:
  /// **'. Signing in on another phone signs this one out.'**
  String get pfOneDevice3;

  /// No description provided for @pfConnectedDevice.
  ///
  /// In en, this message translates to:
  /// **'Connected device'**
  String get pfConnectedDevice;

  /// No description provided for @pfThisDevice.
  ///
  /// In en, this message translates to:
  /// **'This device'**
  String get pfThisDevice;

  /// No description provided for @pfDeviceThis.
  ///
  /// In en, this message translates to:
  /// **'{device} · this device'**
  String pfDeviceThis(String device);

  /// No description provided for @pfActiveSession.
  ///
  /// In en, this message translates to:
  /// **'Active session'**
  String get pfActiveSession;

  /// No description provided for @pfConnectedSince.
  ///
  /// In en, this message translates to:
  /// **'Signed in since {since}'**
  String pfConnectedSince(String since);

  /// No description provided for @pfLogoutOthersTitle.
  ///
  /// In en, this message translates to:
  /// **'Sign out of other devices'**
  String get pfLogoutOthersTitle;

  /// No description provided for @pfLogoutOthersText.
  ///
  /// In en, this message translates to:
  /// **'Ends all your active sessions on other phones and browsers.'**
  String get pfLogoutOthersText;

  /// No description provided for @pfOthersClosed.
  ///
  /// In en, this message translates to:
  /// **'All other sessions have been closed.'**
  String get pfOthersClosed;

  /// No description provided for @pfLogoutOthersBtn.
  ///
  /// In en, this message translates to:
  /// **'Sign out other devices'**
  String get pfLogoutOthersBtn;

  /// No description provided for @pfChangePw.
  ///
  /// In en, this message translates to:
  /// **'Change my password'**
  String get pfChangePw;

  /// No description provided for @pfChangePwSub.
  ///
  /// In en, this message translates to:
  /// **'Current password, then new one'**
  String get pfChangePwSub;

  /// No description provided for @pfDeleteAccount.
  ///
  /// In en, this message translates to:
  /// **'Delete my account'**
  String get pfDeleteAccount;

  /// No description provided for @pfChannels.
  ///
  /// In en, this message translates to:
  /// **'Channels'**
  String get pfChannels;

  /// No description provided for @pfPush.
  ///
  /// In en, this message translates to:
  /// **'Push notifications'**
  String get pfPush;

  /// No description provided for @pfOnThisPhone.
  ///
  /// In en, this message translates to:
  /// **'On this phone'**
  String get pfOnThisPhone;

  /// No description provided for @pfWhatsapp.
  ///
  /// In en, this message translates to:
  /// **'WhatsApp'**
  String get pfWhatsapp;

  /// No description provided for @pfWaSub.
  ///
  /// In en, this message translates to:
  /// **'Ticket sale openings only'**
  String get pfWaSub;

  /// No description provided for @pfNotifyMeOf.
  ///
  /// In en, this message translates to:
  /// **'Notify me about'**
  String get pfNotifyMeOf;

  /// No description provided for @pfSaleOpenings.
  ///
  /// In en, this message translates to:
  /// **'Ticket sale openings'**
  String get pfSaleOpenings;

  /// No description provided for @pfAsSoonOnSale.
  ///
  /// In en, this message translates to:
  /// **'As soon as a match goes on sale'**
  String get pfAsSoonOnSale;

  /// No description provided for @pfMatchDay.
  ///
  /// In en, this message translates to:
  /// **'Match day reminders'**
  String get pfMatchDay;

  /// No description provided for @pfMatchDaySub.
  ///
  /// In en, this message translates to:
  /// **'QR code available, gates opening'**
  String get pfMatchDaySub;

  /// No description provided for @pfTpSub.
  ///
  /// In en, this message translates to:
  /// **'Your sales and purchases'**
  String get pfTpSub;

  /// No description provided for @pfPaySub.
  ///
  /// In en, this message translates to:
  /// **'Transactions on your wallet'**
  String get pfPaySub;

  /// No description provided for @pfNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get pfNews;

  /// No description provided for @pfNewsSub.
  ///
  /// In en, this message translates to:
  /// **'The club’s big news'**
  String get pfNewsSub;

  /// No description provided for @pfFzSub.
  ///
  /// In en, this message translates to:
  /// **'Quizzes, votes and contests'**
  String get pfFzSub;

  /// No description provided for @pfFaq1Q.
  ///
  /// In en, this message translates to:
  /// **'How do I buy a ticket?'**
  String get pfFaq1Q;

  /// No description provided for @pfFaq1A.
  ///
  /// In en, this message translates to:
  /// **'In Events, tap “Book” on the match card, choose the category and number of tickets (4 maximum per match), then pay with Wydad Pay, card or at an agency.'**
  String get pfFaq1A;

  /// No description provided for @pfFaq2Q.
  ///
  /// In en, this message translates to:
  /// **'How do I resell a ticket?'**
  String get pfFaq2Q;

  /// No description provided for @pfFaq2A.
  ///
  /// In en, this message translates to:
  /// **'Open “My tickets” on the match card, choose the order then “Resell tickets”. You need a Wydad Pay: the money is paid into it as soon as it sells.'**
  String get pfFaq2A;

  /// No description provided for @pfFaq3Q.
  ///
  /// In en, this message translates to:
  /// **'How do I receive a ticket from someone?'**
  String get pfFaq3Q;

  /// No description provided for @pfFaq3A.
  ///
  /// In en, this message translates to:
  /// **'In Profile, tap “Share my profile” and have your QR code scanned. You then accept the transfer.'**
  String get pfFaq3A;

  /// No description provided for @pfFaq4Q.
  ///
  /// In en, this message translates to:
  /// **'I was signed out: my account is open on another phone'**
  String get pfFaq4Q;

  /// No description provided for @pfFaq4A.
  ///
  /// In en, this message translates to:
  /// **'An account can only be signed in on one phone. Sign in again; if it wasn’t you, change your password in Security.'**
  String get pfFaq4A;

  /// No description provided for @pfFaq5Q.
  ///
  /// In en, this message translates to:
  /// **'I forgot my password'**
  String get pfFaq5Q;

  /// No description provided for @pfFaq5A.
  ///
  /// In en, this message translates to:
  /// **'On the sign-in screen, tap “Forgot password?”: a reset code is sent to your email.'**
  String get pfFaq5A;

  /// No description provided for @pfContactSoon.
  ///
  /// In en, this message translates to:
  /// **'This contact will be available soon. Use the assistant in the meantime.'**
  String get pfContactSoon;

  /// No description provided for @pfReplyDaytime.
  ///
  /// In en, this message translates to:
  /// **'Reply during the day'**
  String get pfReplyDaytime;

  /// No description provided for @pfWithin48h.
  ///
  /// In en, this message translates to:
  /// **'Within 48 h'**
  String get pfWithin48h;

  /// No description provided for @pfImmediate.
  ///
  /// In en, this message translates to:
  /// **'Immediate'**
  String get pfImmediate;

  /// No description provided for @pfFaq.
  ///
  /// In en, this message translates to:
  /// **'Frequently asked questions'**
  String get pfFaq;

  /// No description provided for @pfAlreadyTitle.
  ///
  /// In en, this message translates to:
  /// **'You are already signed in on another phone'**
  String get pfAlreadyTitle;

  /// No description provided for @pfAlreadyText.
  ///
  /// In en, this message translates to:
  /// **'Your account can only be open on one phone at a time.'**
  String get pfAlreadyText;

  /// No description provided for @pfAlreadyNote.
  ///
  /// In en, this message translates to:
  /// **'Sign out on the other phone (Profile › Sign out), then try again here. Don’t have the other phone anymore? Reset your password.'**
  String get pfAlreadyNote;

  /// No description provided for @pfRetryLogin.
  ///
  /// In en, this message translates to:
  /// **'Try signing in again'**
  String get pfRetryLogin;

  /// No description provided for @pfForgotPw.
  ///
  /// In en, this message translates to:
  /// **'Forgot password?'**
  String get pfForgotPw;

  /// No description provided for @pfSignedOutTitle.
  ///
  /// In en, this message translates to:
  /// **'You have been signed out'**
  String get pfSignedOutTitle;

  /// No description provided for @pfSignedOutText.
  ///
  /// In en, this message translates to:
  /// **'Your account was opened on another phone, or your session expired.'**
  String get pfSignedOutText;

  /// No description provided for @pfNotYou.
  ///
  /// In en, this message translates to:
  /// **'Wasn’t you? Sign in again, then change your password: this will sign the other phone out.'**
  String get pfNotYou;

  /// No description provided for @pfSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'Sign in again'**
  String get pfSignInAgain;

  /// No description provided for @tpSeeEvents.
  ///
  /// In en, this message translates to:
  /// **'See events'**
  String get tpSeeEvents;

  /// No description provided for @pfTermsSub.
  ///
  /// In en, this message translates to:
  /// **'Terms of use and sale, personal data'**
  String get pfTermsSub;

  /// No description provided for @pfFaq4Q2.
  ///
  /// In en, this message translates to:
  /// **'My account is open on another phone, what should I do?'**
  String get pfFaq4Q2;

  /// No description provided for @pfFaq4A2.
  ///
  /// In en, this message translates to:
  /// **'Your account can only be signed in on one phone at a time. To sign in again: open Profile, then Security (in the app or on the website), enter your password and tap “Sign out other devices”. You can then sign in on this phone. Note: you can stay signed in on both the website and the app at the same time.'**
  String get pfFaq4A2;

  /// No description provided for @pfCguPreamble.
  ///
  /// In en, this message translates to:
  /// **'Preamble'**
  String get pfCguPreamble;

  /// No description provided for @pfCguP0.
  ///
  /// In en, this message translates to:
  /// **'The ticketing services of the official Wydad Athletic Club application (“the Application”) are provided by Play Management Group. By creating an account, you accept these terms. Confirming a payment constitutes irrevocable acceptance of these terms for the order concerned.'**
  String get pfCguP0;

  /// No description provided for @pfCgu1.
  ///
  /// In en, this message translates to:
  /// **'1 – General provisions'**
  String get pfCgu1;

  /// No description provided for @pfCgu1a.
  ///
  /// In en, this message translates to:
  /// **'1-1 Parties. Wydad Athletic Club (WAC) – Football Section, a public limited company, Avenue des Sports, Casablanca. Play Management Group (PMG), a company under Moroccan law, Casablanca Trade Register No. 553419, rue Soumaya, résidence Shehrazade 3, 5th floor, No. 22, Palmiers, Casablanca. PMG acts as the WAC’s intermediary for sales: these terms cover the sale and services of the Application, not the organisation of matches.'**
  String get pfCgu1a;

  /// No description provided for @pfCgu1b.
  ///
  /// In en, this message translates to:
  /// **'1-2 Purpose. To define the rights and obligations of the parties for the use of the Application and the remote purchase of WAC tickets and season passes.'**
  String get pfCgu1b;

  /// No description provided for @pfCgu1c.
  ///
  /// In en, this message translates to:
  /// **'1-3 Amendment. PMG and the WAC may amend these terms at any time; the Member is informed in the Application. The applicable terms are those in force on the date of the order. The invalidity of one clause does not affect the others.'**
  String get pfCgu1c;

  /// No description provided for @pfCgu2.
  ///
  /// In en, this message translates to:
  /// **'2 – Account'**
  String get pfCgu2;

  /// No description provided for @pfCgu2a.
  ///
  /// In en, this message translates to:
  /// **'2-1 Creation. Buying, reselling, transfers and Wydad Pay require an account. Without an account, the Application lets you browse the news, the calendar and the Store. The Member provides a first and last name matching their ID, as tickets are nominative. The email address is used as the login and can only be changed by support.'**
  String get pfCgu2a;

  /// No description provided for @pfCgu2b.
  ///
  /// In en, this message translates to:
  /// **'2-2 One phone. An account can only be signed in on one phone at a time, but can be signed in on the Application and the website at the same time. To change phone, the Member signs out of other devices from Profile > Security, with their password.'**
  String get pfCgu2b;

  /// No description provided for @pfCgu2c.
  ///
  /// In en, this message translates to:
  /// **'2-3 Security. The Member keeps their password secret. Any operation carried out from their account is deemed to have been carried out by them.'**
  String get pfCgu2c;

  /// No description provided for @pfCgu2d.
  ///
  /// In en, this message translates to:
  /// **'2-4 Deletion and suspension. The Member can delete their account from Profile > Security; their upcoming tickets and active listings are then lost. PMG and the WAC may suspend an account in the event of fraud, resale outside the Ticketplace or breach of these terms.'**
  String get pfCgu2d;

  /// No description provided for @pfCgu3.
  ///
  /// In en, this message translates to:
  /// **'3 – Ticketing'**
  String get pfCgu3;

  /// No description provided for @pfCgu3a.
  ///
  /// In en, this message translates to:
  /// **'3-1 Order. The order is final once payment is confirmed, notified in the Application and by email. A Member holds a maximum of 4 tickets per match, including transfers and the Ticketplace. PMG and the WAC may refuse an order for legitimate reasons, notably abnormal quantities. For cash payment at an agency, tickets are reserved for 2 hours.'**
  String get pfCgu3a;

  /// No description provided for @pfCgu3b.
  ///
  /// In en, this message translates to:
  /// **'3-2 Ticket. The ticket is nominative and available only in the Application. Its QR code activates 3 hours before kick-off and refreshes regularly: a screenshot will not get you in. A ticket grants access only once; any exit is final.'**
  String get pfCgu3b;

  /// No description provided for @pfCgu3c.
  ///
  /// In en, this message translates to:
  /// **'3-3 Stadium access. ID matching the name on the ticket may be requested. The Member complies with the WAC regulations, the rules of the FRMF, the LNFP and the CAF and the safety instructions. Minors not accompanied by their guardian are not admitted.'**
  String get pfCgu3c;

  /// No description provided for @pfCgu3d.
  ///
  /// In en, this message translates to:
  /// **'3-4 Cancellation and refund. No right of withdrawal. A ticket is neither taken back, exchanged nor refunded, including if the phone is lost, unless the match is cancelled. In that case, only the ticket price is refunded to its holder, to the payment method used or to Wydad Pay, within a maximum of 30 days after the scheduled date. The Member is informed of any cancellation or change by notification and email.'**
  String get pfCgu3d;

  /// No description provided for @pfCgu3e.
  ///
  /// In en, this message translates to:
  /// **'3-5 Force majeure. The WAC is not liable in the event of force majeure or the act of a third party: bad weather, strikes, regulatory changes, ground suspension, decision of an authority, unavailability of the stadium.'**
  String get pfCgu3e;

  /// No description provided for @pfCgu4.
  ///
  /// In en, this message translates to:
  /// **'4 – Season pass'**
  String get pfCgu4;

  /// No description provided for @pfCgu4a.
  ///
  /// In en, this message translates to:
  /// **'The season pass card, available in the Application’s Wallet, gives access to WAC home matches in the Botola Pro Inwi for the season concerned. It is strictly personal and requires the subscriber’s identity and address to be known. Any fraud or breach of safety rules results in termination of the pass, without refund and without prejudice to prosecution. The WAC may adapt the use of season passes for exceptional events, without compensation.'**
  String get pfCgu4a;

  /// No description provided for @pfCgu5.
  ///
  /// In en, this message translates to:
  /// **'5 – Transfers and Ticketplace'**
  String get pfCgu5;

  /// No description provided for @pfCgu5a.
  ///
  /// In en, this message translates to:
  /// **'5-1 Resale. Any resale of a ticket outside the Ticketplace is prohibited; a ticket resold elsewhere may be cancelled without refund.'**
  String get pfCgu5a;

  /// No description provided for @pfCgu5b.
  ///
  /// In en, this message translates to:
  /// **'5-2 Transfer. A ticket can be transferred free of charge to another Member, who must accept it before kick-off; otherwise it returns to the sender, who can cancel as long as the transfer has not been accepted. Once accepted, a new ticket is issued in the recipient’s name.'**
  String get pfCgu5b;

  /// No description provided for @pfCgu5c.
  ///
  /// In en, this message translates to:
  /// **'5-3 Ticketplace. Official resale service between Members, reserved for tickets bought through official ticketing:'**
  String get pfCgu5c;

  /// No description provided for @pfCgu5d.
  ///
  /// In en, this message translates to:
  /// **'• the seller must have a Wydad Pay, into which the proceeds of the sale are paid;'**
  String get pfCgu5d;

  /// No description provided for @pfCgu5e.
  ///
  /// In en, this message translates to:
  /// **'• the price is between the price paid and twice that price;'**
  String get pfCgu5e;

  /// No description provided for @pfCgu5f.
  ///
  /// In en, this message translates to:
  /// **'• service fees: 5% deducted for the seller, 7% added for the buyer;'**
  String get pfCgu5f;

  /// No description provided for @pfCgu5g.
  ///
  /// In en, this message translates to:
  /// **'• the buyer has 10 minutes to pay; unsold listings are removed 2 hours before the match;'**
  String get pfCgu5g;

  /// No description provided for @pfCgu5h.
  ///
  /// In en, this message translates to:
  /// **'• a ticket bought on the Ticketplace cannot be resold.'**
  String get pfCgu5h;

  /// No description provided for @pfCgu6.
  ///
  /// In en, this message translates to:
  /// **'6 – Wydad Pay'**
  String get pfCgu6;

  /// No description provided for @pfCgu6a.
  ///
  /// In en, this message translates to:
  /// **'Wydad Pay is an electronic wallet offered with Chari Money, a licensed payment institution, under its own general terms accepted when opening the wallet. The wallet is linked to the Member’s phone number; every outgoing operation is confirmed with a PIN. Limits per operation depend on the verification level: 1,000, 4,000 or 20,000 MAD.'**
  String get pfCgu6a;

  /// No description provided for @pfCgu7.
  ///
  /// In en, this message translates to:
  /// **'7 – Store, Fan Zone and notifications'**
  String get pfCgu7;

  /// No description provided for @pfCgu7a.
  ///
  /// In en, this message translates to:
  /// **'7-1 Store. The Store’s shops are managed directly by our partners, under their own terms. For any complaint, the Member contacts the shop concerned directly.'**
  String get pfCgu7a;

  /// No description provided for @pfCgu7b.
  ///
  /// In en, this message translates to:
  /// **'7-2 Fan Zone. Games are free with no purchase necessary. Prizes are awarded according to each game’s rules and cannot be exchanged or resold.'**
  String get pfCgu7b;

  /// No description provided for @pfCgu7c.
  ///
  /// In en, this message translates to:
  /// **'7-3 Notifications. With the Member’s consent, the Application sends push and WhatsApp notifications, which can be changed in Profile > Notifications.'**
  String get pfCgu7c;

  /// No description provided for @pfCgu8.
  ///
  /// In en, this message translates to:
  /// **'8 – Price, payment and complaints'**
  String get pfCgu8;

  /// No description provided for @pfCgu8a.
  ///
  /// In en, this message translates to:
  /// **'8-1 Price. In dirhams, all taxes included; the price confirmed at the time of order is final.'**
  String get pfCgu8a;

  /// No description provided for @pfCgu8b.
  ///
  /// In en, this message translates to:
  /// **'8-2 Payment. By Wydad Pay, bank card or cash at an agency. Card payments are secured by the Centre Monétique Interbancaire (CMI). The Member guarantees that they are authorised to use the chosen payment method.'**
  String get pfCgu8b;

  /// No description provided for @pfCgu8c.
  ///
  /// In en, this message translates to:
  /// **'8-3 Complaints. Customer service: contact@wydadticketing.com, or Profile > Help and contact. Any error on a ticket must be reported within 48 hours.'**
  String get pfCgu8c;

  /// No description provided for @pfCgu8d.
  ///
  /// In en, this message translates to:
  /// **'8-4 Applicable law. Moroccan law; any dispute is submitted to the competent court.'**
  String get pfCgu8d;

  /// No description provided for @pfCgu9.
  ///
  /// In en, this message translates to:
  /// **'9 – Personal data'**
  String get pfCgu9;

  /// No description provided for @pfCgu9a.
  ///
  /// In en, this message translates to:
  /// **'The data collected (identity, email, phone, orders, tickets, transfers, resales, preferences, connected device) are used to manage the account, link each ticket to its holder, process payments and refunds, prevent fraud and inform the Member. They are intended for the WAC and PMG, and are passed on to technical and payment providers only to deliver the services.'**
  String get pfCgu9a;

  /// No description provided for @pfCgu9b.
  ///
  /// In en, this message translates to:
  /// **'In accordance with Law 09-08, you have the right to access, rectify and object to the processing of your personal data, which you can exercise from Profile > My details or at contact@wydadticketing.com. This processing has been declared to the CNDP under number D-GC-1279/2025.'**
  String get pfCgu9b;

  /// No description provided for @pfCgu9c.
  ///
  /// In en, this message translates to:
  /// **'The Application uses technical identifiers for the session, security and measuring how it works. The phone’s advertising identifiers are only used with the Member’s consent.'**
  String get pfCgu9c;

  /// No description provided for @pfTermsPdfSoon.
  ///
  /// In en, this message translates to:
  /// **'The PDF version of the terms will be available soon.'**
  String get pfTermsPdfSoon;

  /// No description provided for @pfTermsTitle.
  ///
  /// In en, this message translates to:
  /// **'General terms of use and sale'**
  String get pfTermsTitle;

  /// No description provided for @pfTermsDate.
  ///
  /// In en, this message translates to:
  /// **'In force as of 22/11/2026'**
  String get pfTermsDate;

  /// No description provided for @pfTermsQuestion.
  ///
  /// In en, this message translates to:
  /// **'Any questions? contact@wydadticketing.com'**
  String get pfTermsQuestion;

  /// No description provided for @pfWaMessage.
  ///
  /// In en, this message translates to:
  /// **'I’m contacting you from the Wydad Ticketing app.'**
  String get pfWaMessage;

  /// No description provided for @tpBaasFailed.
  ///
  /// In en, this message translates to:
  /// **'The card payment failed.'**
  String get tpBaasFailed;

  /// No description provided for @tpBaasCard.
  ///
  /// In en, this message translates to:
  /// **'Chari bank card'**
  String get tpBaasCard;

  /// No description provided for @tpBaasCardSub.
  ///
  /// In en, this message translates to:
  /// **'Visa, Mastercard · 3D Secure · saved cards'**
  String get tpBaasCardSub;

  /// No description provided for @tpBaas3ds.
  ///
  /// In en, this message translates to:
  /// **'3D Secure verification'**
  String get tpBaas3ds;

  /// No description provided for @tpNoPaymentMethod.
  ///
  /// In en, this message translates to:
  /// **'No payment method is available at the moment.'**
  String get tpNoPaymentMethod;

  /// No description provided for @bqKappaSoon.
  ///
  /// In en, this message translates to:
  /// **'The Kappa store will be available in the app soon. Stay tuned!'**
  String get bqKappaSoon;

  /// No description provided for @fzSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Play, vote and try to win your seats.'**
  String get fzSubtitle;

  /// No description provided for @fzLive.
  ///
  /// In en, this message translates to:
  /// **'LIVE'**
  String get fzLive;

  /// No description provided for @fzVoteOpen.
  ///
  /// In en, this message translates to:
  /// **'Voting open'**
  String get fzVoteOpen;

  /// No description provided for @fzMotmTitle.
  ///
  /// In en, this message translates to:
  /// **'Man of the match'**
  String get fzMotmTitle;

  /// No description provided for @fzMotmBadge.
  ///
  /// In en, this message translates to:
  /// **'AFTER EVERY MATCH'**
  String get fzMotmBadge;

  /// No description provided for @fzMotmSub.
  ///
  /// In en, this message translates to:
  /// **'Elect the best player of the match'**
  String get fzMotmSub;

  /// No description provided for @fzVoteNow.
  ///
  /// In en, this message translates to:
  /// **'Vote now'**
  String get fzVoteNow;

  /// No description provided for @fzSeeResults.
  ///
  /// In en, this message translates to:
  /// **'See results'**
  String get fzSeeResults;

  /// No description provided for @fzVote.
  ///
  /// In en, this message translates to:
  /// **'Vote'**
  String get fzVote;

  /// No description provided for @fzQuizTitle.
  ///
  /// In en, this message translates to:
  /// **'Quiz of the day'**
  String get fzQuizTitle;

  /// No description provided for @fzQuizBadge.
  ///
  /// In en, this message translates to:
  /// **'TEST YOURSELF'**
  String get fzQuizBadge;

  /// No description provided for @fzQuizSub.
  ///
  /// In en, this message translates to:
  /// **'Questions about the club'**
  String get fzQuizSub;

  /// No description provided for @fzPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get fzPlay;

  /// No description provided for @fzPotmTitle.
  ///
  /// In en, this message translates to:
  /// **'Player of the month'**
  String get fzPotmTitle;

  /// No description provided for @fzPotmBadge.
  ///
  /// In en, this message translates to:
  /// **'VOTE · {month}'**
  String fzPotmBadge(String month);

  /// No description provided for @fzPotmSub.
  ///
  /// In en, this message translates to:
  /// **'Vote for your player of the month'**
  String get fzPotmSub;

  /// No description provided for @fzPotmSoon.
  ///
  /// In en, this message translates to:
  /// **'Player of the month voting is coming to the app very soon.'**
  String get fzPotmSoon;

  /// No description provided for @fzMoreTitle.
  ///
  /// In en, this message translates to:
  /// **'More games are coming'**
  String get fzMoreTitle;

  /// No description provided for @fzMoreSub.
  ///
  /// In en, this message translates to:
  /// **'Predictions, challenges, contests… stay tuned so you don\'t miss anything.'**
  String get fzMoreSub;

  /// No description provided for @fzUnavailable.
  ///
  /// In en, this message translates to:
  /// **'{game} is not available at the moment. Come back soon!'**
  String fzUnavailable(String game);

  /// No description provided for @fzNoMatchVote.
  ///
  /// In en, this message translates to:
  /// **'No vote is open right now. Man of the match voting opens during every Wydad match.'**
  String get fzNoMatchVote;

  /// No description provided for @tpMatchesRange.
  ///
  /// In en, this message translates to:
  /// **'Matches {v} to {v2} of {total}'**
  String tpMatchesRange(String v, String v2, String total);

  /// No description provided for @tpBaasNoSavedCard.
  ///
  /// In en, this message translates to:
  /// **'No card saved on your account. Enter your card: it will be saved after the first successful payment.'**
  String get tpBaasNoSavedCard;

  /// No description provided for @hmDiscover.
  ///
  /// In en, this message translates to:
  /// **'Discover'**
  String get hmDiscover;

  /// No description provided for @hmOfficialPageCaps.
  ///
  /// In en, this message translates to:
  /// **'· OFFICIAL PAGE'**
  String get hmOfficialPageCaps;

  /// No description provided for @hmSeeArticle.
  ///
  /// In en, this message translates to:
  /// **'Read the news'**
  String get hmSeeArticle;

  /// No description provided for @nwFeaturedCaps.
  ///
  /// In en, this message translates to:
  /// **'FEATURED'**
  String get nwFeaturedCaps;

  /// No description provided for @nwFacebookCaps.
  ///
  /// In en, this message translates to:
  /// **'ON FACEBOOK'**
  String get nwFacebookCaps;

  /// No description provided for @nwOfficialCaps.
  ///
  /// In en, this message translates to:
  /// **'OFFICIAL NEWS'**
  String get nwOfficialCaps;

  /// No description provided for @tkEventEndedMsg.
  ///
  /// In en, this message translates to:
  /// **'This event is over: you can no longer resell or transfer these tickets.'**
  String get tkEventEndedMsg;

  /// No description provided for @hmEventEndedCaps.
  ///
  /// In en, this message translates to:
  /// **'EVENT OVER'**
  String get hmEventEndedCaps;

  /// No description provided for @obSelectHint.
  ///
  /// In en, this message translates to:
  /// **'Tick tickets to transfer or resell them'**
  String get obSelectHint;

  /// No description provided for @obSelectedCount.
  ///
  /// In en, this message translates to:
  /// **'{n} ticket(s) selected'**
  String obSelectedCount(String n);

  /// No description provided for @obNotTransferable.
  ///
  /// In en, this message translates to:
  /// **'Some selected tickets cannot be transferred.'**
  String get obNotTransferable;

  /// No description provided for @obNotResellable.
  ///
  /// In en, this message translates to:
  /// **'Some selected tickets cannot be resold.'**
  String get obNotResellable;

  /// No description provided for @obResellSameCategory.
  ///
  /// In en, this message translates to:
  /// **'Select tickets from the same category to resell them.'**
  String get obResellSameCategory;

  /// No description provided for @obCannotResellX.
  ///
  /// In en, this message translates to:
  /// **'{ticket} cannot be resold: {reason}'**
  String obCannotResellX(String ticket, String reason);

  /// No description provided for @obReasonEnded.
  ///
  /// In en, this message translates to:
  /// **'the event is over.'**
  String get obReasonEnded;

  /// No description provided for @obReasonClosed.
  ///
  /// In en, this message translates to:
  /// **'resale is closed (less than 2 h before the match).'**
  String get obReasonClosed;

  /// No description provided for @obReasonTicketplace.
  ///
  /// In en, this message translates to:
  /// **'it was bought on the Ticketplace.'**
  String get obReasonTicketplace;

  /// No description provided for @obReasonSentTransfer.
  ///
  /// In en, this message translates to:
  /// **'you transferred it to someone else.'**
  String get obReasonSentTransfer;

  /// No description provided for @obReasonOnResale.
  ///
  /// In en, this message translates to:
  /// **'it is already on resale.'**
  String get obReasonOnResale;

  /// No description provided for @obReasonPrinted.
  ///
  /// In en, this message translates to:
  /// **'it has already been printed.'**
  String get obReasonPrinted;

  /// No description provided for @obReasonUsed.
  ///
  /// In en, this message translates to:
  /// **'it has already been used.'**
  String get obReasonUsed;

  /// No description provided for @obReasonTransferPending.
  ///
  /// In en, this message translates to:
  /// **'a transfer is pending for this ticket.'**
  String get obReasonTransferPending;

  /// No description provided for @obReasonTransferRejected.
  ///
  /// In en, this message translates to:
  /// **'its transfer was rejected.'**
  String get obReasonTransferRejected;

  /// No description provided for @obReasonInvalid.
  ///
  /// In en, this message translates to:
  /// **'this ticket is not valid.'**
  String get obReasonInvalid;

  /// No description provided for @wpTransferShareMsg.
  ///
  /// In en, this message translates to:
  /// **'Hi 👋\nI just sent you {amount} to your Wydad Pay wallet.\nThe amount is already available in your account.\n📅 {date} at {time}\n— {sender}\nOpen Wydad Pay in the Wydad Ticketing app.'**
  String wpTransferShareMsg(String amount, String date, String time, String sender);

  /// No description provided for @hmHighlightsTitle.
  ///
  /// In en, this message translates to:
  /// **'WAC HIGHLIGHTS'**
  String get hmHighlightsTitle;

  /// No description provided for @hmBook.
  ///
  /// In en, this message translates to:
  /// **'Book'**
  String get hmBook;

  /// No description provided for @smPlacementNumbered.
  ///
  /// In en, this message translates to:
  /// **'NUMBERED SEATING'**
  String get smPlacementNumbered;

  /// No description provided for @smChooseSeatsTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose my seats: {name}'**
  String smChooseSeatsTitle(String name);

  /// No description provided for @smTapBlockToZoom.
  ///
  /// In en, this message translates to:
  /// **'Tap a block to zoom in'**
  String get smTapBlockToZoom;

  /// No description provided for @smTapAvailableSeats.
  ///
  /// In en, this message translates to:
  /// **'Tap the available seats'**
  String get smTapAvailableSeats;

  /// No description provided for @smSeatsChosen.
  ///
  /// In en, this message translates to:
  /// **'Seats chosen'**
  String get smSeatsChosen;

  /// No description provided for @smAvailable.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get smAvailable;

  /// No description provided for @smYourSelection.
  ///
  /// In en, this message translates to:
  /// **'Your selection'**
  String get smYourSelection;

  /// No description provided for @smAlreadyReserved.
  ///
  /// In en, this message translates to:
  /// **'Already booked'**
  String get smAlreadyReserved;

  /// No description provided for @smSelectUpTo.
  ///
  /// In en, this message translates to:
  /// **'Select up to {n} seats.'**
  String smSelectUpTo(String n);

  /// No description provided for @smMaxSeats.
  ///
  /// In en, this message translates to:
  /// **'Maximum {n} seats per purchase. Remove one to change.'**
  String smMaxSeats(String n);

  /// No description provided for @smValidateSeats.
  ///
  /// In en, this message translates to:
  /// **'Confirm my seats →'**
  String get smValidateSeats;

  /// No description provided for @smChooseSeatsOnMap.
  ///
  /// In en, this message translates to:
  /// **'Choose my seats on the map'**
  String get smChooseSeatsOnMap;

  /// No description provided for @smEditSeats.
  ///
  /// In en, this message translates to:
  /// **'Change my seats'**
  String get smEditSeats;

  /// No description provided for @smLoadingMap.
  ///
  /// In en, this message translates to:
  /// **'Loading the map…'**
  String get smLoadingMap;

  /// No description provided for @smMapError.
  ///
  /// In en, this message translates to:
  /// **'Unable to load the seat map. Please try again.'**
  String get smMapError;

  /// No description provided for @smSoldOut.
  ///
  /// In en, this message translates to:
  /// **'Sold out'**
  String get smSoldOut;

  /// No description provided for @smUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Unavailable'**
  String get smUnavailable;

  /// No description provided for @smSalesClosed.
  ///
  /// In en, this message translates to:
  /// **'Sales closed'**
  String get smSalesClosed;

  /// No description provided for @saleClosedMessage.
  ///
  /// In en, this message translates to:
  /// **'Ticket sales are closed for this event.'**
  String get saleClosedMessage;

  /// No description provided for @smYourCategory.
  ///
  /// In en, this message translates to:
  /// **'Your category'**
  String get smYourCategory;

  /// No description provided for @smChooseHint.
  ///
  /// In en, this message translates to:
  /// **'Choose from the list or directly on the map.'**
  String get smChooseHint;

  /// No description provided for @smSeats.
  ///
  /// In en, this message translates to:
  /// **'Seats'**
  String get smSeats;

  /// No description provided for @smTotal.
  ///
  /// In en, this message translates to:
  /// **'Total'**
  String get smTotal;

  /// No description provided for @smValidateSelection.
  ///
  /// In en, this message translates to:
  /// **'Confirm my selection →'**
  String get smValidateSelection;

  /// No description provided for @smNoSeats.
  ///
  /// In en, this message translates to:
  /// **'No seats available on this map.'**
  String get smNoSeats;

  /// No description provided for @smRemoveSeat.
  ///
  /// In en, this message translates to:
  /// **'Remove seat {label}'**
  String smRemoveSeat(String label);

  /// No description provided for @smStadiumMap.
  ///
  /// In en, this message translates to:
  /// **'STADIUM MAP'**
  String get smStadiumMap;

  /// No description provided for @smTapZone.
  ///
  /// In en, this message translates to:
  /// **'Tap a zone to choose it'**
  String get smTapZone;

  /// No description provided for @wpSortBy.
  ///
  /// In en, this message translates to:
  /// **'Sort by'**
  String get wpSortBy;

  /// No description provided for @wpSortNewest.
  ///
  /// In en, this message translates to:
  /// **'Newest'**
  String get wpSortNewest;

  /// No description provided for @wpSortOldest.
  ///
  /// In en, this message translates to:
  /// **'Oldest'**
  String get wpSortOldest;

  /// No description provided for @wpSortAmountDesc.
  ///
  /// In en, this message translates to:
  /// **'Amount: high to low'**
  String get wpSortAmountDesc;

  /// No description provided for @wpSortAmountAsc.
  ///
  /// In en, this message translates to:
  /// **'Amount: low to high'**
  String get wpSortAmountAsc;

  /// No description provided for @wpSortCredits.
  ///
  /// In en, this message translates to:
  /// **'Credits first'**
  String get wpSortCredits;

  /// No description provided for @wpSortDebits.
  ///
  /// In en, this message translates to:
  /// **'Debits first'**
  String get wpSortDebits;

  /// No description provided for @wpSearchOps.
  ///
  /// In en, this message translates to:
  /// **'Search by name, number…'**
  String get wpSearchOps;

  /// No description provided for @wpNoOpMatch.
  ///
  /// In en, this message translates to:
  /// **'No transaction matches your search.'**
  String get wpNoOpMatch;

  /// No description provided for @wpSortTopups.
  ///
  /// In en, this message translates to:
  /// **'Top-ups'**
  String get wpSortTopups;

  /// No description provided for @wpSortGains.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get wpSortGains;

  /// No description provided for @wpSortResale.
  ///
  /// In en, this message translates to:
  /// **'Resale'**
  String get wpSortResale;

  /// No description provided for @hmPressAgainToExit.
  ///
  /// In en, this message translates to:
  /// **'Press back again to exit'**
  String get hmPressAgainToExit;

  /// No description provided for @tkScannedAtEntry.
  ///
  /// In en, this message translates to:
  /// **'This ticket was scanned at the entrance'**
  String get tkScannedAtEntry;

  /// No description provided for @tkPhysicalOnly.
  ///
  /// In en, this message translates to:
  /// **'Please enter with your physical ticket'**
  String get tkPhysicalOnly;

  /// No description provided for @tkPhysicalOnlyHint.
  ///
  /// In en, this message translates to:
  /// **'The QR code is not accepted for this category: print your ticket or show your physical ticket at the entrance.'**
  String get tkPhysicalOnlyHint;

  /// No description provided for @cmiPrintReceipt.
  ///
  /// In en, this message translates to:
  /// **'Print receipt'**
  String get cmiPrintReceipt;

  /// No description provided for @btVisitStore.
  ///
  /// In en, this message translates to:
  /// **'Visit the Store'**
  String get btVisitStore;

  /// No description provided for @btSeeMyTickets.
  ///
  /// In en, this message translates to:
  /// **'See my tickets'**
  String get btSeeMyTickets;

  /// No description provided for @kyCurrentLimit.
  ///
  /// In en, this message translates to:
  /// **'Your current limit: {limit}'**
  String kyCurrentLimit(String limit);

  /// No description provided for @kyChooseLevel.
  ///
  /// In en, this message translates to:
  /// **'To raise your account limit, choose the level you want'**
  String get kyChooseLevel;

  /// No description provided for @kyLevelTitle.
  ///
  /// In en, this message translates to:
  /// **'Level {level}: {limit}'**
  String kyLevelTitle(String level, String limit);

  /// No description provided for @kyUpTo.
  ///
  /// In en, this message translates to:
  /// **'You\'ll be able to hold up to {limit} in your account'**
  String kyUpTo(String limit);

  /// No description provided for @kyReq2.
  ///
  /// In en, this message translates to:
  /// **'ID card + biometric selfie (ShareID)'**
  String get kyReq2;

  /// No description provided for @kyReq3.
  ///
  /// In en, this message translates to:
  /// **'ID card + proof of address'**
  String get kyReq3;

  /// No description provided for @kyReq4.
  ///
  /// In en, this message translates to:
  /// **'Full file + proof of income'**
  String get kyReq4;

  /// No description provided for @kyTime2.
  ///
  /// In en, this message translates to:
  /// **'~2 min'**
  String get kyTime2;

  /// No description provided for @kyTime3.
  ///
  /// In en, this message translates to:
  /// **'~24h'**
  String get kyTime3;

  /// No description provided for @kyTime4.
  ///
  /// In en, this message translates to:
  /// **'On file review'**
  String get kyTime4;

  /// No description provided for @kyCurrentBadge.
  ///
  /// In en, this message translates to:
  /// **'Current level'**
  String get kyCurrentBadge;

  /// No description provided for @kyValidated.
  ///
  /// In en, this message translates to:
  /// **'Validated'**
  String get kyValidated;

  /// No description provided for @kyNeedL3.
  ///
  /// In en, this message translates to:
  /// **'Level 3 required'**
  String get kyNeedL3;

  /// No description provided for @kyHowTo.
  ///
  /// In en, this message translates to:
  /// **'How do I upgrade my account?'**
  String get kyHowTo;

  /// No description provided for @kyGuideTitle.
  ///
  /// In en, this message translates to:
  /// **'Levels and documents guide:'**
  String get kyGuideTitle;

  /// No description provided for @kyGuide2.
  ///
  /// In en, this message translates to:
  /// **'Level 2 (4,000 DH): automated biometric check via ShareID (front/back ID scan and live selfie in under 2 minutes).'**
  String get kyGuide2;

  /// No description provided for @kyGuide3.
  ///
  /// In en, this message translates to:
  /// **'Level 3 (20,000 DH): biometric check plus a proof of address less than 3 months old (water, electricity or phone bill, or certificate).'**
  String get kyGuide3;

  /// No description provided for @kyGuide4.
  ///
  /// In en, this message translates to:
  /// **'Level 4 (100,000 DH): Bank Al-Maghrib legal maximum. Requires a Level 3 account and proof of income (payslip, tax notice or balance sheet).'**
  String get kyGuide4;

  /// No description provided for @kyStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get kyStart;

  /// No description provided for @kyConnecting.
  ///
  /// In en, this message translates to:
  /// **'Connecting to ShareID…'**
  String get kyConnecting;

  /// No description provided for @kyInReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Under review'**
  String get kyInReviewTitle;

  /// No description provided for @kyInReviewText.
  ///
  /// In en, this message translates to:
  /// **'An upgrade request is already being reviewed by our team. You\'ll be notified once it\'s approved.'**
  String get kyInReviewText;

  /// No description provided for @kyMaxTitle.
  ///
  /// In en, this message translates to:
  /// **'Maximum level reached'**
  String get kyMaxTitle;

  /// No description provided for @kyMaxText.
  ///
  /// In en, this message translates to:
  /// **'Congratulations! Your account already has the maximum limit (Level 4: 100,000 DH).'**
  String get kyMaxText;

  /// No description provided for @kyL4NeedsL3.
  ///
  /// In en, this message translates to:
  /// **'Level 4 requires your account to be validated at Level 3 first.'**
  String get kyL4NeedsL3;

  /// No description provided for @kySuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Verification successful!'**
  String get kySuccessTitle;

  /// No description provided for @kyApplying.
  ///
  /// In en, this message translates to:
  /// **'Applying your account upgrade…'**
  String get kyApplying;

  /// No description provided for @kyInProgress.
  ///
  /// In en, this message translates to:
  /// **'Verification in progress… Keep this page open.'**
  String get kyInProgress;

  /// No description provided for @kySubmitted.
  ///
  /// In en, this message translates to:
  /// **'Upgrade request submitted successfully.'**
  String get kySubmitted;

  /// No description provided for @kyErrPrepare.
  ///
  /// In en, this message translates to:
  /// **'Error while preparing the verification'**
  String get kyErrPrepare;

  /// No description provided for @kyRetry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get kyRetry;

  /// No description provided for @wpTopupOverCap.
  ///
  /// In en, this message translates to:
  /// **'Amount too high: with your current balance, you can top up at most {room} (level {level} limit: {cap}).'**
  String wpTopupOverCap(String room, String level, String cap);

  /// No description provided for @wpTopupRoomHelper.
  ///
  /// In en, this message translates to:
  /// **'You can top up to {room} · level {level} limit: {cap}'**
  String wpTopupRoomHelper(String room, String level, String cap);

  /// No description provided for @wpTopupCapReached.
  ///
  /// In en, this message translates to:
  /// **'Level {level} limit reached ({cap}). Upgrade your account to top up more.'**
  String wpTopupCapReached(String level, String cap);

  /// No description provided for @kyTryLater.
  ///
  /// In en, this message translates to:
  /// **'Service unavailable. Please try again later.'**
  String get kyTryLater;

  /// No description provided for @tpCashplusSub.
  ///
  /// In en, this message translates to:
  /// **'Cash at a CashPlus agency · {fee}% fee'**
  String tpCashplusSub(String fee);

  /// No description provided for @btCashplusNote.
  ///
  /// In en, this message translates to:
  /// **'The CashPlus code and instructions are sent to your account email. Pay the amount at an agency within 16 hours; tickets are issued once payment is received.'**
  String get btCashplusNote;

  /// No description provided for @btCashplusShare.
  ///
  /// In en, this message translates to:
  /// **'CashPlus payment reference: {ref}\nAmount to pay: {amount}'**
  String btCashplusShare(String ref, String amount);

  /// No description provided for @btAgencyShare.
  ///
  /// In en, this message translates to:
  /// **'Agency payment reference: {ref}\nAmount to pay: {amount}'**
  String btAgencyShare(String ref, String amount);

  /// No description provided for @btRefCopied.
  ///
  /// In en, this message translates to:
  /// **'Reference copied'**
  String get btRefCopied;

  /// No description provided for @wpChariRefCaps.
  ///
  /// In en, this message translates to:
  /// **'CHARI REFERENCE'**
  String get wpChariRefCaps;

  /// No description provided for @wpChariRefCopied.
  ///
  /// In en, this message translates to:
  /// **'Chari reference copied'**
  String get wpChariRefCopied;

  /// No description provided for @wpChariWithdrawCode.
  ///
  /// In en, this message translates to:
  /// **'Chari withdrawal code'**
  String get wpChariWithdrawCode;

  /// No description provided for @wpWithdrawCodeCopied.
  ///
  /// In en, this message translates to:
  /// **'Withdrawal code copied'**
  String get wpWithdrawCodeCopied;

  /// No description provided for @obReasonReceivedTransfer.
  ///
  /// In en, this message translates to:
  /// **'it was received by transfer: transferred tickets cannot be resold.'**
  String get obReasonReceivedTransfer;

  /// No description provided for @swTransferNoResell.
  ///
  /// In en, this message translates to:
  /// **'Tickets received by transfer cannot be resold.'**
  String get swTransferNoResell;

  /// No description provided for @wpResaleNoteX.
  ///
  /// In en, this message translates to:
  /// **'Sale price minus resale fees ({pct}). Details are in “My listings” on the Ticketplace.'**
  String wpResaleNoteX(String pct);

  /// No description provided for @homeHelloX.
  ///
  /// In en, this message translates to:
  /// **'Hello {name}'**
  String homeHelloX(String name);

  /// No description provided for @homeHello.
  ///
  /// In en, this message translates to:
  /// **'Hello,'**
  String get homeHello;

  /// No description provided for @wpTopupClosed.
  ///
  /// In en, this message translates to:
  /// **'Top-ups are not available for the moment.'**
  String get wpTopupClosed;

  /// No description provided for @wpTopupOrgLeft.
  ///
  /// In en, this message translates to:
  /// **'Only {left} left available to top up your wallet.'**
  String wpTopupOrgLeft(String left);

  /// No description provided for @wlLockedTitle.
  ///
  /// In en, this message translates to:
  /// **'Wydad Pay locked'**
  String get wlLockedTitle;

  /// No description provided for @wlLockedText.
  ///
  /// In en, this message translates to:
  /// **'Confirm it\'s you with your fingerprint, Face ID or phone passcode to open your wallet.'**
  String get wlLockedText;

  /// No description provided for @wlUnlock.
  ///
  /// In en, this message translates to:
  /// **'Unlock'**
  String get wlUnlock;

  /// No description provided for @wlPromptTitle.
  ///
  /// In en, this message translates to:
  /// **'Open Wydad Pay'**
  String get wlPromptTitle;

  /// No description provided for @wlPromptSub.
  ///
  /// In en, this message translates to:
  /// **'Confirm your identity'**
  String get wlPromptSub;

  /// No description provided for @wlSettingTitle.
  ///
  /// In en, this message translates to:
  /// **'Wallet lock'**
  String get wlSettingTitle;

  /// No description provided for @wlSettingText.
  ///
  /// In en, this message translates to:
  /// **'Fingerprint, Face ID or phone passcode required each time you open the wallet.'**
  String get wlSettingText;

  /// No description provided for @wlUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Add a fingerprint, Face ID or screen lock on your phone to use this option.'**
  String get wlUnavailable;

  /// No description provided for @wlEnabled.
  ///
  /// In en, this message translates to:
  /// **'Wallet lock turned on'**
  String get wlEnabled;

  /// No description provided for @wlDisabled.
  ///
  /// In en, this message translates to:
  /// **'Wallet lock turned off'**
  String get wlDisabled;

  /// No description provided for @wlSection.
  ///
  /// In en, this message translates to:
  /// **'Wallet security'**
  String get wlSection;

  /// No description provided for @trAuthTitle.
  ///
  /// In en, this message translates to:
  /// **'Transfer tickets'**
  String get trAuthTitle;

  /// No description provided for @ntTitle.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get ntTitle;

  /// No description provided for @ntEmpty.
  ///
  /// In en, this message translates to:
  /// **'No notifications yet'**
  String get ntEmpty;

  /// No description provided for @ntEmptySub.
  ///
  /// In en, this message translates to:
  /// **'Match, ticket and Wydad Pay updates will appear here.'**
  String get ntEmptySub;

  /// No description provided for @ntMarkAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all as read'**
  String get ntMarkAllRead;

  /// No description provided for @ntClear.
  ///
  /// In en, this message translates to:
  /// **'Clear all'**
  String get ntClear;

  /// No description provided for @ntClearQ.
  ///
  /// In en, this message translates to:
  /// **'Clear all notifications?'**
  String get ntClearQ;

  /// No description provided for @ntCancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get ntCancel;

  /// No description provided for @hmMenu.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get hmMenu;

  /// No description provided for @hmAssistance.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get hmAssistance;

  /// No description provided for @hmChangeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get hmChangeLanguage;

  /// No description provided for @ntOpen.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get ntOpen;

  /// No description provided for @ntPermissionDenied.
  ///
  /// In en, this message translates to:
  /// **'Notifications are blocked on this phone. Allow them in the app settings.'**
  String get ntPermissionDenied;

  /// No description provided for @wnTitle.
  ///
  /// In en, this message translates to:
  /// **'Winners 2005 chants'**
  String get wnTitle;

  /// No description provided for @wnSub.
  ///
  /// In en, this message translates to:
  /// **'Listen to the stands\' chants on your favourite platform.'**
  String get wnSub;

  /// No description provided for @wnListenOn.
  ///
  /// In en, this message translates to:
  /// **'Listen on {app}'**
  String wnListenOn(String app);

  /// No description provided for @wnBanner.
  ///
  /// In en, this message translates to:
  /// **'The Winners\' chants'**
  String get wnBanner;

  /// No description provided for @wnPlaylist.
  ///
  /// In en, this message translates to:
  /// **'Chants'**
  String get wnPlaylist;

  /// No description provided for @wnNowPlaying.
  ///
  /// In en, this message translates to:
  /// **'Now playing'**
  String get wnNowPlaying;

  /// No description provided for @wnLoadError.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load the content right now.'**
  String get wnLoadError;

  /// No description provided for @wnOpenYoutube.
  ///
  /// In en, this message translates to:
  /// **'Open in YouTube'**
  String get wnOpenYoutube;

  /// No description provided for @wnAlsoOn.
  ///
  /// In en, this message translates to:
  /// **'Also on'**
  String get wnAlsoOn;

  /// No description provided for @wpAuthTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm the operation'**
  String get wpAuthTitle;

  /// No description provided for @ytLatestVideos.
  ///
  /// In en, this message translates to:
  /// **'Latest videos'**
  String get ytLatestVideos;

  /// No description provided for @homeCreateWallet.
  ///
  /// In en, this message translates to:
  /// **'Create my wallet'**
  String get homeCreateWallet;

  /// No description provided for @netOffTitle.
  ///
  /// In en, this message translates to:
  /// **'No internet connection'**
  String get netOffTitle;

  /// No description provided for @netOffMsg.
  ///
  /// In en, this message translates to:
  /// **'Please turn on your internet connection (Wi-Fi or mobile data), then try again.'**
  String get netOffMsg;

  /// No description provided for @netOffHome.
  ///
  /// In en, this message translates to:
  /// **'Back to home'**
  String get netOffHome;

  /// No description provided for @netOffWaiting.
  ///
  /// In en, this message translates to:
  /// **'The app will resume automatically once you\'re back online.'**
  String get netOffWaiting;

  /// No description provided for @tpEditKeptOldPrice.
  ///
  /// In en, this message translates to:
  /// **'The new price couldn’t be saved: your listing is back on sale at the previous price.'**
  String get tpEditKeptOldPrice;

  /// No description provided for @tpRepublishFailed2.
  ///
  /// In en, this message translates to:
  /// **'The price couldn’t be changed and the listing couldn’t be put back on sale. Your tickets are available again in “My tickets”.'**
  String get tpRepublishFailed2;

  /// No description provided for @btCashplusRefCaps.
  ///
  /// In en, this message translates to:
  /// **'CASHPLUS REFERENCE'**
  String get btCashplusRefCaps;

  /// No description provided for @btCashplusRefCopied.
  ///
  /// In en, this message translates to:
  /// **'CashPlus reference copied'**
  String get btCashplusRefCopied;

  /// No description provided for @wpTransferReceived.
  ///
  /// In en, this message translates to:
  /// **'Transfer received'**
  String get wpTransferReceived;

  /// No description provided for @wpTransferReceivedFrom.
  ///
  /// In en, this message translates to:
  /// **'Transfer received from {name}'**
  String wpTransferReceivedFrom(String name);

  /// No description provided for @obReasonQrShown.
  ///
  /// In en, this message translates to:
  /// **'The QR code is shown: resale and transfer are no longer possible.'**
  String get obReasonQrShown;

  /// No description provided for @scanOtherTicketDevice.
  ///
  /// In en, this message translates to:
  /// **'To access the remaining tickets, use the phone that was used for the first scan.'**
  String get scanOtherTicketDevice;

  /// No description provided for @scanOtherTicketTitle.
  ///
  /// In en, this message translates to:
  /// **'Order linked to another phone'**
  String get scanOtherTicketTitle;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['ar', 'en', 'fr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar': return AppLocalizationsAr();
    case 'en': return AppLocalizationsEn();
    case 'fr': return AppLocalizationsFr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
