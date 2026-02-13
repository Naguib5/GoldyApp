import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldy/core/constants/app_colors.dart';
import 'package:goldy/core/constants/app_images.dart';
import 'package:goldy/core/constants/app_strings.dart';
import 'package:goldy/features/gold/data/repo/gold_repo.dart';
import 'package:goldy/features/gold/peresentation/cubit/gold_cubit.dart';
import 'package:goldy/features/gold/peresentation/cubit/gold_sates.dart';
import 'package:goldy/features/gold/peresentation/screens/widgets/custom_text.dart';

class GoldScreen extends StatelessWidget {
  const GoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return GoldCubit(GoldRepo())..getGold();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.black,
          title: const CustomText(
              text: AppStrings.goldScreen,
              color: AppColors.goldColor,
              fontSize: 20,
              fontWeight: FontWeight.bold),
        ),
        body: BlocBuilder<GoldCubit, GoldStates>(
          builder: (context, state) {
            if (state is GoldLoadingState) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.goldColor,
                ),
              );
            } else if (state is GoldErrorState) {
              return Center(
                child: Text(
                  state.error,
                  style: const TextStyle(
                    color: Colors.red,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              );
            } else if (state is GoldSuccessState) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.gold,
                    width: 180,
                    height: 230,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                          text: state.gold.price.toStringAsFixed(2),
                          color: AppColors.goldColor,
                          fontSize: 30,
                          fontWeight: FontWeight.bold),
                      const SizedBox(width: 10),
                      const CustomText(
                          text: AppStrings.goldCountrySign,
                          color: AppColors.goldColor,
                          fontSize: 30,
                          fontWeight: FontWeight.bold),
                    ],
                  )
                ],
              );
            } else {
              return const SizedBox();
            }
          },
        ),
      ),
    );
  }
}
