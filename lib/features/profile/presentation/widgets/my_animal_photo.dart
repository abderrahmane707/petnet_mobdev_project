import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_cubit.dart';
import 'package:petnet_mobdev_project/features/animals/logic/animals_state.dart';
import 'package:petnet_mobdev_project/features/animals/presentation/widgets/animal_image.dart';

/// Picture of one of my animals: local file, else thumbnail, else paw.
class MyAnimalPhoto extends StatelessWidget {
  const MyAnimalPhoto({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnimalsCubit, AnimalsState>(
      builder: (context, state) {
        for (final animal in state.animals) {
          if (animal.id == id) {
            return AnimalImage(animal: animal, iconSize: 28);
          }
        }
        return const Icon(Icons.pets, size: 28);
      },
    );
  }
}