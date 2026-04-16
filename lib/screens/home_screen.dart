import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:lottie/lottie.dart';
import 'package:shimmer/shimmer.dart';
import 'package:traveling_app/const/colors/app_colors.dart';
import 'package:traveling_app/cubit/home_cubit.dart';
import 'package:traveling_app/cubit/home_state.dart';
import 'package:traveling_app/widgets/home_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/home.png'),
              alignment: Alignment.topCenter,
            ),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: [
                ListTile(
                  title: Text(
                    'Hi, Paul',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      fontSize: 28,
                      color: AppColors.white,
                    ),
                  ),
                  subtitle: Text(
                    '2.000 points',
                    style: GoogleFonts.inter(
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                      color: AppColors.amber,
                    ),
                  ),
                  trailing: const CircleAvatar(radius: 25),
                ),

                const SizedBox(height: 15),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 15),
                  child: CustomTextWidget(),
                ),

                const SizedBox(height: 14),

                Image.asset(
                  'assets/images/ticket.png',
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.fill,
                ),

                const SizedBox(height: 64, child: Center(child: Text('coming soon'))),

                const SizedBox(height: 17),

                CustomText(text: 'Journey together'),

                const SizedBox(height: 10),

                // -------------------- HORIZONTAL LIST --------------------
                SizedBox(
                  height: 238,
                  child: BlocBuilder<HomeCubit, HomeState>(
                    builder: (context, state) {
                      if (state is HomeLoadingState) {
                        return ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          scrollDirection: Axis.horizontal,
                          itemCount: 6,
                          itemBuilder: (_, __) => Shimmer.fromColors(
                            baseColor: Colors.grey.shade300,
                            highlightColor: Colors.grey.shade100,
                            child: Container(
                              margin: const EdgeInsets.only(right: 13),
                              width: 160,
                              decoration: BoxDecoration(
                                color: Colors.grey.shade300,
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                          ),
                        );
                      } else if (state is HomeErrorState) {
                        return Center(child: Text(state.errorText));
                      } else if (state is HomeLoadedState) {
                        return ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 15),
                          scrollDirection: Axis.horizontal,
                          itemCount: state.data.length,
                          itemBuilder: (_, int index) {
                            return Container(
                              margin: const EdgeInsets.only(
                                right: 13,
                                bottom: 10,
                                top: 10,
                              ),
                              width: 160,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: AppColors.white,
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.grey.shade400,
                                    blurRadius: 8,
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Expanded(
                                    child: ClipRRect(
                                      borderRadius: const BorderRadius.vertical(
                                        top: Radius.circular(10),
                                      ),
                                      child: Image.network(
                                        state.data[index].mountainImg,
                                        fit: BoxFit.cover,
                                        width: double.infinity,
                                        errorBuilder: (_, __, ___) => Center(
                                          child: LottieBuilder.asset(
                                            'assets/lotties/file.json',
                                            height: 50,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            state.data[index].name,
                                            style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w600,
                                              fontSize: 14,
                                              color: AppColors.green,
                                            ),
                                          ),
                                          Text(
                                            state.data[index].location,
                                            style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w400,
                                              fontSize: 9,
                                              color: AppColors.grey,
                                            ),
                                          ),
                                          const rowwidget(),
                                          const Spacer(),
                                          Row(
                                            children: [
                                              Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Start from',
                                                    style: GoogleFonts.inter(
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 10,
                                                      color: AppColors.grey,
                                                    ),
                                                  ),
                                                  Text(
                                                    '\$ 150/pax',
                                                    style: GoogleFonts.inter(
                                                      fontWeight: FontWeight.w400,
                                                      fontSize: 12,
                                                      color: AppColors.green,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              const Spacer(),
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                  vertical: 4,
                                                  horizontal: 10,
                                                ),
                                                decoration: BoxDecoration(
                                                  borderRadius: BorderRadius.circular(16),
                                                  color: AppColors.green,
                                                ),
                                                child: Text(
                                                  '3D2N',
                                                  style: GoogleFonts.inter(
                                                    fontWeight: FontWeight.w400,
                                                    fontSize: 12,
                                                    color: AppColors.white,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            );
                          },
                        );
                      }
                      return const SizedBox();
                    },
                  ),
                ),

                CustomText(text: 'Hotels recomendation for you'),

                // -------------------- VERTICAL LIST --------------------
                BlocBuilder<HomeCubit, HomeState>(
                  builder: (context, state) {
                    if (state is HomeLoadingState) {
                      return ListView.builder(
                        itemCount: 5,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (_, __) => Shimmer.fromColors(
                          baseColor: Colors.grey.shade300,
                          highlightColor: Colors.grey.shade100,
                          child: Container(
                            margin: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 6,
                            ),
                            height: 105,
                            width: double.infinity,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade300,
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      );
                    } else if (state is HomeErrorState) {
                      return Center(child: Text(state.errorText));
                    } else if (state is HomeLoadedState) {
                      final list = state.data.length > 10
                          ? state.data.skip(10).take(5).toList()
                          : state.data;

                      return ListView.builder(
                        itemCount: list.length,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (_, int index) {
                          return Container(
                            padding: EdgeInsets.all(1),
                            width: double.infinity,
                            height: 105,
                            margin: const EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              color: AppColors.white,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.shade400,
                                  blurRadius: 5,
                                ),
                              ],
                            ),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.network(
                                    list[index].mountainImg,
                                    width: 100,
                                    height: double.infinity,
                                    fit: BoxFit.cover,
                                    errorBuilder: (_, __, ___) => SizedBox(
                                      width: 100,
                                      child: Center(
                                        child: LottieBuilder.asset(
                                          'assets/lotties/file.json',
                                          height: 50,
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 5,
                                      horizontal: 10,
                                    ),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          list[index].name,
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            fontSize: 16,
                                            color: AppColors.green,
                                          ),
                                        ),
                                        Text(
                                          list[index].location,
                                          style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 9,
                                            color: AppColors.grey,
                                          ),
                                        ),
                                        const rowwidget(),
                                        Padding(
                                          padding: const EdgeInsets.only(right: 10),
                                          child: Text(
                                            list[index].description,
                                            maxLines: 2,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.inter(
                                              fontWeight: FontWeight.w500,
                                              fontSize: 10,
                                              color: AppColors.grey,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      );
                    }
                    return const SizedBox();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class rowwidget extends StatelessWidget {
  const rowwidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(Icons.star, color: AppColors.amber, size: 15),
        const SizedBox(width: 3),
        Text(
          '4.5',
          style: GoogleFonts.inter(
            fontWeight: FontWeight.w400,
            fontSize: 12,
            color: AppColors.grey,
          ),
        ),
      ],
    );
  }
}