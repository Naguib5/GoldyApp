import 'package:bloc/bloc.dart';
import 'package:goldy/features/gold/data/repo/gold_repo.dart';
import 'package:goldy/features/gold/peresentation/cubit/gold_sates.dart';

class GoldCubit extends Cubit<GoldStates> {
  final GoldRepo goldRepo;

  GoldCubit(this.goldRepo) : super(GoldInitialState());

  Future<void> getGold() async {
    emit(GoldLoadingState());
    final res = await goldRepo.getGold();
    res.fold(
      (error) => emit(GoldErrorState(error)),
      (gold) => emit(GoldSuccessState(gold)),
    );
  }
}
