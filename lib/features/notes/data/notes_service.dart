import 'dart:io';

import 'package:course_php/core/constants/app_links.dart';
import 'package:course_php/core/network/api_client.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Handles all notes-related API calls.
class NotesService {
  final ApiClient _api = ApiClient();

  // ─── Fetch Notes ─────────────────────────────────────────
  Future<Map<String, dynamic>> fetchNotes({required String userId}) async {
    final response = await _api.postRequest(kLinkViewNotes, {'id': userId});
    return response ?? {'status': 'fail'};
  }

  // ─── Add Note ────────────────────────────────────────────
  Future<Map<String, dynamic>> addNote({
    required String title,
    required String content,
    required String userId,
    File? image,
  }) async {
    final response = await _api.postRequestWithFile(
      kLinkAddNotes,
      {'title': title, 'content': content, 'id': userId},
      image,
    );
    return response ?? {'status': 'fail'};
  }

  // ─── Edit Note ───────────────────────────────────────────
  Future<Map<String, dynamic>> editNote({
    required String noteId,
    required String title,
    required String content,
    File? image,
  }) async {
    if (image != null) {
      final response = await _api.postRequestWithFile(
        kLinkEditNotes,
        {'title': title, 'content': content, 'id': noteId},
        image,
      );
      return response ?? {'status': 'fail'};
    } else {
      final response = await _api.postRequest(kLinkEditNotes, {
        'title': title,
        'content': content,
        'id': noteId,
      });
      return response ?? {'status': 'fail'};
    }
  }

  // ─── Delete Note ─────────────────────────────────────────
  Future<Map<String, dynamic>> deleteNote({required String noteId}) async {
    final response = await _api.postRequest(kLinkDeleteNotes, {'id': noteId});
    return response ?? {'status': 'fail'};
  }

  // ─── Get User ID from session ────────────────────────────
  Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('id');
  }
}
