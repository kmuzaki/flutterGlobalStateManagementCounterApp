// import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'GlobalState.dart';
import 'package:flutter/material.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

void main() => runApp(
  ChangeNotifierProvider(
    create: (context) => GlobalState(),
    child: MyApp(),
  ),
); 

class MyApp extends StatelessWidget { 
  @override Widget build(BuildContext context) { 
    return MaterialApp( 
      home: Scaffold( 
        backgroundColor: Color.fromARGB(255, 206, 255, 251),
        appBar: AppBar(title: Text('Global State Management Example')),
        body: CounterWidget(),
      ), 
    ); 
  } 
} 

class CounterWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    // Access the GlobalState using Provider
    final globalState = Provider.of<GlobalState>(context);
    
    return Column(
      children: [
        // Button to add a new counter
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton(
            onPressed: () {
              // Add a new counter using GlobalState
              globalState.addCounter();
            },
            child: const Text('Add New Counter'),
          ),
        ),
        
        // List of counters
        Expanded(
          child: globalState.counters.isEmpty 
              ? Center(child: Text('No counters yet. Add one!')) 
              : ReorderableListView.builder(
                  itemCount: globalState.counters.length,
                  itemBuilder: (context, index) {
                    return Card(
                      key: ValueKey('counter_$index'),
                      color: globalState.counters[index].bgColor,
                      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
                      child: Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row (
                              children: [
                            // Counter index
                                Text(
                                  '${globalState.counters[index].label}:',
                                  style: Theme.of(context).textTheme.titleLarge,
                                ),

                                IconButton(
                                  onPressed: () {
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        final controller = TextEditingController(text: globalState.counters[index].label);
                                        return AlertDialog(
                                          title: const Text('Edit Label'),
                                          content: TextField(
                                            controller: controller,
                                            decoration: const InputDecoration(labelText: 'Label'),
                                          ),
                                          actions: [
                                            ElevatedButton(
                                              child: const Text('Save'),
                                              onPressed: () {
                                                Provider.of<GlobalState>(context, listen: false)
                                                    .updateCounterLabel(index, controller.text);
                                                Navigator.of(context).pop();
                                              },
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  icon: const Icon(Icons.edit),
                                ),
                              ]
                            ),

                            // Counter value
                            AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              transitionBuilder: (child, animation) => ScaleTransition(
                                scale: CurvedAnimation(parent: animation, curve: Curves.elasticOut),
                                child: child,
                              ),
                              child: Text(
                                '${globalState.counters[index].currentValue}',
                                key: ValueKey(globalState.counters[index].currentValue),
                                style: Theme.of(context).textTheme.headlineSmall,
                              ),
                            ),
                            
                            // Counter controls
                            Row(
                              children: [
                                // Change color button
                                IconButton(
                                  onPressed: () {
                                    Color pickerColor = globalState.counters[index].bgColor;
                                    showDialog(
                                      context: context,
                                      builder: (context) {
                                        return AlertDialog(
                                          title: const Text('Pick a color!'),
                                          content: SingleChildScrollView(
                                            child: ColorPicker(
                                              pickerColor: pickerColor,
                                              onColorChanged: (color) {
                                                pickerColor = color;
                                              },
                                              showLabel: true,
                                              pickerAreaHeightPercent: 0.8,
                                            ),
                                          ),
                                          actions: <Widget>[
                                            ElevatedButton(
                                              child: const Text('Got it'),
                                              onPressed: () {
                                                globalState.updateCounterColor(index, pickerColor);
                                                Navigator.of(context).pop();
                                              },
                                            ),
                                          ],
                                        );
                                      },
                                    );
                                  },
                                  icon: const Icon(Icons.color_lens),
                                ),

                                // Decrement button
                                IconButton(
                                  onPressed: () {
                                    globalState.decrementCounter(index);
                                  },
                                  icon: const Icon(Icons.remove),
                                ),
                                
                                // Increment button
                                IconButton(
                                  onPressed: () {
                                    globalState.incrementCounter(index);
                                  },
                                  icon: const Icon(Icons.add),
                                ),
                                
                                // Remove counter button
                                IconButton(
                                  onPressed: () {
                                    globalState.removeCounter(index);
                                  },
                                  icon: const Icon(Icons.delete),
                                  color: Colors.red,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                  onReorder: (globalOldIndex, globalNewIndex) {
                    globalState.reorderCounters(globalOldIndex, globalNewIndex);
                  },
                ),
        ),
      ],
    );
  }
}