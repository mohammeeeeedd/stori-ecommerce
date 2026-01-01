import 'package:cloud_firestore/cloud_firestore.dart';

abstract class AgesDisplayStates {}

class LoadingState extends AgesDisplayStates {}

class LoadedState extends AgesDisplayStates {
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> ages;
  LoadedState({required this.ages});
}

class ErrorState extends AgesDisplayStates {
  final String message;
  ErrorState({required this.message});
}
