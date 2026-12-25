
import 'package:flutter/material.dart';

void main() {
  runApp(const ShnuviApp());
}

class ShnuviApp extends StatelessWidget {
  const ShnuviApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'SHNUVI',
      theme: ThemeData(
        colorSchemeSeed: const Color(0xFF173B57),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F7FA),
      ),
      home: const StateScreen(),
    );
  }
}

class StateScreen extends StatefulWidget {
  const StateScreen({super.key});

  @override
  State<StateScreen> createState() => _StateScreenState();
}

class _StateScreenState extends State<StateScreen> {
  final List<String> states = [
    'Kerala',
    'Maharashtra',
    'Tamil Nadu',
  ];

  void addState() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New State'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Enter State Name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty &&
                  !states.any((s) => s.toLowerCase() == name.toLowerCase())) {
                setState(() => states.add(name));
              }
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'SHNUVI',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const SizedBox(height: 20),
          const Text(
            'SELECT YOUR STATE',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.blueGrey,
              letterSpacing: 1.5,
            ),
          ),
          const SizedBox(height: 16),
          ...states.map(
            (state) => Card(
              child: ListTile(
                leading: const Icon(Icons.location_on_outlined),
                title: Text(
                  state,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => PartyScreen(stateName: state),
                    ),
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: addState,
            icon: const Icon(Icons.add),
            label: const Text('ADD NEW STATE'),
          ),
        ],
      ),
    );
  }
}

class PartyScreen extends StatefulWidget {
  final String stateName;

  const PartyScreen({super.key, required this.stateName});

  @override
  State<PartyScreen> createState() => _PartyScreenState();
}

class _PartyScreenState extends State<PartyScreen> {
  final List<String> parties = [];

  void addParty() {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add New Party'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(
            hintText: 'Party Name',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              final name = controller.text.trim();
              if (name.isNotEmpty) {
                setState(() => parties.add(name));
              }
              Navigator.pop(context);
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final sorted = [...parties]..sort();

    return Scaffold(
      appBar: AppBar(title: Text(widget.stateName)),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: addParty,
        icon: const Icon(Icons.add),
        label: const Text('Add Party'),
      ),
      body: sorted.isEmpty
          ? const Center(child: Text('No parties added yet'))
          : ListView.builder(
              itemCount: sorted.length,
              itemBuilder: (context, index) => Card(
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 5,
                ),
                child: ListTile(
                  title: Text(sorted[index]),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => PartyDetails(
                          partyName: sorted[index],
                          stateName: widget.stateName,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
    );
  }
}

class PartyDetails extends StatelessWidget {
  final String partyName;
  final String stateName;

  const PartyDetails({
    super.key,
    required this.partyName,
    required this.stateName,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(partyName)),
      body: Center(
        child: Text('$partyName\n$stateName'),
      ),
    );
  }
}
