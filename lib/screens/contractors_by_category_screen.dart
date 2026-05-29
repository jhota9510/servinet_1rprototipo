import 'package:flutter/material.dart';

import '../models/contractor_model.dart';
import '../services/contractor_services.dart';
import 'contractor_profile_screen.dart';

class ContractorsByCategoryScreen extends StatefulWidget {
  final String categoryName;

  const ContractorsByCategoryScreen({
    super.key,
    required this.categoryName,
  });

  @override
  State<ContractorsByCategoryScreen> createState() =>
      _ContractorsByCategoryScreenState();
}

class _ContractorsByCategoryScreenState
    extends State<ContractorsByCategoryScreen> {
  final ContractorServices _contractorService = ContractorServices();

  List<ContractorModel> contractors = [];

  bool isLoading = true;

  @override
  void initState() {
    super.initState();

    loadContractors();
  }

  Future<void> loadContractors() async {
    final data = await _contractorService.getContractors();

    final filtered = data
        .where(
          (contractor) => contractor.category == widget.categoryName,
        )
        .toList();

    setState(() {
      contractors = filtered;
      isLoading = false;
    });
  }

  Widget buildContractorCard(
    ContractorModel contractor,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(
        20,
      ),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ContractorProfileScreen(
              contractor: contractor,
            ),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.only(
          bottom: 20,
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
        child: Padding(
          padding: const EdgeInsets.all(
            15,
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(
                  15,
                ),
                decoration: BoxDecoration(
                  color: Colors.blueAccent.withOpacity(
                    0.1,
                  ),
                  borderRadius: BorderRadius.circular(
                    50,
                  ),
                ),
                child: const Icon(
                  Icons.engineering,
                  color: Colors.blueAccent,
                  size: 35,
                ),
              ),
              const SizedBox(
                width: 15,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      contractor.fullName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      contractor.category,
                      style: TextStyle(
                        color: Colors.grey[700],
                      ),
                    ),
                    const SizedBox(
                      height: 5,
                    ),
                    Text(
                      contractor.phone,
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
        title: Text(
          widget.categoryName,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : contractors.isEmpty
              ? Center(
                  child: Text(
                    "No hay contratistas en ${widget.categoryName}",
                    style: const TextStyle(
                      fontSize: 18,
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(
                    20,
                  ),
                  child: ListView.builder(
                    itemCount: contractors.length,
                    itemBuilder: (context, index) {
                      final contractor = contractors[index];

                      return buildContractorCard(
                        contractor,
                      );
                    },
                  ),
                ),
    );
  }
}
