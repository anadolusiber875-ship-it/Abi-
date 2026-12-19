import 'package:flutter/material.dart';

enum AgentStatus { running, idle, error }

class AgentModel {
  final String name;
  final String role;
  final String description;
  final IconData icon;
  final Color color;
  final AgentStatus status;
  final int tasks;
  final double successRate;

  const AgentModel({
    required this.name,
    required this.role,
    required this.description,
    required this.icon,
    required this.color,
    required this.status,
    required this.tasks,
    required this.successRate,
  });
}
