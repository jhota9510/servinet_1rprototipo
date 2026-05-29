import 'package:flutter/material.dart';

import '../models/contractor_model.dart';

class ContractorProfileScreen extends StatelessWidget {
  final ContractorModel contractor;

  const ContractorProfileScreen({
    super.key,
    required this.contractor,
  });

  Widget buildInfo(
    IconData icon,
    String text,
  ) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 18,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: Colors.blueAccent,
          ),
          const SizedBox(
            width: 15,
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
      backgroundColor: const Color(
        0xFFF5F7FA,
      ),
      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        title: const Text(
          "Perfil del Contratista",
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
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
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Colors.blueAccent,
                  child: Icon(
                    Icons.engineering,
                    size: 50,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Text(
                  contractor.fullName,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(
                  height: 30,
                ),
                buildInfo(
                  Icons.category,
                  contractor.category,
                ),
                buildInfo(
                  Icons.phone,
                  contractor.phone,
                ),
                buildInfo(
                  Icons.email,
                  contractor.email,
                ),
                buildInfo(
                  Icons.location_on,
                  contractor.address,
                ),
                buildInfo(
                  Icons.badge,
                  contractor.document,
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
      ),
    );
  }
}
