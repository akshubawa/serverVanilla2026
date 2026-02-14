import 'package:cloud_firestore/cloud_firestore.dart';

class FirebaseAdminMasterProducts {
  static Future<List<Map<String, dynamic>>> getMasterProductsCategories(
      String collectionName) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      CollectionReference collectionRef = firestore.collection(collectionName);

      QuerySnapshot querySnapshot = await collectionRef.get();

      List<Map<String, dynamic>> categories = querySnapshot.docs.map((doc) {
        return {
          "category_id": doc.id,
          "category_name": doc["category_name"],
        };
      }).toList();

      return categories;
    } catch (e) {
      print("Error fetching categories: $e");
      return [];
    }
  }

  static Future<List<Map<String, dynamic>>> getProductsByCategory(
      {required String masterCollection, required String categoryId}) async {
    try {
      QuerySnapshot querySnapshot = await FirebaseFirestore.instance
          .collection(masterCollection)
          .doc(categoryId)
          .collection("products")
          .get();

      List<Map<String, dynamic>> products = querySnapshot.docs.map((doc) {
        return {
          "product_id": doc.id,
          "product_name": doc["product_name"] ?? "No Name",
          "product_image": doc["product_image"] ?? "",
        };
      }).toList();

      return products;
    } catch (e) {
      print("Error fetching products: $e");
      return [];
    }
  }

  static Future<bool> addOrEditProduct({
    required String masterCollection,
    required String categoryId,
    String? productId,
    required String productName,
    required String productImage,
  }) async {
    try {
      CollectionReference productsCollection = FirebaseFirestore.instance
          .collection(masterCollection)
          .doc(categoryId)
          .collection("products");

      if (productId == null) {
        DocumentReference newProductRef = await productsCollection.add({
          "product_name": productName,
          "product_image": productImage,
        });

        await newProductRef.update({"product_id": newProductRef.id});
      } else {
        await productsCollection.doc(productId).update({
          "product_name": productName,
          "product_image": productImage,
        });
      }

      return true;
    } catch (e) {
      print("Error adding/editing product: $e");
      return false;
    }
  }

  static Future<void> createMasterCollection({
    required String collectionName,
    required String categoryName,
  }) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      DocumentReference newDocRef = firestore.collection(collectionName).doc();

      String categoryId = newDocRef.id;

      await newDocRef.set({
        "category_id": categoryId,
        "category_name": categoryName,
      }, SetOptions(merge: true));
    } catch (e) {
      print("Error creating master collection: $e");
    }
  }

  static Future<bool> updateCategory({
    required String masterCollection,
    required String categoryId,
    required String newCategoryName,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection(masterCollection)
          .doc(categoryId)
          .update({"category_name": newCategoryName});

      return true;
    } catch (e) {
      print("Error updating category: $e");
      return false;
    }
  }

  static Future<void> deleteProduct({
    required String masterCollection,
    required String categoryId,
    required String productId,
  }) async {
    try {
      await FirebaseFirestore.instance
          .collection(masterCollection)
          .doc(categoryId)
          .collection("products")
          .doc(productId)
          .delete();
    } catch (e) {
      print("Error deleting product: $e");
    }
  }

  static Future<void> deleteCategory({
    required String masterCollection,
    required String categoryId,
  }) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;
      CollectionReference categoryRef = firestore
          .collection(masterCollection)
          .doc(categoryId)
          .collection("products");

      QuerySnapshot productDocs = await categoryRef.get();

      for (QueryDocumentSnapshot doc in productDocs.docs) {
        await doc.reference.delete();
      }

      await firestore.collection(masterCollection).doc(categoryId).delete();

      print("Category deleted successfully");
    } catch (e) {
      print("Error deleting category: $e");
    }
  }

  static Future<void> deleteMasterCollectionAndFromSettings(
      {required String masterCollection}) async {
    try {
      FirebaseFirestore firestore = FirebaseFirestore.instance;

      CollectionReference masterRef = firestore.collection(masterCollection);
      QuerySnapshot categoryDocs = await masterRef.get();
      for (QueryDocumentSnapshot category in categoryDocs.docs) {
        String categoryId = category.id;

        CollectionReference productsRef =
            masterRef.doc(categoryId).collection("products");
        QuerySnapshot productDocs = await productsRef.get();
        for (QueryDocumentSnapshot product in productDocs.docs) {
          await product.reference.delete();
        }

        await category.reference.delete();
      }

      await firestore.collection(masterCollection).doc().delete();

      DocumentReference settingsRef =
          firestore.collection("settings").doc("masterSupply");
      DocumentSnapshot settingsDoc = await settingsRef.get();

      if (settingsDoc.exists) {
        List<dynamic> masterProducts =
            List.from(settingsDoc["master_products"] ?? []);
        masterProducts.remove(masterCollection);

        await settingsRef.update({"master_products": masterProducts});
      }

      print(
          "Master collection '$masterCollection' and its reference in settings deleted successfully.");
    } catch (e) {
      print(
          "Failed to delete master collection '$masterCollection' from settings: $e");
    }
  }
}
