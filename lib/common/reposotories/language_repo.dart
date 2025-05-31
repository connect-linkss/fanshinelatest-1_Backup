import 'package:flutter/material.dart';
import 'package:fanshinelatest/common/models/language_model.dart';
import 'package:fanshinelatest/utill/app_constants.dart';

class LanguageRepo {
  List<LanguageModel> getAllLanguages({BuildContext? context}) {
    return AppConstants.languages;
  }
}
