import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:goldy/core/constants/app_colors.dart';
import 'package:goldy/core/constants/app_images.dart';
import 'package:goldy/core/constants/app_strings.dart';
import 'package:goldy/features/silver/data/repo/silver_repo.dart';
import 'package:goldy/features/silver/peresentation/cubit/silver_cubit.dart';
import 'package:goldy/features/silver/peresentation/cubit/silver_sates.dart';
import 'package:goldy/features/silver/peresentation/screens/widgets/custom_text.dart';

class SilverScreen extends StatelessWidget {
  const SilverScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) {
        return SilverCubit(SilverRepo())..getSilver();
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          centerTitle: true,
          backgroundColor: Colors.black,
          title: const CustomText(
              text: AppStrings.silverScreen,
              color: AppColors.sliverColor,
              fontSize: 20,
              fontWeight: FontWeight.bold),
        ),
        body: BlocBuilder<SilverCubit, SilverStates>(
          builder: (context, state) {
            if (state is SilverLoadingState) {
              return const Center(
                child: CircularProgressIndicator(
                  color: AppColors.sliverColor,
                ),
              );
            } else if (state is SilverErrorState) {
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
            } else if (state is SilverSuccessState) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppImages.silver,
                    width: 180,
                    height: 230,
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomText(
                          text: state.silver.price.toStringAsFixed(2),
                          color: AppColors.sliverColor,
                          fontSize: 30,
                          fontWeight: FontWeight.bold),
                      const SizedBox(width: 10),
                      const CustomText(
                          text: AppStrings.silverCountrySign,
                          color: AppColors.sliverColor,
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
