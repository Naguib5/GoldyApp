import 'package:dartz/dartz.dart';
import 'package:goldy/core/networking/api_constants.dart';
import 'package:goldy/core/networking/dio_helper.dart';
import 'package:goldy/features/gold/data/models/gold_model.dart';

class GoldRepo {
  Future<Either<String, GoldModel>> getGold() async {
    try {
      await Future.delayed(Duration(seconds: 2));
      final res = await DioHelper.getData(endpoint: ApiConstants.goldEndpoint);
      return right(GoldModel.fromJson(res.data));
    } on Exception catch (e) {
      return left(e.toString());
    }
  }
}
