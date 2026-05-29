import 'package:flutter/material.dart';

import '../models/contractor_model.dart';
import 'login_screen.dart';

class ContractorHomeScreen extends StatelessWidget {
  final ContractorModel contractor;

  const ContractorHomeScreen({
    super.key,
    required this.contractor,
  });

  void logout(
    BuildContext context,
  ) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
      (route) => false,
    );
  }

  Widget buildInfo(
    IconData icon,
    String text,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 15,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.blueAccent,
          ),
          const SizedBox(
            width: 10,
          ),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                fontSize: 16,
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        title: const Text(
          "Panel Contratista",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              logout(context);
            },
            icon: const Icon(
              Icons.logout,
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(
          20,
        ),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.all(
            20,
          ),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(
              20,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(
                  0.05,
                ),
                blurRadius: 10,
                offset: const Offset(
                  0,
                  5,
                ),
              ),
            ],
          ),
          child: Column(
            children: [
              const Icon(
                Icons.engineering,
                size: 90,
                color: Colors.blueAccent,
              ),
              const SizedBox(
                height: 20,
              ),
              Text(
                contractor.fullName,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Text(
                contractor.category,
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[700],
                ),
              ),
              const SizedBox(
                height: 30,
              ),
              buildInfo(
                Icons.email,
                contractor.email,
              ),
              buildInfo(
                Icons.phone,
                contractor.phone,
              ),
              buildInfo(
                Icons.location_on,
                contractor.address,
              ),
              buildInfo(
                Icons.business,
                contractor.company,
              ),
              buildInfo(
                Icons.work,
                contractor.experience,
              ),
              buildInfo(
                Icons.schedule,
                contractor.availability,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
