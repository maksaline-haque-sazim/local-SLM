import 'package:flutter/material.dart';
import 'package:flutter_getx_starter_template/localization/translation_keys.dart';
import 'package:get/get.dart';

class AppTranslations extends Translations {
  static const Locale fallbackLocale = Locale('en');

  static const List<Locale> supportedLocales = [Locale('en')];

  @override
  Map<String, Map<String, String>> get keys => {
    'en': {
      TranslationKeys.loginTitle.key: 'Welcome Back',
      TranslationKeys.loginPage.key: 'Login Page',
      TranslationKeys.loginSubtitle.key:
          'Enter any email and password to continue.',
      TranslationKeys.loginEmailLabel.key: 'Email',
      TranslationKeys.loginEmailHint.key: 'you@example.com',
      TranslationKeys.loginPasswordLabel.key: 'Password',
      TranslationKeys.loginPasswordHint.key: 'Enter password',
      TranslationKeys.loginSubmit.key: 'Log In',
      TranslationKeys.loginGoToSignUp.key: 'Create an account',
      TranslationKeys.loginErrorMessage.key:
          'Unable to log in. Please try again.',
      TranslationKeys.signUpTitle.key: 'Create Account',
      TranslationKeys.signUpSubtitle.key:
          'Enter any details to create a demo account.',
      TranslationKeys.signUpNameLabel.key: 'Name',
      TranslationKeys.signUpNameHint.key: 'Your name',
      TranslationKeys.signUpEmailLabel.key: 'Email',
      TranslationKeys.signUpEmailHint.key: 'you@example.com',
      TranslationKeys.signUpPasswordLabel.key: 'Password',
      TranslationKeys.signUpPasswordHint.key: 'Enter password',
      TranslationKeys.signUpConfirmPasswordLabel.key: 'Confirm Password',
      TranslationKeys.signUpConfirmPasswordHint.key: 'Re-enter password',
      TranslationKeys.signUpSubmit.key: 'Sign Up',
      TranslationKeys.signUpGoToLogin.key: 'Already have an account? Log in',
      TranslationKeys.signUpErrorMessage.key:
          'Unable to sign up. Please try again.',
      TranslationKeys.homePage.key: 'Home Page',
      TranslationKeys.validationRequired.key: 'This field is required',
      TranslationKeys.validationMinLength.key:
          'Must be at least @min characters',
      TranslationKeys.validationPositiveNumber.key:
          'Enter a number greater than zero',
      TranslationKeys.validationNonNegativeInteger.key:
          'Enter a whole number of zero or more',
      TranslationKeys.errorTitle.key: 'Error',
      TranslationKeys.serverErrorTitle.key: 'Server Error',
      TranslationKeys.serverMaintenanceMessage.key:
          'The server is temporarily unavailable. Please try again later.',
      TranslationKeys.noInternetTitle.key: 'No Internet Connection',
      TranslationKeys.noInternetMessage.key: 'Please connect to use the app.',
      TranslationKeys.snackbarDismiss.key: 'DISMISS',
      TranslationKeys.drawerSettings.key: 'Settings',
      TranslationKeys.drawerCreateProduct.key: 'Create Product',
      TranslationKeys.drawerLogout.key: 'Log Out',
      TranslationKeys.appName.key: 'Flutter Template',
      TranslationKeys.commonDone.key: 'Done',
      TranslationKeys.productsCreateTitle.key: 'Create Product',
      TranslationKeys.productsCreateSubtitle.key:
          'Fill in the details below to add a new product.',
      TranslationKeys.productsNameLabel.key: 'Name',
      TranslationKeys.productsNameHint.key: 'Product name',
      TranslationKeys.productsDescriptionLabel.key: 'Description',
      TranslationKeys.productsDescriptionHint.key: 'Short product description',
      TranslationKeys.productsPriceLabel.key: 'Price',
      TranslationKeys.productsPriceHint.key: '0.00',
      TranslationKeys.productsStockLabel.key: 'Stock',
      TranslationKeys.productsStockHint.key: '0',
      TranslationKeys.productsCreateSubmit.key: 'Create Product',
      TranslationKeys.productsCreateSuccessTitle.key: 'Success',
      TranslationKeys.productsCreateSuccessMessage.key:
          'Product created successfully',
      TranslationKeys.productsCreateErrorMessage.key:
          'Failed to create product. Please try again.',
      TranslationKeys.homeHeadline.key: 'Private AI,\nright on your device',
      TranslationKeys.homeSubtitle.key: 'Chat with a small language model that runs fully offline. Nothing ever leaves your phone.',
      TranslationKeys.homeModelsTitle.key: 'Models',
      TranslationKeys.homeDownload.key: 'Download',
      TranslationKeys.homeResume.key: 'Resume',
      TranslationKeys.homeCancel.key: 'Cancel',
      TranslationKeys.homeChat.key: 'Chat',
      TranslationKeys.homeDelete.key: 'Delete',
      TranslationKeys.settings.key: 'Settings',
      TranslationKeys.homeDownloadFailed.key:
          'Download failed. Tap to try again.',
      TranslationKeys.homeDeleteTitle.key: 'Delete model?',
      TranslationKeys.homeDeleteMessage.key: 'This removes @name from your device. You can download it again later.',
      TranslationKeys.homeDownloadedLabel.key: 'Ready to chat',
      TranslationKeys.chatLoadingModel.key: 'Loading model into memory',
      TranslationKeys.chatLoadingHint.key:
          'This can take a few moments the first time.',
      TranslationKeys.chatLoadErrorTitle.key: 'Could not load the model',
      TranslationKeys.chatRetry.key: 'Try again',
      TranslationKeys.chatEmptyTitle.key: 'Ask anything',
      TranslationKeys.chatEmptySubtitle.key:
          'The model is ready. Type a prompt below to get a reply.',
      TranslationKeys.chatInputHint.key: 'Type a prompt',
      TranslationKeys.chatYouLabel.key: 'You',
      TranslationKeys.chatModelLabel.key: 'Gemma 3 1B',
      TranslationKeys.chatGenerating.key: 'Thinking',
      TranslationKeys.chatGenerationError.key:
          'Something went wrong while generating a reply.',
      TranslationKeys.chatReset.key: 'Reset conversation',
      TranslationKeys.chatCopy.key: 'Copy',
      TranslationKeys.chatCopied.key: 'Copied to clipboard',
      TranslationKeys.chatRegenerate.key: 'Regenerate',
      TranslationKeys.chatStats.key: '@rate tokens/sec  ·  @time',
    },
  };
}
