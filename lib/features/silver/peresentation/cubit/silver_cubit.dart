import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldy/features/silver/data/repo/silver_repo.dart';
import 'package:goldy/features/silver/peresentation/cubit/silver_sates.dart';

class SilverCubit extends Cubit<SilverStates> {
  final SilverRepo silverRepo;

  SilverCubit(this.silverRepo) : super(SilverInitialState());

  Future<void> getSilver() async {
    emit(SilverLoadingState());
    final res = await silverRepo.getSilver();
    res.fold(
      (error) => emit(SilverErrorState(error)),
      (silver) => emit(SilverSuccessState(silver)),
    );
  }
}
