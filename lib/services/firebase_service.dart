import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class FirebaseService {
  // ================= FIREBASE INSTANCES =================

  static final FirebaseAuth _auth =
      FirebaseAuth.instance;

  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static final FirebaseStorage _storage =
      FirebaseStorage.instance;

  // ================= INITIALIZE FIREBASE =================

  static Future<void> initialize() async {
    await Firebase.initializeApp();
  }

  // ================= AUTH =================

  static Future<UserCredential> login(
    String email,
    String password,
  ) async {
    return await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );
  }

  static Future<UserCredential> register(
    String email,
    String password,
    String name,
  ) async {
    final userCredential =
        await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password.trim(),
    );

    await _firestore
        .collection("users")
        .doc(userCredential.user!.uid)
        .set({
      "uid": userCredential.user!.uid,
      "name": name.trim(),
      "email": email.trim(),
      "createdAt": FieldValue.serverTimestamp(),
    });

    return userCredential;
  }

  static Future<void> logout() async {
    await _auth.signOut();
  }

  static User? get currentUser =>
      _auth.currentUser;

  // ================= PRODUCTS =================

  static Stream<QuerySnapshot<Map<String, dynamic>>>
      getProducts() {
    return _firestore
        .collection("products")
        .snapshots();
  }

  static Future<DocumentSnapshot<Map<String, dynamic>>>
      getProduct(String productId) async {
    return await _firestore
        .collection("products")
        .doc(productId)
        .get();
  }

  static Stream<QuerySnapshot<Map<String, dynamic>>>
      getProductsByCategory(String category) {
    return _firestore
        .collection("products")
        .where("category", isEqualTo: category)
        .snapshots();
  }

  // ================= ORDERS =================

  static Future<void> placeOrder(
    Map<String, dynamic> orderData,
  ) async {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception("User not logged in");
    }

    await _firestore.collection("orders").add({
      ...orderData,
      "userId": user.uid,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }
}