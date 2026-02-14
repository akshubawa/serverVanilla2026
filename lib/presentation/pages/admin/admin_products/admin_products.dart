import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/admin/master_list/firebase_master_products.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_products/widgets/add_collection_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_products/widgets/edit_category_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_products/widgets/product_dialog.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/delete_dialog.dart';

class AdminMasterProducts extends ConsumerStatefulWidget {
  const AdminMasterProducts({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AdminMasterProductsState();
}

class _AdminMasterProductsState extends ConsumerState<AdminMasterProducts> {
  bool isAdmin = false;
  List<String> masterProductsCollections = [];
  String selectedMasterProductCollection = "Not Selected";

  List<Map<String, dynamic>> masterProductsCategories = [];
  List<Map<String, dynamic>> products = [];

  String selectedMasterProductCategoryName = "Not Selected";
  String selectedMasterProductCategoryID = "";

  @override
  void initState() {
    checkAdmin();

    super.initState();
  }

  void getMasterProducts() async {
    masterProductsCollections = await FirebaseSettings.getMasterProducts();
    masterProductsCollections.removeWhere(
      (element) => element == "Not Selected",
    );
    setState(() {});
  }

  Future<void> checkAdmin() async {
    bool isAdminNew = await ref.read(
      checkAdminUserProvider(
        userId: FirebaseAuth.instance.currentUser!.uid,
      ).future,
    );

    await ref.read(setIsAdminProvider(isAdmin: isAdminNew).future);
    isAdmin = await ref.read(getIsAdminProvider);

    if (isAdmin) {
      getMasterProducts();
    }

    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    if (!isAdmin) {
      return const Scaffold(
        body: Center(child: Text("You don't have access to this page")),
      );
    } else {
      return Scaffold(
        appBar: AppBar(
          title: const Text(
            "Admin Master Products",
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: ColorManager.primaryColor,
        ),
        body: SafeArea(
          child: SizedBox(
            height: screenHeight,
            width: screenWidth,
            child: SingleChildScrollView(
              primary: true,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 20),
                  SizedBox(
                    width: 400,
                    child: DropdownSearch<String>(
                      popupProps: const PopupProps.menu(
                        showSearchBox: true,
                        searchFieldProps: TextFieldProps(),
                        showSelectedItems: true,
                      ),
                      items: masterProductsCollections,
                      dropdownDecoratorProps: const DropDownDecoratorProps(
                        baseStyle: TextStyle(color: Colors.black),
                        dropdownSearchDecoration: InputDecoration(
                          labelText: "Select Master Products",
                          labelStyle: TextStyle(color: Colors.black),
                          hintText: "Search Master Products",
                          hintStyle: TextStyle(color: Colors.black),
                          floatingLabelStyle: TextStyle(color: Colors.black),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: ColorManager.primaryColor,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: ColorManager.primaryColor,
                            ),
                          ),
                        ),
                      ),
                      onChanged: (String? newValue) async {
                        masterProductsCategories =
                            await FirebaseAdminMasterProducts.getMasterProductsCategories(
                              newValue!,
                            );

                        setState(() {
                          selectedMasterProductCollection = newValue;
                        });
                      },
                      selectedItem: selectedMasterProductCollection,
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: 400,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        CustomButton(
                          text: "Add Master Product",
                          height: 40,
                          width: 100,
                          bgColor: ColorManager.primaryColor,
                          borderRadius: 20,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AddCategoryDialog(
                                isMasterProduct: true,
                                onCategoryAdded:
                                    (
                                      String collectionName,
                                      String categoryName,
                                    ) async {
                                      await FirebaseAdminMasterProducts.createMasterCollection(
                                        collectionName: collectionName,
                                        categoryName: categoryName,
                                      );
                                      await FirebaseSettings.addMasterProduct(
                                        collectionName,
                                      );
                                      getMasterProducts();
                                      setState(() {});
                                    },
                              ),
                            );
                          },
                          textColor: Colors.white,
                        ),
                        CustomButton(
                          text: "Delete Master Product",
                          height: 40,
                          width: 100,
                          bgColor: ColorManager.alertColor,
                          borderRadius: 20,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => DeleteDialog(
                                onPressDelete: () async {
                                  await FirebaseAdminMasterProducts.deleteMasterCollectionAndFromSettings(
                                    masterCollection:
                                        selectedMasterProductCollection,
                                  );
                                  masterProductsCollections.removeWhere(
                                    (element) =>
                                        element ==
                                        selectedMasterProductCollection,
                                  );
                                  masterProductsCategories.clear();
                                  products.clear();
                                  selectedMasterProductCollection =
                                      "Not Selected";
                                  selectedMasterProductCategoryName =
                                      "Not Selected";
                                  selectedMasterProductCategoryID = "";

                                  CustomToast.successToast(
                                    context,
                                    "Deleted the Master Product",
                                    "",
                                  );

                                  Navigator.of(context).pop();

                                  setState(() {});
                                },
                              ),
                            );
                          },
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40),
                  SizedBox(
                    width: 400,
                    child: DropdownSearch<String>(
                      popupProps: const PopupProps.menu(
                        showSearchBox: true,
                        searchFieldProps: TextFieldProps(),
                        showSelectedItems: true,
                      ),
                      items: masterProductsCategories
                          .map(
                            (category) => category['category_name'] as String,
                          )
                          .toList(),
                      dropdownDecoratorProps: const DropDownDecoratorProps(
                        baseStyle: TextStyle(color: Colors.black),
                        dropdownSearchDecoration: InputDecoration(
                          labelText: "Select Category",
                          labelStyle: TextStyle(color: Colors.black),
                          hintText: "Search Category",
                          hintStyle: TextStyle(color: Colors.black),
                          floatingLabelStyle: TextStyle(color: Colors.black),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: ColorManager.primaryColor,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              color: ColorManager.primaryColor,
                            ),
                          ),
                        ),
                      ),
                      onChanged: (String? selectedCategoryName) async {
                        final selectedCategory = masterProductsCategories
                            .firstWhere(
                              (category) =>
                                  category['category_name'] ==
                                  selectedCategoryName,
                            );

                        products =
                            await FirebaseAdminMasterProducts.getProductsByCategory(
                              masterCollection: selectedMasterProductCollection,
                              categoryId: selectedCategory['category_id'],
                            );

                        setState(() {
                          selectedMasterProductCategoryName =
                              selectedCategoryName!;
                          selectedMasterProductCategoryID =
                              selectedCategory['category_id'];
                        });

                        print(
                          "Selected Category ID: $selectedMasterProductCategoryID",
                        );
                      },
                      selectedItem: selectedMasterProductCategoryName,
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: 500,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        CustomButton(
                          text: "Add Category",
                          height: 40,
                          width: 60,
                          bgColor: ColorManager.primaryColor,
                          borderRadius: 20,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AddCategoryDialog(
                                isMasterProduct: false,
                                onCategoryAdded:
                                    (
                                      String collectionName,
                                      String categoryName,
                                    ) async {
                                      await FirebaseAdminMasterProducts.createMasterCollection(
                                        collectionName:
                                            selectedMasterProductCollection,
                                        categoryName: categoryName,
                                      );

                                      masterProductsCategories =
                                          await FirebaseAdminMasterProducts.getMasterProductsCategories(
                                            selectedMasterProductCollection,
                                          );

                                      setState(() {});
                                    },
                              ),
                            );
                          },
                          textColor: Colors.white,
                        ),
                        CustomButton(
                          text: "Edit Category",
                          height: 40,
                          width: 60,
                          bgColor: ColorManager.primaryColor,
                          borderRadius: 20,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => EditCategoryDialog(
                                masterCollection:
                                    selectedMasterProductCollection,
                                categoryId: selectedMasterProductCategoryID,
                                currentCategoryName:
                                    selectedMasterProductCategoryName,
                                onCategoryUpdated: (newCategoryName) {
                                  masterProductsCategories.firstWhere(
                                    (category) =>
                                        category['category_id'] ==
                                        selectedMasterProductCategoryID,
                                  )['category_name'] = newCategoryName;
                                  selectedMasterProductCategoryName =
                                      newCategoryName;
                                  setState(() {});
                                },
                              ),
                            );
                          },
                          textColor: Colors.white,
                        ),
                        CustomButton(
                          text: "Delete Category",
                          height: 40,
                          width: 60,
                          bgColor: ColorManager.alertColor,
                          borderRadius: 20,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => DeleteDialog(
                                onPressDelete: () async {
                                  await FirebaseAdminMasterProducts.deleteCategory(
                                    masterCollection:
                                        selectedMasterProductCollection,
                                    categoryId: selectedMasterProductCategoryID,
                                  );

                                  masterProductsCategories.removeWhere(
                                    (category) =>
                                        category['category_id'] ==
                                        selectedMasterProductCategoryID,
                                  );
                                  products.clear();
                                  selectedMasterProductCategoryName =
                                      "Not Selected";
                                  selectedMasterProductCategoryID = "";

                                  CustomToast.successToast(
                                    context,
                                    "Deleted the Category",
                                    "",
                                  );

                                  Navigator.of(context).pop();

                                  setState(() {});
                                },
                              ),
                            );
                          },
                          textColor: Colors.white,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 40),
                  if (products.isNotEmpty)
                    SizedBox(
                      // height: 400,
                      width: 500,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: products.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: EdgeInsets.symmetric(
                              vertical: 5,
                              horizontal: 10,
                            ),
                            child: ListTile(
                              leading:
                                  products[index]["product_image"].isNotEmpty
                                  ? Image.network(
                                      products[index]["product_image"],
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    )
                                  : Icon(Icons.image, size: 50),
                              title: Text(products[index]["product_name"]),
                              subtitle: Text(
                                "Product ID: ${products[index]["product_id"]}",
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: Icon(Icons.edit),
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) {
                                          return ProductDialog(
                                            collectionName:
                                                selectedMasterProductCollection,
                                            initialProductImage:
                                                products[index]["product_image"],
                                            initialProductName:
                                                products[index]["product_name"],
                                            isEditing: true,
                                            categoryName:
                                                selectedMasterProductCategoryName,
                                            onSave: (productName, productImage) async {
                                              bool
                                              productAdded = await FirebaseAdminMasterProducts.addOrEditProduct(
                                                masterCollection:
                                                    selectedMasterProductCollection,
                                                productId:
                                                    products[index]["product_id"],
                                                categoryId:
                                                    selectedMasterProductCategoryID,
                                                productName: productName,
                                                productImage: productImage,
                                              );
                                              if (productAdded) {
                                                CustomToast.successToast(
                                                  context,
                                                  "Product added",
                                                  "",
                                                );
                                              } else {
                                                CustomToast.failureToast(
                                                  context,
                                                  "Failed to add the product",
                                                  "",
                                                );
                                              }

                                              products.clear();

                                              products = await FirebaseAdminMasterProducts.getProductsByCategory(
                                                masterCollection:
                                                    selectedMasterProductCollection,
                                                categoryId:
                                                    selectedMasterProductCategoryID,
                                              );
                                              setState(() {});
                                            },
                                          );
                                        },
                                      );
                                    },
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete),
                                    onPressed: () {
                                      showDialog(
                                        context: context,
                                        builder: (context) => DeleteDialog(
                                          onPressDelete: () async {
                                            await FirebaseAdminMasterProducts.deleteProduct(
                                              masterCollection:
                                                  selectedMasterProductCollection,
                                              categoryId:
                                                  selectedMasterProductCategoryID,
                                              productId:
                                                  products[index]["product_id"],
                                            );
                                            products.removeWhere(
                                              (product) =>
                                                  product["product_id"] ==
                                                  products[index]["product_id"],
                                            );

                                            CustomToast.successToast(
                                              context,
                                              "Deleted the Product",
                                              "",
                                            );

                                            Navigator.of(context).pop();

                                            setState(() {});
                                          },
                                        ),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  if (products.isEmpty &&
                      selectedMasterProductCategoryID.isNotEmpty)
                    SizedBox(
                      width: 400,
                      child: Center(child: Text("No Products Found")),
                    ),
                  SizedBox(height: 20),
                  if (selectedMasterProductCategoryID.isNotEmpty)
                    CustomButton(
                      text: "Add Products",
                      height: 40,
                      width: 100,
                      bgColor: ColorManager.primaryColor,
                      borderRadius: 20,
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return ProductDialog(
                              collectionName: selectedMasterProductCollection,
                              categoryName: selectedMasterProductCategoryName,
                              onSave: (productName, productImage) async {
                                bool productAdded =
                                    await FirebaseAdminMasterProducts.addOrEditProduct(
                                      masterCollection:
                                          selectedMasterProductCollection,
                                      categoryId:
                                          selectedMasterProductCategoryID,
                                      productName: productName,
                                      productImage: productImage,
                                    );
                                if (productAdded) {
                                  CustomToast.successToast(
                                    context,
                                    "Product added",
                                    "",
                                  );
                                } else {
                                  CustomToast.failureToast(
                                    context,
                                    "Failed to add the product",
                                    "",
                                  );
                                }

                                products.clear();

                                products =
                                    await FirebaseAdminMasterProducts.getProductsByCategory(
                                      masterCollection:
                                          selectedMasterProductCollection,
                                      categoryId:
                                          selectedMasterProductCategoryID,
                                    );
                                setState(() {});
                              },
                            );
                          },
                        );
                      },
                      textColor: Colors.white,
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    }
  }
}
