import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../models/category_model.dart';

class ServiceCategoryService {
  final List<ServiceCategoryModel> categories = [
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Electricidad",
      description: "Instalaciones y reparaciones eléctricas",
      image: "",
      icon: Icons.electrical_services,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Plomería",
      description: "Reparación de tuberías",
      image: "",
      icon: Icons.plumbing,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Enfermería",
      description: "Cuidados médicos",
      image: "",
      icon: Icons.local_hospital,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Carpintería",
      description: "Trabajos en madera",
      image: "",
      icon: Icons.handyman,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Mecánica",
      description: "Reparación de vehículos",
      image: "",
      icon: Icons.car_repair,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Pintura",
      description: "Pintura de hogares",
      image: "",
      icon: Icons.format_paint,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Jardinería",
      description: "Mantenimiento de jardines",
      image: "",
      icon: Icons.yard,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Limpieza",
      description: "Servicios de aseo",
      image: "",
      icon: Icons.cleaning_services,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Seguridad",
      description: "Servicios de vigilancia",
      image: "",
      icon: Icons.security,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Cerrajería",
      description: "Cambio de cerraduras",
      image: "",
      icon: Icons.key,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Tecnología",
      description: "Soporte técnico",
      image: "",
      icon: Icons.computer,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Mudanzas",
      description: "Transporte y mudanzas",
      image: "",
      icon: Icons.local_shipping,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Construcción",
      description: "Obras y remodelaciones",
      image: "",
      icon: Icons.construction,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Gas",
      description: "Instalaciones de gas",
      image: "",
      icon: Icons.gas_meter,
    ),
    ServiceCategoryModel(
      id: const Uuid().v4(),
      name: "Domicilios",
      description: "Mensajería y entregas",
      image: "",
      icon: Icons.delivery_dining,
    ),
  ];

  Future<List<ServiceCategoryModel>> getCategories() async {
    await Future.delayed(
      const Duration(milliseconds: 500),
    );

    return categories;
  }
}
