import 'package:dropdown_search/dropdown_search.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/admin/master_list/firebase_master_services.dart';
import 'package:servervanilla2026/data/firebase/admin/settings/firebase_settings.dart';
import 'package:servervanilla2026/data/sharedprefs/shared_auth.dart';
import 'package:servervanilla2026/domain/providers/admin/settings/settings_provider.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_services/widgets/add_service_collection_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_services/widgets/edit_service_category_dialog.dart';
import 'package:servervanilla2026/presentation/pages/admin/admin_services/widgets/service_dialog.dart';
import 'package:servervanilla2026/presentation/pages/user/widgets/delete_dialog.dart';

class AdminMasterServices extends ConsumerStatefulWidget {
  const AdminMasterServices({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _AdminMasterServicesState();
}

class _AdminMasterServicesState extends ConsumerState<AdminMasterServices> {
  bool isAdmin = false;
  List<String> masterServiceCollections = [];
  String selectedMasterServicesCollection = "Not Selected";

  List<Map<String, dynamic>> masterServicesCategories = [];
  List<Map<String, dynamic>> services = [];

  String selectedMasterServicesCategoryName = "Not Selected";
  String selectedMasterServicesCategoryID = "";

  @override
  void initState() {
    checkAdmin();

    super.initState();
  }

  void getMasterServices() async {
    masterServiceCollections = await FirebaseSettings.getMasterServices();
    masterServiceCollections.removeWhere(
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
      getMasterServices();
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
            "Admin Master Services",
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
                      items: masterServiceCollections,
                      dropdownDecoratorProps: const DropDownDecoratorProps(
                        baseStyle: TextStyle(color: Colors.black),
                        dropdownSearchDecoration: InputDecoration(
                          labelText: "Select Master Services",
                          labelStyle: TextStyle(color: Colors.black),
                          hintText: "Search Master Services",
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
                        masterServicesCategories =
                            await FirebaseAdminMasterServices.getMasterServicesCategories(
                              newValue!,
                            );

                        setState(() {
                          selectedMasterServicesCollection = newValue;
                        });
                      },
                      selectedItem: selectedMasterServicesCollection,
                    ),
                  ),
                  SizedBox(height: 20),
                  SizedBox(
                    width: 400,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        CustomButton(
                          text: "Add Master Service",
                          height: 40,
                          width: 100,
                          bgColor: ColorManager.primaryColor,
                          borderRadius: 20,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => AddServiceCategoryDialog(
                                isMasterService: true,
                                onCategoryAdded:
                                    (
                                      String collectionName,
                                      String categoryName,
                                    ) async {
                                      await FirebaseAdminMasterServices.createMasterCollection(
                                        collectionName: collectionName,
                                        categoryName: categoryName,
                                      );
                                      await FirebaseSettings.addMasterServices(
                                        collectionName,
                                      );
                                      getMasterServices();
                                      setState(() {});
                                    },
                              ),
                            );
                          },
                          textColor: Colors.white,
                        ),
                        CustomButton(
                          text: "Delete Master Service",
                          height: 40,
                          width: 100,
                          bgColor: ColorManager.alertColor,
                          borderRadius: 20,
                          onPressed: () {
                            showDialog(
                              context: context,
                              builder: (context) => DeleteDialog(
                                onPressDelete: () async {
                                  await FirebaseAdminMasterServices.deleteMasterCollectionAndFromSettings(
                                    masterCollection:
                                        selectedMasterServicesCollection,
                                  );
                                  masterServiceCollections.removeWhere(
                                    (element) =>
                                        element ==
                                        selectedMasterServicesCollection,
                                  );
                                  masterServicesCategories.clear();
                                  services.clear();
                                  selectedMasterServicesCollection =
                                      "Not Selected";
                                  selectedMasterServicesCategoryName =
                                      "Not Selected";
                                  selectedMasterServicesCategoryID = "";

                                  CustomToast.successToast(
                                    context,
                                    "Deleted the Master Service",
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
                      items: masterServicesCategories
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
                        final selectedCategory = masterServicesCategories
                            .firstWhere(
                              (category) =>
                                  category['category_name'] ==
                                  selectedCategoryName,
                            );

                        services =
                            await FirebaseAdminMasterServices.getServicesByCategory(
                              masterCollection:
                                  selectedMasterServicesCollection,
                              categoryId: selectedCategory['category_id'],
                            );

                        setState(() {
                          selectedMasterServicesCategoryName =
                              selectedCategoryName!;
                          selectedMasterServicesCategoryID =
                              selectedCategory['category_id'];
                        });

                        print(
                          "Selected Category ID: $selectedMasterServicesCategoryID",
                        );
                      },
                      selectedItem: selectedMasterServicesCategoryName,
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
                              builder: (context) => AddServiceCategoryDialog(
                                onCategoryAdded:
                                    (
                                      String collectionName,
                                      String categoryName,
                                    ) async {
                                      await FirebaseAdminMasterServices.createMasterCollection(
                                        collectionName:
                                            selectedMasterServicesCollection,
                                        categoryName: categoryName,
                                      );

                                      masterServicesCategories =
                                          await FirebaseAdminMasterServices.getMasterServicesCategories(
                                            selectedMasterServicesCollection,
                                          );

                                      setState(() {});
                                    },
                                isMasterService: false,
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
                              builder: (context) => EditServiceCategoryDialog(
                                masterCollection:
                                    selectedMasterServicesCollection,
                                categoryId: selectedMasterServicesCategoryID,
                                currentCategoryName:
                                    selectedMasterServicesCategoryName,
                                onCategoryUpdated: (newCategoryName) {
                                  masterServicesCategories.firstWhere(
                                    (category) =>
                                        category['category_id'] ==
                                        selectedMasterServicesCategoryID,
                                  )['category_name'] = newCategoryName;
                                  selectedMasterServicesCategoryName =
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
                                  await FirebaseAdminMasterServices.deleteCategory(
                                    masterCollection:
                                        selectedMasterServicesCollection,
                                    categoryId:
                                        selectedMasterServicesCategoryID,
                                  );

                                  masterServicesCategories.removeWhere(
                                    (category) =>
                                        category['category_id'] ==
                                        selectedMasterServicesCategoryID,
                                  );
                                  services.clear();
                                  selectedMasterServicesCategoryName =
                                      "Not Selected";
                                  selectedMasterServicesCategoryID = "";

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
                  if (services.isNotEmpty)
                    SizedBox(
                      // height: 400,
                      width: 500,
                      child: ListView.builder(
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        itemCount: services.length,
                        itemBuilder: (context, index) {
                          return Card(
                            margin: EdgeInsets.symmetric(
                              vertical: 5,
                              horizontal: 10,
                            ),
                            child: ListTile(
                              leading:
                                  services[index]["service_image"].isNotEmpty
                                  ? Image.network(
                                      services[index]["service_image"],
                                      width: 50,
                                      height: 50,
                                      fit: BoxFit.cover,
                                    )
                                  : Icon(Icons.image, size: 50),
                              title: Text(services[index]["service_name"]),
                              subtitle: Text(
                                "Service ID: ${services[index]["service_id"]}",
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
                                          return ServiceDialog(
                                            collectionName:
                                                selectedMasterServicesCollection,
                                            initialServiceImage:
                                                services[index]["service_image"],
                                            initialServiceName:
                                                services[index]["service_name"],
                                            isEditing: true,
                                            categoryName:
                                                selectedMasterServicesCategoryName,
                                            onSave: (serviceName, serviceImage) async {
                                              bool
                                              serviceAdded = await FirebaseAdminMasterServices.addOrEditService(
                                                masterCollection:
                                                    selectedMasterServicesCollection,
                                                serviceId:
                                                    services[index]["service_id"],
                                                categoryId:
                                                    selectedMasterServicesCategoryID,
                                                serviceName: serviceName,
                                                serviceImage: serviceImage,
                                              );
                                              if (serviceAdded) {
                                                CustomToast.successToast(
                                                  context,
                                                  "Service added",
                                                  "",
                                                );
                                              } else {
                                                CustomToast.failureToast(
                                                  context,
                                                  "Failed to add the Service",
                                                  "",
                                                );
                                              }

                                              services.clear();

                                              services = await FirebaseAdminMasterServices.getServicesByCategory(
                                                masterCollection:
                                                    selectedMasterServicesCollection,
                                                categoryId:
                                                    selectedMasterServicesCategoryID,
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
                                            await FirebaseAdminMasterServices.deleteService(
                                              masterCollection:
                                                  selectedMasterServicesCollection,
                                              categoryId:
                                                  selectedMasterServicesCategoryID,
                                              serviceId:
                                                  services[index]["service_id"],
                                            );
                                            services.removeWhere(
                                              (service) =>
                                                  service["service_id"] ==
                                                  services[index]["service_id"],
                                            );

                                            CustomToast.successToast(
                                              context,
                                              "Deleted the Service",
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
                  if (services.isEmpty &&
                      selectedMasterServicesCategoryID.isNotEmpty)
                    SizedBox(
                      width: 400,
                      child: Center(child: Text("No Service Found")),
                    ),
                  SizedBox(height: 20),
                  if (selectedMasterServicesCategoryID.isNotEmpty)
                    CustomButton(
                      text: "Add Service",
                      height: 40,
                      width: 100,
                      bgColor: ColorManager.primaryColor,
                      borderRadius: 20,
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) {
                            return ServiceDialog(
                              collectionName: selectedMasterServicesCollection,
                              categoryName: selectedMasterServicesCategoryName,
                              onSave: (serviceName, serviceImage) async {
                                bool serviceAdded =
                                    await FirebaseAdminMasterServices.addOrEditService(
                                      masterCollection:
                                          selectedMasterServicesCollection,
                                      categoryId:
                                          selectedMasterServicesCategoryID,
                                      serviceName: serviceName,
                                      serviceImage: serviceImage,
                                    );
                                if (serviceAdded) {
                                  CustomToast.successToast(
                                    context,
                                    "Service added",
                                    "",
                                  );
                                } else {
                                  CustomToast.failureToast(
                                    context,
                                    "Failed to add the service",
                                    "",
                                  );
                                }

                                services.clear();

                                services =
                                    await FirebaseAdminMasterServices.getServicesByCategory(
                                      masterCollection:
                                          selectedMasterServicesCollection,
                                      categoryId:
                                          selectedMasterServicesCategoryID,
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
