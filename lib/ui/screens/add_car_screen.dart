// AddCarScreen - cleaned & fixed (no nested rebuilds, safe snackbars, proper cubit usage)
import 'dart:io';

import 'package:car_zone/helpers/brands_cubit.dart';
import 'package:car_zone/helpers/brands_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';

import '../../helpers/data.dart';
import '../../helpers/product_cubit.dart';
import '../../helpers/validators/add_car_validators.dart';
import '../../models/product.dart';
import '../components/custom_dropdown.dart';
import '../components/custom_text_field.dart';
import '../components/custom_title_text.dart';

class AddCarScreen extends StatefulWidget {
  List<DropdownMenuEntry<String>> dropdownMenuEntriesforYemeniProvinces;
  String? value;
  int? update;
  Product? product;
  AddCarScreen({
    super.key,
    this.product,
    this.update,
    this.value,
    required this.dropdownMenuEntriesforYemeniProvinces,
  });
  @override
  State<AddCarScreen> createState() => _AddCarScreenState();
}

class _AddCarScreenState extends State<AddCarScreen> {
  late int user_id = 0;
  XFile? main_image;
  List<XFile?>? image = [];
  String resultMessage = "";

  late TextEditingController titleController;
  late TextEditingController engineController;
  late TextEditingController descriptionController;
  late TextEditingController carStatusController;
  late TextEditingController fuelTypeController;
  late TextEditingController modelController;
  late TextEditingController latitudeController;
  late TextEditingController longitudeController;
  late TextEditingController priceController;
  late TextEditingController brandIdController;
  late TextEditingController provinceIdController;

  String selectedGov = "Sana'a";

  @override
  void initState() {
    super.initState();

    // Initialize controllers
    titleController = TextEditingController();
    descriptionController = TextEditingController();
    carStatusController = TextEditingController();
    fuelTypeController = TextEditingController();
    modelController = TextEditingController();
    engineController = TextEditingController();
    latitudeController = TextEditingController();
    longitudeController = TextEditingController();
    priceController = TextEditingController();
    brandIdController = TextEditingController();
    provinceIdController = TextEditingController();

    // Prepare dropdown entries for provinces (unchanged logic)
    widget.value == null
        ? widget.dropdownMenuEntriesforYemeniProvinces =
              yemeniProvinces["Sana'a"]!.map((prov) {
                return DropdownMenuEntry(
                  value: yemeniProvinces["Sana'a"]!.indexOf(prov).toString(),
                  label: prov,
                );
              }).toList()
        : widget.dropdownMenuEntriesforYemeniProvinces =
              yemeniProvinces[widget.value]!.map((prov) {
                return DropdownMenuEntry(
                  value: yemeniProvinces[widget.value]!
                      .indexOf(prov)
                      .toString(),
                  label: prov,
                );
              }).toList();

    // If updating and a product was already provided synchronously, fill controllers.
    if (widget.update == 1 && widget.product != null) {
      final p = widget.product!;
      titleController.text = p.title ?? '';
      descriptionController.text = p.description ?? '';
      carStatusController.text = p.car_status ?? '';
      fuelTypeController.text = p.fuel_type ?? '';
      modelController.text = p.model_car.toString() ?? '';
      engineController.text = p.engine_number.toString() ?? '';
      latitudeController.text = p.latitude?.toString() ?? '';
      longitudeController.text = p.longitude?.toString() ?? '';
      priceController.text = p.price.toString() ?? '';
      brandIdController.text = p.brand_id?.toString() ?? '';
      provinceIdController.text = p.province_id?.toString() ?? '';
    }

    // Move cubit invocations out of build() — safe to call after first frame
    WidgetsBinding.instance.addPostFrameCallback((_) {
      BrandsCubit brandsCubit = context.read<BrandsCubit>();
      ProductCubit productCubit = context.read<ProductCubit>();

      // keep your original behaviour: get all products & brands; idempotent calls expected
      // cubit.getAllProducts();
      brandsCubit.getBrands();

      if (widget.product != null) {
        // get brand name for this product (keeps your original logic)
        brandsCubit.getBrandNameFromID(
          brand_id: widget.product!.brand_id,
          update: widget.update ?? 0,
        );

        // If you need to fetch full product details from server, call it here:
        final pid = int.tryParse(widget.product!.id.toString());
        if (pid != null) {
          productCubit.getSpecificProduct(productID: pid);
        }
      }
    });
  }

  @override
  void dispose() {
    // dispose controllers
    titleController.dispose();
    descriptionController.dispose();
    carStatusController.dispose();
    fuelTypeController.dispose();
    modelController.dispose();
    engineController.dispose();
    latitudeController.dispose();
    longitudeController.dispose();
    priceController.dispose();
    brandIdController.dispose();
    provinceIdController.dispose();
    super.dispose();
  }

  String selectedDate = "Select your date";

  @override
  Widget build(BuildContext context) {
    final brandsCubit = context.read<BrandsCubit>();
    ProductCubit productCubit = context.watch<ProductCubit>();
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    final _formKey = GlobalKey<FormState>();

    // Determine item count (same logic as original)
    int? itemCount =
        (productCubit.update == 1 &&
            (productCubit.product?.subImages?.length ?? 0) != 0)
        ? productCubit.product!.subImages!.length
        : image?.length;

    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: (widget.update ?? 0) == 1
              ? Text("تحديث المنتج")
              : Text("اضافة منتج"),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocConsumer<BrandsCubit, BrandsStates>(
            listener: (context, state) {
              if (!(state is InitializeState)) {
                try {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    final message = productCubit.resultMessage;
                    if (message != null && message.isNotEmpty) {
                      if (message
                              .substring(
                                productCubit.resultMessage.length - 4,
                                productCubit.resultMessage.length,
                              )
                              .toString() ==
                          "true") {
                        Navigator.pushNamed(context, "main");
                        return;
                      }
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Center(child: Text(message))),
                      );
                      return;
                    }
                  });
                } catch (_) {}
              }
              // handle side-effects safely here (outside build)
              // Show messages if cubit has a resultMessage or if state indicates success.
              // We don't assume specific state subclasses; show snack if cubit.resultMessage non-empty.
              // Note: if you want navigation after success, handle it here based on specific state types.

              return;
            },
            builder: (context, state) {
              // Render the form. Keep UI pure; no side-effects here.
              // If you want to show a loading spinner for some states, check specific states here.

              return SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Title
                      CustomTextField(
                        label: "Title",
                        controller: titleController,
                        hintText: "Enter title...",
                        icon: Icons.add_card_rounded,
                        validator: (v) =>
                            AddCarValidators.requiredText(v, min: 3),

                        onChanged:
                            (
                              value,
                            ) {}, // don't setState here (prevents keyboard closing)
                      ),
                      SizedBox(height: 16),

                      // Description
                      CustomTextField(
                        label: "Description",
                        controller: descriptionController,
                        hintText: "Write car description...",
                        icon: Icons.description,
                        onChanged: (value) {},
                      ),
                      SizedBox(height: 16),

                      // Car Status
                      CustomDropdown(
                        hintText: "Car Condition",
                        label: widget.update == 1 && widget.product != null
                            ? (productCubit.product?.car_status ??
                                  "Choose car condition")
                            : "Choose car condition",
                        dropdownMenuEntries: carTypes,
                        onSelected: (value) {
                          // small UI change, safe to rebuild
                          setState(() {
                            carStatusController.text = value;
                          });
                        },
                        controller: carStatusController,
                      ),
                      SizedBox(height: 16),

                      // Fuel Type
                      CustomDropdown(
                        hintText: "Fuel Type",
                        label: widget.update == 1 && widget.product != null
                            ? (productCubit.product?.fuel_type ??
                                  "Choose Fuel Type")
                            : "Choose Fuel Type",
                        dropdownMenuEntries: carFuels,
                        onSelected: (value) {
                          setState(() {
                            fuelTypeController.text = value;
                          });
                        },
                        controller: fuelTypeController,
                      ),
                      SizedBox(height: 16),
                      // Model
                      CustomDropdown(
                        hintText: "Car Model",
                        label: widget.update == 1 && widget.product != null
                            ? (productCubit.product?.model_car.toString() ??
                                  "Choose Car Model")
                            : "Choose Car Model",
                        dropdownMenuEntries: carModels,
                        onSelected: (value) {
                          modelController.text = value;
                          setState(() {});
                        },
                        controller: modelController,
                      ),
                      SizedBox(height: 16),

                      // Engine Cylinders
                      CustomTextField(
                        label:
                            widget.update == 1 &&
                                widget.product != null &&
                                productCubit.product?.engine_number != null
                            ? productCubit.product!.engine_number?.toString() ??
                                  ""
                            : "Engine Number",
                        controller: engineController,
                        hintText: "Enter engine Number...",
                        keyboardType: TextInputType.number,
                        icon: Icons.settings,
                        validator: AddCarValidators.engineNumber,
                        onChanged: (value) {
                          engineController.text = value;
                        },
                      ),
                      SizedBox(height: 16),

                      // Price
                      CustomTextField(
                        label: "Price",
                        controller: priceController,
                        hintText: widget.update == 1 && widget.product != null
                            ? productCubit.product?.price.toString() ?? ""
                            : "Enter price...",
                        icon: Icons.price_check,
                        keyboardType: TextInputType.number,
                        onChanged: (value) {},
                      ),
                      SizedBox(height: 16),

                      // Latitude
                      CustomTextField(
                        label: "Latitude",
                        controller: latitudeController,
                        hintText: "Enter latitude...",
                        icon: Icons.location_on,
                        keyboardType: TextInputType.number,
                        onChanged: (value) {},
                      ),
                      SizedBox(height: 16),
                      // Longitude
                      CustomTextField(
                        label: "Longitude",
                        controller: longitudeController,
                        hintText: "Enter longitude...",
                        icon: Icons.location_on,
                        keyboardType: TextInputType.number,
                        onChanged: (value) {},
                      ),
                      SizedBox(height: 16),

                      // Brand (Dropdown)
                      CustomDropdown(
                        hintText: "Brand",
                        label: widget.update == 1 && widget.product != null
                            ? brandsCubit.brandName.toString()
                            : "Choose Brand",
                        dropdownMenuEntries:
                            [], // keep your existing logic for population elsewhere
                        onSelected: (value) {
                          setState(() {
                            brandIdController.text = value;
                          });
                        },
                        controller: brandIdController,
                      ),
                      SizedBox(height: 16),

                      // Province (Governate)
                      CustomDropdown(
                        hintText: "Governate",

                        label: "Choose Governate",
                        validator: AddCarValidators.provinceId,
                        dropdownMenuEntries: governates ?? [],
                        onSelected: (value) {
                          setState(() {
                            selectedGov = value;
                          });
                        },
                        controller: TextEditingController(),
                      ),
                      SizedBox(height: 16),

                      CustomDropdown(
                        hintText: "Province",
                        label: widget.update == 1 && widget.product != null
                            ? (productCubit.product?.province_id.toString() ??
                                  "Choose Province")
                            : "Choose Province",
                        dropdownMenuEntries: yemeniProvinces[selectedGov] ?? [],
                        onSelected: (value) {
                          provinceIdController.text =
                              yemeniProvinces[selectedGov]!
                                  .indexOf(value)
                                  .toString();
                          setState(() {});
                        },
                        controller: provinceIdController,
                      ),
                      SizedBox(height: 16),

                      // Primary Image
                      CustomTitleText(title: "Primary Car Image"),
                      IconButton(
                        onPressed: () async {
                          final picked = await ImagePicker().pickImage(
                            source: ImageSource.gallery,
                          );
                          if (picked != null) {
                            print(picked.path);
                            setState(() {
                              main_image = XFile(picked.path);
                            });
                          }
                        },
                        icon: Container(
                          width: 100,
                          height: 100,
                          child: main_image != null
                              ? Image.file(
                                  File(main_image!.path),
                                  fit: BoxFit.cover,
                                )
                              : (widget.update == 1 &&
                                    widget.product != null &&
                                    productCubit.product?.main_image != null)
                              ? Image.file(
                                  File(productCubit.product!.main_image!.path),
                                  fit: BoxFit.cover,
                                )
                              : Image.asset("assets/icons/car.webp"),
                        ),
                      ),

                      // Sub Images
                      CustomTitleText(title: "Car Sub Images"),
                      IconButton(
                        onPressed: () async {
                          XFile? picked = await ImagePicker().pickImage(
                            source: ImageSource.gallery,
                          );
                          setState(() {
                            if (picked != null) image?.add(XFile(picked.path));
                          });
                        },
                        icon: Icon(Icons.upload),
                      ),
                      SizedBox(
                        height: 150,
                        child: GridView.builder(
                          shrinkWrap: true,
                          physics: NeverScrollableScrollPhysics(),
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 4,
                                childAspectRatio: 1,
                                crossAxisSpacing: 5,
                                mainAxisExtent: 250,
                                mainAxisSpacing: 5,
                              ),
                          itemBuilder: (ctx, index) {
                            if (image!.length > 5 || image!.length == 0)
                              return Container();
                            return Container(
                              width: 170,
                              height: 170,
                              clipBehavior: Clip.antiAlias,
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                              ),
                              child: image?.length != 0
                                  ? Image.file(
                                      File(image![index]!.path),
                                      fit: BoxFit.fill,
                                    )
                                  : (widget.update == 1 &&
                                        widget.product != null &&
                                        image?.length != 0)
                                  ? Image.file(
                                      File(image![index]!.path),
                                      fit: BoxFit.fill,
                                    )
                                  : Image.asset("assets/icons/car.webp"),
                            );
                          },
                          itemCount: image!.length,
                        ),
                      ),

                      // Inserted Bloc button (Send / Update)
                      SizedBox(height: 64),

                      // BUTTON: no nested BlocBuilder — uses cubit methods directly
                      ElevatedButton(
                        style: ButtonStyle(
                          padding: MaterialStateProperty.all(
                            EdgeInsets.symmetric(vertical: 16),
                          ),
                          backgroundColor: MaterialStateProperty.all(
                            Colors.indigo,
                          ),
                        ),
                        child: Text(
                          "Send",
                          style: TextStyle(color: Colors.white),
                        ),
                        onPressed: () async {
                          final box = GetStorage();
                          if (!_formKey.currentState!.validate()) return;

                          final subImagesError = AddCarValidators.subImages(
                            image,
                          );
                          if (subImagesError != null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(subImagesError)),
                            );
                            return;
                          }

                          if (main_image == null) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text("الصورة الرئيسية مطلوبة")),
                            );
                            return;
                          }
                          // ensure required fields exist (simple validation)
                          if (box.read("user_id") != null) {
                            final t = titleController.text;
                            final d = descriptionController.text;
                            final p = priceController.text;
                            final b = brandIdController.text;
                            final ec = engineController.text;
                            final cs = carStatusController.text;
                            final m = modelController.text;
                            final f = fuelTypeController.text;
                            final pr = provinceIdController.text;

                            if (titleController.text.isEmpty ||
                                descriptionController.text.isEmpty ||
                                brandIdController.text.isEmpty ||
                                priceController.text.isEmpty ||
                                provinceIdController.text.isEmpty ||
                                engineController.text.isEmpty ||
                                carStatusController.text.isEmpty ||
                                modelController.text.isEmpty ||
                                fuelTypeController.text.isEmpty ||
                                main_image == null) {
                              // safe to show snackbar here — we're in a button callback (not build)
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Center(
                                    child: Text(
                                      "يرجى ملء الحقول المطلوبة"
                                      """
                                      ${(t, d, p, pr, cs, ec, f, m)}
                                      """,
                                    ),
                                  ),
                                ),
                              );
                              return;
                            }
                            // ADD PRODUCT
                            if (widget.update != 1) {
                              resultMessage = await productCubit.addProduct(
                                title: titleController.text,
                                description: descriptionController.text,
                                price: double.parse(priceController.text),
                                brand_id: int.parse(brandIdController.text),
                                car_status: carStatusController.text,
                                engine_number: int.parse(
                                  engineController.text.toString(),
                                ),
                                fuel_type: fuelTypeController.text,
                                model_car: int.parse(
                                  modelController.text.toString(),
                                ),
                                province_id: int.parse(
                                  provinceIdController.text.toString(),
                                ),
                                main_image: main_image!,
                                user_id: box.read("user_id"),
                                subImages: image,
                              );
                              print(productCubit.resultMessage);
                              // show snackbar after add
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Center(
                                    child: Text(
                                      productCubit.resultMessage,
                                      style: TextStyle(
                                        color: isDark
                                            ? Colors.black
                                            : Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              );
                              Navigator.pop(context);
                            } else {
                              // UPDATE PRODUCT
                              resultMessage = await productCubit.updateProduct(
                                product_id: int.parse(
                                  widget.product!.id.toString(),
                                ),
                                title: titleController.text,
                                description: descriptionController.text,
                                price: double.parse(priceController.text),
                                brand_id: int.parse(brandIdController.text),
                                car_status: carStatusController.text,
                                engine_number: int.parse(engineController.text),
                                fuel_type: fuelTypeController.text,
                                model_car: int.parse(modelController.text),
                                province_id: int.parse(
                                  provinceIdController.text,
                                ),
                                main_image: main_image!,
                                user_id: box.read('user_id')!,
                                subImages: image,
                              );

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Center(
                                    child: Text(productCubit.resultMessage),
                                  ),
                                ),
                              );
                            }
                          }
                        },
                      ),

                      SizedBox(height: 20),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
