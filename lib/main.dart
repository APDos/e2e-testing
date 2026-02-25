import 'package:flutter/material.dart';

void main() {
  runApp(const E2eSandboxApp());
}

class E2eSandboxApp extends StatelessWidget {
  const E2eSandboxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter E2E Sandbox',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      initialRoute: HomePage.routeName,
      routes: {
        HomePage.routeName: (context) => const HomePage(),
        FormsPage.routeName: (context) => const FormsPage(),
        ListPage.routeName: (context) => const ListPage(),
        DetailsPage.routeName: (context) => const DetailsPage(),
      },
    );
  }
}

class HomePage extends StatelessWidget {
  static const routeName = '/';

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Flutter E2E Sandbox',
              key: Key('home_title'),
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'Use this app to drive your end-to-end tests. '
              'Navigation buttons below take you to pages with different types '
              'of widgets and interactions.',
              key: Key('home_description'),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              key: const Key('nav_to_forms'),
              onPressed: () => Navigator.pushNamed(context, FormsPage.routeName),
              child: const Text('Go to Forms Page'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              key: const Key('nav_to_list'),
              onPressed: () => Navigator.pushNamed(context, ListPage.routeName),
              child: const Text('Go to List Page'),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              key: const Key('nav_to_details'),
              onPressed: () => Navigator.pushNamed(context, DetailsPage.routeName),
              child: const Text('Go to Details Page'),
            ),
          ],
        ),
      ),
    );
  }
}

class FormsPage extends StatefulWidget {
  static const routeName = '/forms';

  const FormsPage({super.key});

  @override
  State<FormsPage> createState() => _FormsPageState();
}

class _FormsPageState extends State<FormsPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  String _submittedSummary = '';

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        _submittedSummary =
            'Submitted: name=${_nameController.text}, email=${_emailController.text}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Forms Page'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Simple form for testing text entry and validation.',
              key: Key('forms_description'),
            ),
            const SizedBox(height: 16),
            Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    key: const Key('name_field'),
                    controller: _nameController,
                    decoration: const InputDecoration(
                      labelText: 'Name',
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter a name';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    key: const Key('email_field'),
                    controller: _emailController,
                    decoration: const InputDecoration(
                      labelText: 'Email',
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter an email';
                      }
                      if (!value.contains('@')) {
                        return 'Please enter a valid email';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  FilledButton(
                    key: const Key('submit_button'),
                    onPressed: _submit,
                    child: const Text('Submit'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Text(
              _submittedSummary.isEmpty
                  ? 'No submission yet.'
                  : _submittedSummary,
              key: const Key('submission_summary'),
            ),
          ],
        ),
      ),
    );
  }
}

class ListPage extends StatefulWidget {
  static const routeName = '/list';

  const ListPage({super.key});

  @override
  State<ListPage> createState() => _ListPageState();
}

class _ListPageState extends State<ListPage> {
  final List<String> _items = List.generate(20, (index) => 'Item ${index + 1}');
  String _lastTapped = 'None';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Page'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Tap an item below.',
                  key: Key('list_description'),
                ),
                Text(
                  'Last tapped: $_lastTapped',
                  key: const Key('last_tapped_label'),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              key: const Key('items_list'),
              itemCount: _items.length,
              itemBuilder: (context, index) {
                final item = _items[index];
                return ListTile(
                  key: Key('item_tile_$index'),
                  title: Text(item),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    setState(() {
                      _lastTapped = item;
                    });
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class DetailsPage extends StatefulWidget {
  static const routeName = '/details';

  const DetailsPage({super.key});

  @override
  State<DetailsPage> createState() => _DetailsPageState();
}

class _DetailsPageState extends State<DetailsPage> {
  bool _switchValue = false;
  double _sliderValue = 0.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Details Page'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Page with toggles and sliders for interaction testing.',
              key: Key('details_description'),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Enable feature'),
                Switch(
                  key: const Key('feature_switch'),
                  value: _switchValue,
                  onChanged: (value) {
                    setState(() {
                      _switchValue = value;
                    });
                  },
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'Slider value: ${_sliderValue.toStringAsFixed(1)}',
              key: const Key('slider_value_label'),
            ),
            Slider(
              key: const Key('value_slider'),
              value: _sliderValue,
              min: 0,
              max: 100,
              divisions: 20,
              label: _sliderValue.toStringAsFixed(1),
              onChanged: (value) {
                setState(() {
                  _sliderValue = value;
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}

