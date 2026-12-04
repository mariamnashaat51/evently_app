import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:evently/model/events.dart';
import 'package:evently/model/my_user.dart';

class FirebaseUtils {
  static CollectionReference<MyUser> getUsersCollection() {
    return FirebaseFirestore.instance
        .collection(MyUser.collectionName)
        .withConverter<MyUser>(
          fromFirestore: (snapshot, options) =>
              MyUser.fromJson(snapshot.data()!),
          toFirestore: (user, options) => user.toJson(),
        );
  }

  static CollectionReference<Events> getEventsCollection() {
    return FirebaseFirestore.instance
        .collection(Events.collectionName)
        .withConverter(
          fromFirestore: (snapshot, options) =>
              Events.fromJson(snapshot.data()!),
          toFirestore: (event, options) => event.toJson(),
        );
  }

  static Future<void> addUserInFireStore(MyUser myUser) {
    // TODO: 1- collection
    CollectionReference<MyUser> collectionRef = getUsersCollection();
    // TODO: 2- Document
    DocumentReference<MyUser> docRef = collectionRef.doc(myUser.id);
    // docRef.id; // auto id
    return docRef.set(myUser);

    // getUsersCollection().doc(myUser.id).set(myUser); // TODO: summary
  }

  static Future<MyUser?> getUserFromFireStore(String uId) async {
    var doc = await getUsersCollection().doc(uId).get();
    return doc.data();
  }
}
