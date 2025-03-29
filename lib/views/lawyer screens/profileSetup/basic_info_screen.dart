import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/profile_provider.dart';
import './select_domain_screen.dart';

class BasicInfoScreen extends StatefulWidget {
  @override
  _BasicInfoScreenState createState() => _BasicInfoScreenState();
}

class _BasicInfoScreenState extends State<BasicInfoScreen> {
  final _formKey = GlobalKey<FormState>();

  String? selectedGender;
  String? selectedCountry;
  String? selectedCity;

  final List<String> countries = ['Pakistan', 'USA', 'UK', 'India', 'Canada'];
  final Map<String, List<String>> cities = {
    'Pakistan': ['Lahore', 'Karachi', 'Islamabad'],
    'USA': ['New York', 'Los Angeles', 'Chicago'],
    'UK': ['London', 'Manchester', 'Birmingham'],
    'India': ['Delhi', 'Mumbai', 'Bangalore'],
    'Canada': ['Toronto', 'Vancouver', 'Montreal'],
  };

  void saveData(){
    Provider.of<ProfileProvider>(context,listen: false).updateProfile(gender: selectedGender,
    country: selectedCountry,
      city: selectedCity,
    );

  }

  @override
  Widget build(BuildContext context) {
    final profileProvider = Provider.of<ProfileProvider>(context);

    return Scaffold(
      appBar: AppBar(title: Text("Basic Information")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Please provide your basic information",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.w400)),
              SizedBox(height: 20),

              // Gender Selection
              Text("Gender", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
              Row(
                children: [
                  Radio(
                    value: "Male",
                    activeColor: Colors.brown,
                    groupValue: selectedGender,
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value;
                        profileProvider.updateProfile(gender: value);
                      });
                    },
                  ),
                  Text("Male"),
                  SizedBox(width: 20),
                  Radio(
                    activeColor: Colors.brown,
                    value: "Female",
                    groupValue: selectedGender,
                    onChanged: (value) {
                      setState(() {
                        selectedGender = value;
                        profileProvider.updateProfile(gender: value);
                      });
                    },
                  ),
                  Text("Female"),
                ],
              ),
              if (selectedGender == null)
                Padding(
                  padding: const EdgeInsets.only(left: 10),
                  child: Text(
                    "Please select a gender",
                    style: TextStyle(color: Colors.red, fontSize: 14),
                  ),
                ),

              SizedBox(height: 20),

              // Country Dropdown
              DropdownButtonFormField<String>(
                decoration: InputDecoration(filled: true, fillColor: Colors.brown.shade100),
                hint: Text("Select Country"),
                value: selectedCountry,
                validator: (value) => value == null ? "Please select a country" : null,
                onChanged: (value) {
                  setState(() {
                    selectedCountry = value;
                    selectedCity = null;
                    profileProvider.updateProfile(country: value);
                  });
                },
                items: countries.map((country) {
                  return DropdownMenuItem(
                    value: country,
                    child: Text(country),
                  );
                }).toList(),
              ),

              SizedBox(height: 20),

              // City Dropdown
              DropdownButtonFormField<String>(
                decoration: InputDecoration(filled: true, fillColor: Colors.brown.shade100),
                hint: Text("Select City"),
                value: selectedCity,
                validator: (value) => value == null ? "Please select a city" : null,
                onChanged: (value) {
                  setState(() {
                    selectedCity = value;
                    profileProvider.updateProfile(city: value);
                  });
                },
                items: selectedCountry != null
                    ? cities[selectedCountry]!.map((city) {
                  return DropdownMenuItem(
                    value: city,
                    child: Text(city),
                  );
                }).toList()
                    : [],
              ),

              Spacer(),

              // Skip and Next Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.black26, width: 2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: TextButton(
                        onPressed: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => SelectDomainScreen()),
                          );
                        },
                        child: Text("Skip", style: TextStyle(fontSize: 18, color: Colors.grey)),
                      ),
                    ),
                  ),
                  SizedBox(width: 20),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate() && selectedGender != null) {
                          saveData();
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => SelectDomainScreen()),
                          );
                        } else {
                          setState(() {}); // To refresh validation messages
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.brown,
                        padding: EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text("Next", style: TextStyle(fontSize: 18, color: Colors.white)),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
