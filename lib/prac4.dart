import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

void main() {
  runApp(const MyWidgetsDemo());
}

class MyWidgetsDemo extends StatelessWidget {
  const MyWidgetsDemo({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: InputHomePage(),
    );
  }
}

class InputHomePage extends StatefulWidget {
  const InputHomePage({super.key});

  @override
  State<InputHomePage> createState() => _InputHomePageState();
}

class _InputHomePageState extends State<InputHomePage> {
  TextEditingController nameCtrl = TextEditingController();
  TextEditingController emailCtrl = TextEditingController();
  TextEditingController passCtrl = TextEditingController();
  TextEditingController numberCtrl = TextEditingController();
  TextEditingController multilineCtrl = TextEditingController();

  String? selectedGender;
  bool agree = false;
  bool notificationOn = false;
  DateTime? selectedDate;
  File? pickedImage;

  // ---------------- IMAGE PICKER ----------------
  Future<void> pickImage() async {
    final picker = ImagePicker();
    final pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        pickedImage = File(pickedFile.path);
      });
    }
  }

  void openImageSourceDialog() {
    showDialog(
      context: context,
      builder: (dialogCtx) {
        return AlertDialog(
          title: const Text("Select Image Source"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.photo),
                title: const Text("Gallery"),
                onTap: () {
                  Navigator.of(dialogCtx, rootNavigator: true).pop();
                  pickImageView(ImageSource.gallery);
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text("Camera"),
                onTap: () {
                  Navigator.of(dialogCtx, rootNavigator: true).pop();
                  pickImageView(ImageSource.camera);
                },
              ),
            ],
          ),
        );
      },
    ); // <-- FIXED MISSING BRACKET
  }

  Future<void> pickImageView(ImageSource sourceParam) async {
    final picker = ImagePicker();

    try {
      final pickedFile = await picker.pickImage(source: sourceParam);

      if (pickedFile != null) {
        setState(() {
          pickedImage = File(pickedFile.path);
        });
      }
    } catch (e) {
      print("Error picking image: $e");
    }
  }

  // ---------------- SHOW TOAST ----------------
  void _showToast() {
    Fluttertoast.showToast(
      msg:
          "Name: ${nameCtrl.text}\nEmail: ${emailCtrl.text}\nPassword: ${passCtrl.text}\nNumber: ${numberCtrl.text}\nMessage: ${multilineCtrl.text}\nGender: $selectedGender\nAgree: $agree\nNotifications: $notificationOn\nDate: $selectedDate\nImage Selected: ${pickedImage != null ? 'Yes' : 'No'}",
      toastLength: Toast.LENGTH_LONG,
      gravity: ToastGravity.CENTER,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Input Fields Example")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            "Profile Image",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          Center(
            child: GestureDetector(
              onTap: openImageSourceDialog, // better UX
              child: CircleAvatar(
                radius: 50,
                backgroundColor: Colors.grey[300],
                backgroundImage: pickedImage != null
                    ? FileImage(pickedImage!)
                    : null,
                child: pickedImage == null
                    ? const Icon(
                        Icons.camera_alt,
                        size: 50,
                        color: Colors.white,
                      )
                    : null,
              ),
            ),
          ),

          const SizedBox(height: 10),

          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.photo),
                    iconSize: 40,
                    onPressed: () => pickImageView(ImageSource.gallery),
                  ),
                  const Text("Gallery"),
                ],
              ),
              const SizedBox(width: 30),
              Column(
                children: [
                  IconButton(
                    icon: const Icon(Icons.camera_alt),
                    iconSize: 40,
                    onPressed: () => pickImageView(ImageSource.camera),
                  ),
                  const Text("Camera"),
                ],
              ),
            ],
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: openImageSourceDialog,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.redAccent,
              padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 14),
            ),
            child: const Text(
              "Select Profile Image",
              style: TextStyle(color: Colors.black),
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: nameCtrl,
            decoration: const InputDecoration(
              labelText: "Name",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: "Email",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: passCtrl,
            obscureText: true,
            decoration: const InputDecoration(
              labelText: "Password",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: numberCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: "Phone / Number",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            controller: multilineCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: "Address / Message",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          DropdownButtonFormField<String>(
            value: selectedGender,
            decoration: const InputDecoration(
              labelText: "Gender",
              border: OutlineInputBorder(),
            ),
            items: [
              "Male",
              "Female",
              "Other",
            ].map((g) => DropdownMenuItem(value: g, child: Text(g))).toList(),
            onChanged: (value) => setState(() => selectedGender = value),
          ),

          const SizedBox(height: 20),

          Row(
            children: [
              Checkbox(
                value: agree,
                onChanged: (val) => setState(() => agree = val!),
              ),
              const Text("I Agree to Terms & Conditions"),
            ],
          ),

          const SizedBox(height: 20),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text("Enable Notifications"),
              Switch(
                value: notificationOn,
                onChanged: (val) => setState(() => notificationOn = val),
              ),
            ],
          ),

          const SizedBox(height: 20),

          ElevatedButton(
            onPressed: () async {
              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: DateTime.now(),
                firstDate: DateTime(2000),
                lastDate: DateTime(2100),
              );
              if (picked != null) setState(() => selectedDate = picked);
            },
            child: Text(
              selectedDate == null
                  ? "Select Date"
                  : "Selected: ${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
            ),
          ),

          const SizedBox(height: 30),

          ElevatedButton(
            onPressed: _showToast,
            child: const Text("Show Toast"),
          ),

          const SizedBox(height: 30),
          const Divider(),

          const Text(
            "ListTile Example",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),

          ListTile(
            leading: const Icon(Icons.person, color: Colors.blue),
            title: const Text("John Doe"),
            subtitle: const Text("Flutter Developer"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => Fluttertoast.showToast(msg: "Tapped John Doe"),
          ),

          ListTile(
            leading: const Icon(Icons.person, color: Colors.green),
            title: const Text("Jane Smith"),
            subtitle: const Text("UI/UX Designer"),
            trailing: const Icon(Icons.arrow_forward_ios),
            onTap: () => Fluttertoast.showToast(msg: "Tapped Jane Smith"),
          ),
        ],
      ),
    );
  }
}
