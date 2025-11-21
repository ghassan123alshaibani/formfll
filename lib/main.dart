import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const CompleteFormExample(),
    );
  }
}

class CompleteFormExample extends StatefulWidget {
  const CompleteFormExample({super.key});

  @override
  State<CompleteFormExample> createState() => _CompleteFormExampleState();
}

class _CompleteFormExampleState extends State<CompleteFormExample> {

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final phoneController = TextEditingController();
  final ageController = TextEditingController();
  final bioController = TextEditingController();

  String? gender;
  String? country;
  String? experienceLevel;
  double satisfaction = 3.0;
  double progress = 50;
  RangeValues budgetRange = const RangeValues(20, 80);

  DateTime? birthDate;
  TimeOfDay? preferredTime;

  List<String> selectedSkills = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Complete Form Example"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _title("Personal Information"),
            _input(Icons.person, "Full Name *", controller: nameController),
            _input(Icons.email, "Email Address *", controller: emailController),
            _input(Icons.lock, "Password *",
                obscure: true, controller: passwordController),
            _input(Icons.phone, "Phone Number", controller: phoneController),
            _input(Icons.cake, "Age", controller: ageController),

            const SizedBox(height: 20),
            _title("Demographics"),
            _dropdown("Select your gender", ["Male", "Female", "Other"], (v) {
              setState(() => gender = v);
            }),
            const SizedBox(height: 10),
            _dropdown(
                "Select your country",
                ["Yemen", "Saudi Arabia", "USA", "UK"],
                    (v) => setState(() => country = v)),

            const SizedBox(height: 20),
            _title("Date & Time"),
            _datePicker(),
            const SizedBox(height: 10),
            _timePicker(),

            const SizedBox(height: 20),
            _title("Skills & Experience"),
            _dropdown("Select your experience level",
                ["Beginner", "Intermediate", "Expert"],
                    (v) => setState(() => experienceLevel = v)),
            const SizedBox(height: 15),
            _skillsChips(),
            const SizedBox(height: 15),
            _bioBox(),

            const SizedBox(height: 20),
            _title("Ratings & Preferences"),

            Text("Satisfaction Rating: ${satisfaction.toStringAsFixed(1)}"),
            Slider(
                min: 1,
                max: 5,
                value: satisfaction,
                onChanged: (v) => setState(() => satisfaction = v)),

            Text("Progress Level: ${progress.toInt()}%"),
            Slider(
                min: 0,
                max: 100,
                value: progress,
                onChanged: (v) => setState(() => progress = v)),

            Text(
                "Budget Range: \$${budgetRange.start.toInt()} - \$${budgetRange.end.toInt()}"),
            RangeSlider(
              min: 0,
              max: 100,
              values: budgetRange,
              onChanged: (v) => setState(() => budgetRange = v),
            ),

            const SizedBox(height: 25),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  print("========== FORM DATA ==========");
                  print("Name: ${nameController.text}");
                  print("Email: ${emailController.text}");
                  print("Password: ${passwordController.text}");
                  print("Phone: ${phoneController.text}");
                  print("Age: ${ageController.text}");
                  print("Gender: $gender");
                  print("Country: $country");
                  print("Experience: $experienceLevel");
                  print("Skills: $selectedSkills");
                  print("Satisfaction: $satisfaction");
                  print("Progress: $progress%");
                  print(
                      "Budget Range: ${budgetRange.start.toInt()} - ${budgetRange.end.toInt()}");
                  print("Birth Date: $birthDate");
                  print("Preferred Time: $preferredTime");
                  print("Bio: ${bioController.text}");
                  print("================================");
                },
                child: const Text("Submit"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _title(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Text(text,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
    );
  }

  Widget _input(IconData icon, String hint,
      {bool obscure = false, TextEditingController? controller}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: TextField(
        controller: controller,
        obscureText: obscure,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          labelText: hint,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        ),
      ),
    );
  }

  Widget _dropdown(
      String hint, List<String> items, Function(String?) onChanged) {
    return DropdownButtonFormField(
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      hint: Text(hint),
      items:
      items.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
      onChanged: onChanged,
    );
  }

  Widget _datePicker() {
    return ElevatedButton.icon(
      icon: const Icon(Icons.date_range),
      label: const Text("Birth Date"),
      onPressed: () async {
        DateTime? date = await showDatePicker(
          context: context,
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
          initialDate: DateTime.now(),
        );

        if (date != null) setState(() => birthDate = date);
      },
    );
  }

  Widget _timePicker() {
    return ElevatedButton.icon(
      icon: const Icon(Icons.access_time),
      label: const Text("Preferred Time"),
      onPressed: () async {
        TimeOfDay? time =
        await showTimePicker(context: context, initialTime: TimeOfDay.now());

        if (time != null) setState(() => preferredTime = time);
      },
    );
  }

  Widget _skillsChips() {
    List<String> skills = [
      "Flutter",
      "Dart",
      "Firebase",
      "API Integration",
      "State Management",
      "UI/UX Design",
      "Testing"
    ];

    return Wrap(
      spacing: 8,
      children: skills.map((skill) {
        bool isSelected = selectedSkills.contains(skill);

        return FilterChip(
          label: Text(skill),
          selected: isSelected,
          onSelected: (value) {
            setState(() {
              if (isSelected) {
                selectedSkills.remove(skill);
              } else {
                selectedSkills.add(skill);
              }
            });

            print("Skill clicked: $skill");
            print("Current skills: $selectedSkills");
          },
        );
      }).toList(),
    );
  }

  Widget _bioBox() {
    return TextField(
      controller: bioController,
      maxLines: 5,
      decoration: InputDecoration(
        labelText: "Bio/Description",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}