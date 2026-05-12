import 'package:flutter/material.dart';
import 'dart:convert';

class Todo {
  final int id;
  final String title;
  final String description;
  bool isDone;
  final Color color;

  Todo({
    required this.id,
    required this.title,
    required this.description,
    required this.color,
    this.isDone = false,
  });
}