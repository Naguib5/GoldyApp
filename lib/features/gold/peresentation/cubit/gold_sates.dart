import 'package:goldy/features/gold/data/models/gold_model.dart';

abstract class GoldStates {}

class GoldInitialState extends GoldStates {}

class GoldLoadingState extends GoldStates {}

class GoldSuccessState extends GoldStates {
  final GoldModel gold;
  GoldSuccessState(this.gold);
}

class GoldErrorState extends GoldStates {
  final String error;

  GoldErrorState(this.error);
}
