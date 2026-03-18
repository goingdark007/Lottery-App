import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:of20_lottery_project/domain/entities/lottery_result.dart';

import '../../core/constants/app_strings.dart';

class LotteryProvider extends ChangeNotifier{

  final Random _random = Random();

  LotteryResult? _lotteryResult;
  int? _selectedNumber;
  String? _errorMessage;

  int? get selectedNumber => _selectedNumber;
  LotteryResult? get result => _lotteryResult;
  String? get errorMessage => _errorMessage;

  bool get canPlay => _selectedNumber != null;

  // Method to check if the number is within the range of 1 to 10
  // returns true if number is valid, false otherwise
  bool isValidNumber(int number) => number >= 1 && number <= 10;

  // Method to select a number and reset the error message
  void selectNumber(int number) {
    _selectedNumber = number;
    _errorMessage = null;
    notifyListeners();
  }

  // Method to play the lottery and update the result
  void playLottery() {

    _errorMessage = null;
    if(_selectedNumber == null){
      _errorMessage = AppStrings.selectNumberError;
      notifyListeners();
      return;
    }

    if(!isValidNumber(_selectedNumber!)){
      _errorMessage = AppStrings.numberRangeError;
      notifyListeners();
      return;
    }

    final int winningNumber = _random.nextInt(10) + 1;

    final bool isWinner = _selectedNumber == winningNumber;

    _lotteryResult = LotteryResult(
      userNumber: _selectedNumber!,
      winningNumber: winningNumber,
      isWinner: isWinner,
    );

    notifyListeners();

  }

  // Method to reset the game
  void reset() {

    _lotteryResult = null;
    _selectedNumber = null;
    _errorMessage = null;
    notifyListeners();

  }


}