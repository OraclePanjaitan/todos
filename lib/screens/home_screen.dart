import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/todo_provider.dart';
import '../widgets/todo_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();

  Color selectedColor = Colors.blue;

  final List<Color> colors = [
    Colors.blueAccent,
    Colors.greenAccent,
    Colors.orangeAccent,
    Colors.yellowAccent,
    Colors.redAccent,
  ];

  @override
  Widget build(BuildContext context) {

    final provider = Provider.of<TodoProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todo List'),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),

        child: Column(
          children: [

            // TITLE
            TextField(
              controller: titleController,

              decoration: const InputDecoration(
                labelText: 'Title',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // DESCRIPTION
            TextField(
              controller: descriptionController,
              maxLines: 3,

              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            // COLOR PICKER
            Row(
              children: colors.map((color) {

                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedColor = color;
                    });
                  },

                  child: Container(
                    margin: const EdgeInsets.only(right: 10),
                    width: 35,
                    height: 35,

                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,

                      border: selectedColor == color
                          ? Border.all(
                        color: Colors.black,
                        width: 3,
                      )
                          : null,
                    ),
                  ),
                );
              }).toList(),
            ),

            const SizedBox(height: 15),

            // BUTTON
            SizedBox(
              width: double.infinity,

              child: ElevatedButton(
                onPressed: () {

                  provider.addTodo(
                    title: titleController.text,
                    description: descriptionController.text,
                    color: selectedColor,
                  );

                  titleController.clear();
                  descriptionController.clear();
                },

                child: const Text('Tambah'),
              ),
            ),

            const SizedBox(height: 20),

            // FILTER TAB
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,

              children: [

                // ALL
                FilterChip(
                  label: Text(
                    'All (${provider.totalTodos})',
                  ),

                  selected:
                  provider.filter == FilterStatus.all,

                  onSelected: (_) {
                    provider.setFilter(FilterStatus.all);
                  },
                ),

                // ACTIVE
                FilterChip(
                  label: Text(
                    'Active (${provider.activeTodos})',
                  ),

                  selected:
                  provider.filter == FilterStatus.active,

                  onSelected: (_) {
                    provider.setFilter(FilterStatus.active);
                  },
                ),

                // DONE
                FilterChip(
                  label: Text(
                    'Done (${provider.doneTodos})',
                  ),

                  selected:
                  provider.filter == FilterStatus.done,

                  onSelected: (_) {
                    provider.setFilter(FilterStatus.done);
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            // LIST TODO
            Expanded(
              child: provider.todos.isEmpty

                  ? const Center(
                child: Text('Belum ada todo'),
              )

                  : ListView.builder(
                itemCount: provider.todos.length,

                itemBuilder: (context, index) {

                  final todo = provider.todos[index];

                  return TodoTile(todo: todo);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}