import 'package:dartz/dartz.dart';
import 'package:goldy/core/networking/api_constants.dart';
import 'package:goldy/core/networking/dio_helper.dart';

import 'package:goldy/features/silver/data/models/sliver_model.dart';

class SilverRepo {
  Future<Either<String, SilverModel>> getSilver() async {
    try {
      await Future.delayed(Duration(seconds: 2));
      final res =
          await DioHelper.getData(endpoint: ApiConstants.silverEndpoint);
      return right(SilverModel.fromJson(res.data));
    } on Exception catch (e) {
      return left(e.toString());
    }
  }
}
