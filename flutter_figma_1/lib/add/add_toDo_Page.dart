import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_figma_1/add/ass_state.dart';

import '../data/todo_repository.dart';
import 'add_cubit.dart';
import 'add_view_model.dart';

class AddPage extends StatefulWidget {
  final TodoRepository repo;

  const AddPage({super.key, required this.repo});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final vm = AddViewModel(widget.repo);

    return BlocProvider(
      create: (_) => AddCubit(vm),
      child: BlocListener<AddCubit, AddState>(
        listener: (context, state) {
          if (state.isSaved) Navigator.pop(context, true);
        },
        child: Scaffold(
          appBar: AppBar(title: const Text('Новая задача')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: BlocBuilder<AddCubit, AddState>(
              builder: (context, state) {
                return Column(
                  children: [
                    TextField(
                      controller: controller,
                      onChanged: (_) =>
                          context.read<AddCubit>().clearError(),
                      decoration: const InputDecoration(
                        hintText: 'Введите название задачи',
                        border: OutlineInputBorder(),
                      ),
                    ),
                    if (state.showError)
                      const Padding(
                        padding: EdgeInsets.only(top: 6),
                        child: Text(
                          'Заполните поле',
                          style: TextStyle(color: Colors.red),
                        ),
                      ),
                    const Spacer(),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton(
                        onPressed: () {
                          context.read<AddCubit>().save(controller.text);
                        },
                        child: const Text('Сохранить'),
                      ),
                    )
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}