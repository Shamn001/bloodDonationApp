import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class Update extends StatefulWidget {
  const Update({super.key});

  @override
  State<Update> createState() => _UpdateState();
}

class _UpdateState extends State<Update> {
  final bloodGroups = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];
  String? selectedGroup;

  final CollectionReference donor = FirebaseFirestore.instance.collection(
    'donor',
  );

  TextEditingController name = TextEditingController();
  TextEditingController phone = TextEditingController();

  void updateDonor(docId) {
    final data = {
      'name': name.text,
      'phone': phone.text,
      'group': selectedGroup,
    };
    donor.doc(docId).update(data).then((value) => Navigator.pop(context));
  }

  bool _init = true;
  late String docId;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_init) {
      final args = ModalRoute.of(context)!.settings.arguments as Map;
      name.text = args['name'];
      phone.text = args['phone'];
      selectedGroup = args['group'];
      docId = args['id'];

      _init = false;
    }
    
  }

  @override
  void dispose() {
    name.dispose();
    phone.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        title: Text(
          'Update Donor',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: TextField(
                controller: name,
                decoration: InputDecoration(
                  label: Text('name'),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: TextField(
                controller: phone,
                keyboardType: TextInputType.number,
                maxLength: 10,
                decoration: InputDecoration(
                  label: Text('Phone Number'),
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButtonFormField(
                value: selectedGroup,
                decoration: InputDecoration(label: Text('Select blood group')),
                items: bloodGroups
                    .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                    .toList(),
                onChanged: (val) {
                  selectedGroup = val as String;
                },
              ),
            ),
            ElevatedButton(
              onPressed: () {
                updateDonor(docId);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                minimumSize: Size(double.infinity, 40),
                shape: BeveledRectangleBorder(),
              ),
              child: Text('Update', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
      ),
    );
  }
}
