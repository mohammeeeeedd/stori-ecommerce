import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_ecommerce/presentation/auth/bloc/age_selection_cubit.dart';
import 'package:flutter_ecommerce/presentation/auth/bloc/ages_display_cubit.dart';
import 'package:flutter_ecommerce/presentation/auth/bloc/ages_display_states.dart';

class Ages extends StatelessWidget {
  const Ages({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height / 2.5,
      child: BlocBuilder<AgesDisplayCubit, AgesDisplayStates>(
        builder: (context, state) {
          if (state is LoadingState) {
            return const Center(child: CircularProgressIndicator());
          }
          if (state is LoadedState) {
            return _agesList(state.ages);
          }
          if (state is ErrorState) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _agesList(List<QueryDocumentSnapshot<Map<String, dynamic>>> ages) {
    return Builder(
      builder: (context) {
        return MediaQuery.removePadding(
          context: context,
          removeTop: true,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  context.read<AgeSelectionCubit>().selectAge(
                    ages[index]['value'].toString(),
                  );
                  Navigator.pop(context);
                },
                child: Text(
                  ages[index]['value'],
                  style: const TextStyle(
                    fontWeight: FontWeight.w400,
                    fontSize: 20,
                  ),
                ),
              );
            },
            separatorBuilder: (context, index) => const SizedBox(height: 10),
            itemCount: ages.length,
          ),
        );
      },
    );
  }
}
