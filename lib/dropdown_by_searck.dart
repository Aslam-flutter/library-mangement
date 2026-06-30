import 'package:flutter/material.dart';

class IssueBoo extends StatefulWidget {
  const IssueBoo({super.key});

  @override
  State<IssueBoo> createState() => _IssueBooState();
}

class _IssueBooState extends State<IssueBoo> {
  final users = ['John Doe', 'Aydin', 'Ayisha', 'Muhammed', 'Arjun'];

  String selectedUser = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(16),

        child: Column(
          children: [
            Autocomplete<String>(
              optionsBuilder: (TextEditingValue value) {
                if (value.text.isEmpty) {
                  return [];
                }

                return users.where((user) {
                  return user.toLowerCase().contains(value.text.toLowerCase());
                });
              },

              onSelected: (user) {
                setState(() {
                  selectedUser = user;
                });
              },

              fieldViewBuilder: (context, controller, focusNode, onSubmit) {
                return TextField(
                  controller: controller,

                  focusNode: focusNode,
                  decoration: InputDecoration(
                    hintText: 'Search user',

                    prefixIcon: Icon(Icons.search),

                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                );
              },

              optionsViewBuilder: (context, onSelected, options) {
                return Align(
                  alignment: Alignment.topLeft,

                  child: Material(
                    elevation: 4,

                    borderRadius: BorderRadius.circular(12),

                    child: Container(
                      width: 330,

                      constraints: BoxConstraints(maxHeight: 220),

                      child: ListView.builder(
                        itemCount: options.length,

                        itemBuilder: (context, index) {
                          final user = options.elementAt(index);

                          return ListTile(
                            leading: CircleAvatar(child: Icon(Icons.person)),

                            title: Text(user),

                            onTap: () => onSelected(user),
                          );
                        },
                      ),
                    ),
                  ),
                );
              },
            ),

            SizedBox(height: 20),

            Text('Selected: $selectedUser'),
          ],
        ),
      ),
    );
  }
}
