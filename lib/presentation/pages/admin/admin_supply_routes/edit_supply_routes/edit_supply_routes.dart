import 'package:dropdown_search/dropdown_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:servervanilla2026/config/assets/color_manager.dart';
import 'package:servervanilla2026/config/assets/toast.dart';
import 'package:servervanilla2026/data/firebase/admin/routes/firebase_admin_supplyroutes.dart';
import 'package:servervanilla2026/data/firebase/admin/routes/firebase_adminroutes.dart';
import 'package:servervanilla2026/presentation/globalwidgets/drawer/route_drawer.dart';

class EditSupplyRoutes extends ConsumerStatefulWidget {
  const EditSupplyRoutes({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() =>
      _EditSupplyRoutesState();
}

class _EditSupplyRoutesState extends ConsumerState<EditSupplyRoutes> {
  List<String> routes = [];

  List<String> sourceSubRoutes1 = [];
  List<String> sourceSubRoutes2 = [];
  List<String> sourceSubRoutes3 = [];

  String selectedSourceRoute = "Not Selected";
  String selectedSourceSubRoute1 = "Not Selected";
  String selectedSourceSubRoute2 = "Not Selected";
  String selectedSourceSubRoute3 = "Not Selected";

  List<String> destinationSubRoutes1 = [];
  List<String> destinationSubRoutes2 = [];
  List<String> destinationSubRoutes3 = [];

  String selectedDestinationRoute = "Not Selected";
  String selectedDestinationSubRoute1 = "Not Selected";
  String selectedDestinationSubRoute2 = "Not Selected";
  String selectedDestinationSubRoute3 = "Not Selected";

  bool isTranfering = false;

  void getAllRoutesInstances() async {
    routes = await FirebaseAdminSupplyRoutes.getOnlyRouteIds();
    setState(() {});
  }

  @override
  void initState() {
    getAllRoutesInstances();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Move Supply Routes Management"),
        backgroundColor: ColorManager.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    children: [
                      Text(
                        "Source Location",
                        style: GoogleFonts.raleway(
                          textStyle: TextStyle(fontSize: 20),
                        ),
                      ),
                      _buildDropdown(
                        label: "Select Route",
                        items: routes,
                        selectedItem: selectedSourceRoute,
                        onChanged: (String? newValue) async {
                          selectedSourceSubRoute1 = "Not Selected";
                          selectedSourceSubRoute2 = "Not Selected";
                          selectedSourceSubRoute3 = "Not Selected";
                          sourceSubRoutes1.clear();
                          sourceSubRoutes2.clear();
                          sourceSubRoutes3.clear();

                          if (newValue != null) {
                            sourceSubRoutes1 =
                                await FirebaseAdminSupplyRoutes.getRouteSubRoutes(
                                  selectedRoute: newValue,
                                );
                            setState(() {
                              selectedSourceRoute = newValue;
                            });
                          }
                        },
                      ),
                      if (sourceSubRoutes1.isNotEmpty)
                        _buildDropdown(
                          label: "Select SubRoute 1",
                          items: sourceSubRoutes1,
                          selectedItem: selectedSourceSubRoute1,
                          onChanged: (String? newValue) async {
                            selectedSourceSubRoute2 = "Not Selected";
                            if (newValue != null) {
                              sourceSubRoutes2 =
                                  await FirebaseAdminSupplyRoutes.getSubSubRouteDocumentIds(
                                    routeName: selectedSourceRoute,
                                    subRouteName: newValue,
                                  );

                              setState(() {
                                selectedSourceSubRoute1 = newValue;
                              });
                            }
                          },
                        ),
                      if (sourceSubRoutes2.isNotEmpty)
                        _buildDropdown(
                          label: "Select SubRoute 2",
                          items: sourceSubRoutes2,
                          selectedItem: selectedSourceSubRoute2,
                          onChanged: (String? newValue) async {
                            if (newValue != null) {
                              setState(() {
                                selectedSourceSubRoute2 = newValue;
                              });
                            }
                          },
                        ),
                      if (sourceSubRoutes3.isNotEmpty)
                        _buildDropdown(
                          label: "Select SubRoute 3",
                          items: sourceSubRoutes3,
                          selectedItem: selectedSourceSubRoute3,
                          onChanged: (String? newValue) async {},
                        ),
                    ],
                  ),
                  Column(
                    children: [
                      Text(
                        "Destination Location",
                        style: GoogleFonts.raleway(
                          textStyle: TextStyle(fontSize: 20),
                        ),
                      ),
                      _buildDropdown(
                        label: "Select Route",
                        items: routes,
                        selectedItem: selectedDestinationRoute,
                        onChanged: (String? newValue) async {
                          selectedDestinationSubRoute1 = "Not Selected";
                          selectedDestinationSubRoute2 = "Not Selected";
                          selectedDestinationSubRoute3 = "Not Selected";
                          destinationSubRoutes1.clear();
                          destinationSubRoutes2.clear();
                          destinationSubRoutes3.clear();

                          if (newValue != null) {
                            destinationSubRoutes1 =
                                await FirebaseAdminSupplyRoutes.getRouteSubRoutes(
                                  selectedRoute: newValue,
                                );
                            setState(() {
                              selectedDestinationRoute = newValue;
                            });
                          }
                        },
                      ),
                      if (destinationSubRoutes1.isNotEmpty)
                        _buildDropdown(
                          label: "Select SubRoute 1",
                          items: destinationSubRoutes1,
                          selectedItem: selectedDestinationSubRoute1,
                          onChanged: (String? newValue) async {
                            selectedDestinationSubRoute2 = "Not Selected";
                            if (newValue != null) {
                              destinationSubRoutes2 =
                                  await FirebaseAdminSupplyRoutes.getSubSubRouteDocumentIds(
                                    routeName: selectedDestinationRoute,
                                    subRouteName: newValue,
                                  );

                              setState(() {
                                selectedDestinationSubRoute1 = newValue;
                              });
                            }
                          },
                        ),
                      if (destinationSubRoutes2.isNotEmpty)
                        _buildDropdown(
                          label: "Select SubRoute 2",
                          items: destinationSubRoutes2,
                          selectedItem: selectedDestinationSubRoute2,
                          onChanged: (String? newValue) async {
                            if (newValue != null) {
                              setState(() {
                                selectedDestinationSubRoute2 = newValue;
                              });
                            }
                          },
                        ),
                      if (destinationSubRoutes3.isNotEmpty)
                        _buildDropdown(
                          label: "Select SubRoute 3",
                          items: destinationSubRoutes3,
                          selectedItem: selectedDestinationSubRoute3,
                          onChanged: (String? newValue) async {},
                        ),
                    ],
                  ),
                ],
              ),
              SizedBox(height: 20),
              isTranfering
                  ? CircularProgressIndicator(
                      color: ColorManager.vanillaPrimary,
                    )
                  : CustomButton(
                      text: "Transfer",
                      height: 40,
                      width: 180,
                      bgColor: ColorManager.vanillaPrimary,
                      borderRadius: 16,
                      onPressed: () async {
                        setState(() {
                          isTranfering = true;
                        });
                        try {
                          if (selectedSourceRoute != "Not Selected" &&
                              selectedSourceSubRoute1 != "Not Selected" &&
                              selectedDestinationRoute == "Not Selected") {
                            await FirebaseAdminSupplyRoutes.copySubRouteToTopLevel(
                              sourceRouteName: selectedSourceRoute,
                              sourceSubRouteName: selectedSourceSubRoute1,
                            );
                          } else if (selectedSourceRoute != "Not Selected" &&
                              selectedSourceSubRoute1 == "Not Selected") {
                            print("Inside 0 if case");
                            await FirebaseAdminSupplyRoutes.copyRouteIntoAnotherRouteSubRoutes(
                              sourceRouteName: selectedSourceRoute,
                              destinationRouteName: selectedDestinationRoute,
                            );
                            CustomToast.successToast(
                              context,
                              "Successfully Copied top route",
                              "",
                            );
                          } else {
                            if (selectedSourceRoute != "Not Selected" &&
                                selectedSourceSubRoute1 != "Not Selected") {
                              if (selectedSourceSubRoute2 != "Not Selected") {
                                print("Inside first if case");
                                await FirebaseAdminSupplyRoutes.copySubRouteOrSubSubRoute(
                                  sourceRouteName: selectedSourceRoute,
                                  sourceSubRouteName: selectedSourceSubRoute1,
                                  sourceSubSubRouteName:
                                      selectedSourceSubRoute2, // Passing SubSubRoute
                                  destinationRouteName:
                                      selectedDestinationRoute,
                                  destinationSubRouteName:
                                      selectedDestinationSubRoute1,
                                );
                              } else {
                                print("Inside 2nd case");
                                await FirebaseAdminSupplyRoutes.copySubRouteOrSubSubRoute(
                                  sourceRouteName: selectedSourceRoute,
                                  sourceSubRouteName: selectedSourceSubRoute1,
                                  destinationRouteName:
                                      selectedDestinationRoute,
                                  destinationSubRouteName:
                                      selectedDestinationSubRoute1,
                                );
                              }
                              CustomToast.successToast(
                                context,
                                "Successfully Copied",
                                "",
                              );
                            } else {
                              print(
                                "Please select a valid route and subRoute.",
                              );
                              CustomToast.failureToast(
                                context,
                                "Select a valid route and subRoute.",
                                "",
                              );
                            }
                          }
                        } catch (e) {
                          print("An error occurred during the transfer: $e");
                          CustomToast.failureToast(
                            context,
                            "An error occurred during the transfer",
                            e.toString(),
                          );
                        }

                        destinationSubRoutes1 =
                            await FirebaseAdminSupplyRoutes.getRouteSubRoutes(
                              selectedRoute: selectedDestinationRoute,
                            );

                        // destinationSubRoutes2 =
                        //     await FirebaseAdminSupplyRoutes.getSubSubRouteDocumentIds(
                        //         routeName: selectedDestinationRoute,
                        //         subRouteName: selectedDestinationSubRoute1);

                        setState(() {
                          isTranfering = false;
                        });
                      },
                      textColor: Colors.white,
                    ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    required List<String> items,
    required String selectedItem,
    required ValueChanged<String?> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: SizedBox(
        width: 400,
        child: DropdownSearch<String>(
          popupProps: const PopupProps.menu(
            showSearchBox: true,
            searchFieldProps: TextFieldProps(),
            showSelectedItems: true,
          ),
          items: items,
          dropdownDecoratorProps: DropDownDecoratorProps(
            baseStyle: const TextStyle(color: Colors.black),
            dropdownSearchDecoration: InputDecoration(
              labelText: label,
              labelStyle: const TextStyle(color: Colors.black, fontSize: 16),
              hintText: "Search $label",
              hintStyle: const TextStyle(color: Colors.black),
              floatingLabelStyle: const TextStyle(color: Colors.black),
              enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: ColorManager.primaryColor),
              ),
              focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: ColorManager.primaryColor),
              ),
            ),
          ),
          onChanged: onChanged,
          selectedItem: selectedItem,
        ),
      ),
    );
  }
}
