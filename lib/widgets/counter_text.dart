import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_application_2/seb7a_cubit/seb7a_cubit.dart';

class CounterText extends StatelessWidget {
  const CounterText({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<Seb7aCubit, Seb7aState>(
      builder: (context, state) {
        return Text(
          '${state.count}',
          style: const TextStyle(
            fontSize: 80,
            fontWeight: FontWeight.bold,
          ),
        );
      },
    );
  }
}