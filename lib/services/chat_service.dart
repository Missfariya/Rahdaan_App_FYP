import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChatService {
  final _firestore = FirebaseFirestore.instance;
  final _auth = FirebaseAuth.instance;

  // 🔥 CREATE OR GET CHAT
  Future<String> createOrGetChat(String providerId) async {
    final userId = _auth.currentUser!.uid;

    final query = await _firestore
        .collection('chats')
        .where('participants', arrayContains: userId)
        .get();

    for (var doc in query.docs) {
      List participants = doc['participants'];
      if (participants.contains(providerId)) {
        return doc.id;
      }
    }

    // CREATE NEW CHAT
    final doc = await _firestore.collection('chats').add({
      "participants": [userId, providerId],
      "createdAt": FieldValue.serverTimestamp(),
    });

    return doc.id;
  }

  // 🔥 SEND MESSAGE
  Future<void> sendMessage(String chatId, String text) async {
    final user = _auth.currentUser!;

    await _firestore
        .collection('chats')
        .doc(chatId)
        .collection('messages')
        .add({
      "senderId": user.uid,
      "text": text,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }
}