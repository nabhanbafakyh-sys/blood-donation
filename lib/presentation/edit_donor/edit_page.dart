import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

// ignore: must_be_immutable
class EditPage extends StatelessWidget {
  EditPage({super.key});

  final bloodgroup = ['A+', 'A-', 'B+', 'B-', 'O+', 'O-', 'AB+', 'AB-'];

  String? selectedgroup;

  CollectionReference donor = FirebaseFirestore.instance.collection('donor');

  TextEditingController donorname = TextEditingController();

  TextEditingController donorphone = TextEditingController();

  @override
  Widget build(BuildContext context) {
    void updatedonor(String docid) {
      final data = {
        'name': donorname.text,
        'phone': donorphone.text,
        'group': selectedgroup,
      };
      donor.doc(docid).update(data).then((value) => Navigator.pop(context));
    }

    final args = ModalRoute.of(context)!.settings.arguments as Map;
    donorname.text = args['name'];
    donorphone.text = args['phone'];
    selectedgroup = args['group'];
    final docid = args['id'];
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Edit donor',
          style: TextStyle(
            color: Colors.black,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Column(
        children: [
          Divider(),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Row(
              children: [
                Icon(Icons.person_2_outlined, size: 15),
                SizedBox(width: 7),
                Text(
                  'Donor name',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: donorname,
              decoration: InputDecoration(
                hintText: 'name',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.only(left: 15),
            child: Row(
              children: [
                Icon(Icons.phone_outlined, size: 15),
                SizedBox(width: 7),
                Text(
                  'phone number',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              keyboardType: TextInputType.number,
              controller: donorphone,
              decoration: InputDecoration(
                hintText: 'Phone number',
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: DropdownButtonFormField(
              initialValue: selectedgroup,
              decoration: InputDecoration(
                label: Text('select blood group'),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              items: bloodgroup
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) {
                selectedgroup = value;
              },
            ),
          ),
          SizedBox(height: 15),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(
              onPressed: () {
                updatedonor(docid);
              },
              style: ButtonStyle(
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
                minimumSize: WidgetStatePropertyAll(Size(double.infinity, 60)),
                backgroundColor: WidgetStatePropertyAll(Colors.red),
              ),
              child: Text(
                'Update',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
