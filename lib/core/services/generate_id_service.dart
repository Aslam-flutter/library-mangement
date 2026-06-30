import 'package:cloud_firestore/cloud_firestore.dart';

class GenerateIdService {
  Future<String> generateLibraryId() async {
    final ref = FirebaseFirestore.instance
        .collection('metadata')
        .doc('counters');

    final snapshot = await ref.get();

    int count = snapshot['userCount'];

    count++;

    await ref.update({'userCount': count});

    return 'LB${count.toString().padLeft(4, '0')}';
  }
}
