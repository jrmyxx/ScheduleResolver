import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import '../models/task_model.dart';
import '../models/schedule_analysis.dart';

class AiScheduleService extends ChangeNotifier{

  ScheduleAnalysis? _currentAnalysis;
  bool _isLoading = false;
  String? _errorMessage;

  final String _apiKey = '';


  Future<void> analyzeSchedule(List<TaskModel> task) async{

    if(_apiKey.isEmpty || task.isEmpty) return;
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {

      final model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: _apiKey);
      final taskJson = jsonEncode(task.map((t) => t.toJson()).toList());
      try {

        final prompt = '''
      
          YOU ARE AN EXPERT STUDENT SCHEDULING ASSISTANT. THE USER HAS PROVIDED THE FOLLOWING TASK FOR THEIR DAY IN JSON FORMAT: $taskJson
          
          YOUR JOB IS TO ANALYZE THESE TASK, IDENTIFY ANY OVERLAPS OR CONFLICTS IN THEIR START AND END TIME AND SUGGEST A BETTER BALANCED SCHEDULE
          CONSIDER THEIR URGENCY , IMPORTANCE , AND REQUIRED ENERGY LEVEL.
          
          PLEASE PROVIDE EXACTLY 4 SECTIONS OF MARKDOWN TEXT:
          
          1. ### DETECTED CONFLICTS
          LIST ANY SCHEDULING CONFLICTS
          2. RANKED TASK
          RANK WHICH TASK NEED ATTENTION FIRST BASED ON THE URGENCY, IMPORTANCE AND ENERGY. PROVIDE A BRIEF REASON ON EACH.
      
      
      ''';




      }  catch  (e) {
        finally {

      }
      }


    }


  }






}