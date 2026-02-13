import 'package:goldy/features/silver/data/models/sliver_model.dart';

abstract class SilverStates {}

class SilverInitialState extends SilverStates {}

class SilverLoadingState extends SilverStates {}

class SilverSuccessState extends SilverStates {
  final SilverModel silver;
  SilverSuccessState(this.silver);
}

class SilverErrorState extends SilverStates {
  final String error;

  SilverErrorState(this.error);
}
