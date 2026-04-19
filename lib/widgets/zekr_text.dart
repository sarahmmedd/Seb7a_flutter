import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_2/seb7a_cubit/seb7a_cubit.dart';

class ZekrText extends StatelessWidget {
  const ZekrText({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<Seb7aCubit, Seb7aState>(
      builder: (context, state) {
        final cubit = context.read<Seb7aCubit>();

        return Text(
          cubit.azkar[state.zekrIndex],
          style: const TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        );
      },
    );
  }
}