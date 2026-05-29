import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/category_model.dart';
import '../models/contractor_model.dart';
import '../services/category_service.dart';
import '../services/contractor_services.dart';

class RegisterContractorScreen extends StatefulWidget {
  final ContractorModel? contractor;

  const RegisterContractorScreen({
    super.key,
    this.contractor,
  });

  @override
  State<RegisterContractorScreen> createState() =>
      _RegisterContractorScreenState();
}

class _RegisterContractorScreenState extends State<RegisterContractorScreen> {
  final _formKey = GlobalKey<FormState>();

  final ContractorServices _contractorService = ContractorServices();

  final ServiceCategoryService _categoryService = ServiceCategoryService();

  List<ServiceCategoryModel> categories = [];

  bool isLoading = false;

  bool obscurePassword = true;

  String? selectedCategory;

  DateTime? selectedDate;

  final fullNameController = TextEditingController();

  final emailController = TextEditingController();

  final phoneController = TextEditingController();

  final usernameController = TextEditingController();

  final passwordController = TextEditingController();

  final addressController = TextEditingController();

  final documentController = TextEditingController();

  final experienceController = TextEditingController();

  final companyController = TextEditingController();

  final availabilityController = TextEditingController();

  @override
  void initState() {
    super.initState();

    loadCategories();

    if (widget.contractor != null) {
      fullNameController.text = widget.contractor!.fullName;

      emailController.text = widget.contractor!.email;

      phoneController.text = widget.contractor!.phone;

      usernameController.text = widget.contractor!.username;

      passwordController.text = widget.contractor!.password;

      addressController.text = widget.contractor!.address;

      documentController.text = widget.contractor!.document;

      experienceController.text = widget.contractor!.experience;

      companyController.text = widget.contractor!.company;

      availabilityController.text = widget.contractor!.availability;

      selectedCategory = widget.contractor!.category;

      selectedDate = widget.contractor!.birthDate;
    }
  }

  Future<void> loadCategories() async {
    final data = await _categoryService.getCategories();

    setState(() {
      categories = data;
    });
  }

  Future<void> pickBirthDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  Future<void> saveContractor() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    if (selectedDate == null) {
      return;
    }

    const uuid = Uuid();

    final contractor = ContractorModel(
      id: widget.contractor?.id ?? uuid.v4(),
      fullName: fullNameController.text.trim(),
      document: documentController.text.trim(),
      phone: phoneController.text.trim(),
      email: emailController.text.trim(),
      address: addressController.text.trim(),
      category: selectedCategory!,
      experience: experienceController.text.trim(),
      company: companyController.text.trim(),
      availability: availabilityController.text.trim(),
      username: usernameController.text.trim(),
      password: passwordController.text.trim(),
      birthDate: selectedDate!,
    );

    if (widget.contractor == null) {
      await _contractorService.addContractor(
        contractor,
      );
    } else {
      await _contractorService.updateContractor(
        contractor,
      );
    }

    Navigator.pop(context);
  }

  InputDecoration customInput(
    String label,
    IconData icon,
  ) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(
        icon,
        color: Colors.blueAccent,
      ),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FA),
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        centerTitle: true,
        title: Text(
          widget.contractor == null
              ? "Registrar Contratista"
              : "Editar Contratista",
          style: const TextStyle(
            color: Colors.white,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: fullNameController,
                decoration: customInput(
                  "Nombre",
                  Icons.person,
                ),
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: selectedCategory,
                decoration: customInput(
                  "Categoría",
                  Icons.category,
                ),
                items: categories.map(
                  (category) {
                    return DropdownMenuItem(
                      value: category.name,
                      child: Text(category.name),
                    );
                  },
                ).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedCategory = value;
                  });
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: emailController,
                decoration: customInput(
                  "Correo",
                  Icons.email,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: phoneController,
                decoration: customInput(
                  "Teléfono",
                  Icons.phone,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: documentController,
                decoration: customInput(
                  "Documento",
                  Icons.badge,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: addressController,
                decoration: customInput(
                  "Dirección",
                  Icons.location_on,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: experienceController,
                decoration: customInput(
                  "Experiencia",
                  Icons.work,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: companyController,
                decoration: customInput(
                  "Empresa",
                  Icons.business,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: availabilityController,
                decoration: customInput(
                  "Disponibilidad",
                  Icons.schedule,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: usernameController,
                decoration: customInput(
                  "Usuario",
                  Icons.account_circle,
                ),
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: passwordController,
                obscureText: obscurePassword,
                decoration: customInput(
                  "Contraseña",
                  Icons.lock,
                ),
              ),
              const SizedBox(height: 20),
              InkWell(
                onTap: pickBirthDate,
                child: InputDecorator(
                  decoration: customInput(
                    "Fecha de nacimiento",
                    Icons.calendar_month,
                  ),
                  child: Text(
                    selectedDate == null
                        ? "Seleccione una fecha"
                        : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                  ),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                  ),
                  onPressed: saveContractor,
                  child: Text(
                    widget.contractor == null
                        ? "Guardar Contratista"
                        : "Actualizar Contratista",
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
