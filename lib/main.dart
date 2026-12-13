import 'package:flutter_navigation_lab/api_screen.dart';
import 'package:flutter_navigation_lab/drawer_screen.dart';
import 'package:flutter_navigation_lab/expansion_panal_screen.dart';
import 'package:flutter_navigation_lab/shared_preferences_screen.dart';
import 'package:flutter_navigation_lab/student_manager/student_home_screen.dart';
import 'package:flutter_navigation_lab/student_manager/student_provider.dart';
import 'package:flutter_navigation_lab/url_launch_screen.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:localstorage/localstorage.dart';

import 'second_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await initLocalStorage();

  runApp(MyApp(localStorage: localStorage));
}

class MyApp extends StatelessWidget {
  final LocalStorage localStorage;

  const MyApp({super.key, required this.localStorage});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => StudentProvider(localStorage: localStorage),
      child: MaterialApp(
        title: 'Flutter Navigation Lab',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
          useMaterial3: true,
        ),
        initialRoute: '/',
        routes: {
          '/': (context) => const StudentHomeScreen(),
          '/sharedpreference': (context) => const SharedPreferencesScreen(),
          '/urllaunch': (context) => const UrlLaunchScreen(),
          '/apiscreen': (context) => const ApiScreen(),
          '/home': (context) => const HomeScreen(),
          '/drawer': (context) => const DrawerScreen(),
          '/expansionpanal': (context) => const ExpansionPanalScreen(),
          '/second': (context) => const SecondScreen(),
        },
      ),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _ageController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String _selectedGender = 'Male';

  String dropdownValue = 'One';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('User Registration')),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(
            icon: Icon(Icons.business),
            label: 'Business',
          ),
        ],
        onTap: (index) {
          /* Handle tap */
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(context, "/expansionpanal");
                },
                child: Text("ExpansionPanel"),
              ),
              SizedBox(
                height: 300,
                child: GridView.count(
                  crossAxisCount: 2,
                  children: List.generate(20, (index) {
                    return Center(child: Text('Item $index'));
                  }),
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  showDialog(
                    context: context,
                    builder: (BuildContext context) {
                      return AlertDialog(
                        title: Text('Alert!'),
                        content: Text('You have been alerted.'),
                        actions: <Widget>[
                          TextButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                            },
                            child: Text('Close'),
                          ),
                        ],
                      );
                    },
                  );
                },
                child: Text("AlertDialog"),
              ),
              Row(
                children: [
                  Flexible(
                    child: Container(
                      color: Colors.red,
                      height: 50,
                      child: ElevatedButton(
                        onPressed: () {
                          final snackBar = SnackBar(
                            content: Text('Yay! A SnackBar!'),
                          );
                          ScaffoldMessenger.of(context).showSnackBar(snackBar);
                        },
                        child: Text("snackBar"),
                      ),
                    ),
                  ),
                  Flexible(child: Container(color: Colors.blue, height: 50)),
                  Flexible(child: Container(color: Colors.yellow, height: 50)),
                ],
              ),
              DropdownButton<String>(
                value: dropdownValue,
                onChanged: (newValue) {
                  setState(() {
                    dropdownValue = newValue!;
                  });
                },
                items: <String>['One', 'Two', 'Three', 'Four']
                    .map<DropdownMenuItem<String>>((String value) {
                      return DropdownMenuItem<String>(
                        value: value,
                        child: Text(value),
                      );
                    })
                    .toList(),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                onPressed: () {
                  Navigator.pushNamed(context, "/drawer");
                },
                child: Text('Submit'),
              ),
              Text(
                'Hello Flutter',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => SecondScreen()),
                  );
                },
                child: Container(color: Colors.blue, width: 100, height: 100),
              ),
              Form(
                child: TextFormField(
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Cannot be empty';
                    }
                    return null;
                  },
                ),
              ),
              TextField(
                decoration: InputDecoration(hintText: 'Enter your username'),
              ),
              ElevatedButton(
                onPressed: () {
                  print('Button Pressed');
                },
                child: Text('Press Me'),
              ),
              Form(
                key: _formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: _nameController,
                      decoration: const InputDecoration(labelText: 'Name'),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your name';
                        }
                        return null;
                      },
                    ),
                    TextFormField(
                      controller: _ageController,
                      decoration: const InputDecoration(labelText: 'Age'),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your age';
                        }
                        return null;
                      },
                    ),
                    ListTile(
                      title: const Text('Date of Birth'),
                      subtitle: Text(
                        '${_selectedDate.toLocal()}'.split(' ')[0],
                      ),
                      trailing: const Icon(Icons.calendar_today),
                      onTap: () async {
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: _selectedDate,
                          firstDate: DateTime(1900),
                          lastDate: DateTime.now(),
                        );
                        if (picked != null && picked != _selectedDate) {
                          setState(() {
                            _selectedDate = picked;
                          });
                        }
                      },
                    ),
                    DropdownButtonFormField<String>(
                      value: _selectedGender,
                      decoration: const InputDecoration(labelText: 'Gender'),
                      items: ['Male', 'Female', 'Other']
                          .map(
                            (String value) => DropdownMenuItem<String>(
                              value: value,
                              child: Text(value),
                            ),
                          )
                          .toList(),
                      onChanged: (String? newValue) {
                        setState(() {
                          _selectedGender = newValue!;
                        });
                      },
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          Navigator.pushNamed(
                            context,
                            '/second',
                            arguments: {
                              'name': _nameController.text,
                              'age': _ageController.text,
                              'dateOfBirth': _selectedDate,
                              'gender': _selectedGender,
                            },
                          );
                        }
                      },
                      child: const Text('Register'),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
