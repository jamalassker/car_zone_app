import 'dart:io';

import 'package:car_zone/constants/constants.dart';
import 'package:car_zone/ui/components/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final box = GetStorage();

  // Logic for Name
  bool _isEditingName = false;
  late TextEditingController _nameController;
  String _currentName = "";

  // Logic for Email
  bool _isEditingEmail = false;
  late TextEditingController _emailController;
  String _currentEmail = "";

  @override
  void initState() {
    super.initState();
    _currentName = box.read('user_name') ?? "اسم المستخدم";
    _currentEmail = box.read('user_email') ?? "البريد الالكتروني";

    _nameController = TextEditingController(text: _currentName);
    _emailController = TextEditingController(text: _currentEmail);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  // Generic save function to keep code clean
  void _saveField(String key, String value, Function(bool) setEditingState) {
    if (value.isNotEmpty) {
      box.write(key, value);
      setState(() {
        setEditingState(false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    bool isDark = Theme.of(context).brightness == Brightness.dark;
    Color textColor = isDark ? Colors.black38 : Colors.black87;
    Color cardBg = isDark ? Colors.grey[900]! : Colors.white;

    if (box.read('user_id') != null) {
      return SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(18),
          child: Column(
            children: [
              Text(
                "معلومات الحساب",
                style: TextStyle(
                  color: textColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: cardBg,
                  border: Border.all(
                    color: isDark ? Colors.white24 : Constants.SECONDCOLOR,
                  ),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      _buildAvatarSection(box),
                      const SizedBox(height: 30),

                      // --- NAME FIELD ---
                      _buildEditableRow(
                        isEditing: _isEditingName,
                        controller: _nameController,
                        currentValue: _currentName,
                        label: "اسم المستخدم",
                        icon: Icons.person,
                        isDark: isDark,
                        onEdit: () => setState(() => _isEditingName = true),
                        onCancel: () {
                          _nameController.text = _currentName;
                          setState(() => _isEditingName = false);
                        },
                        onSave: () {
                          _currentName = _nameController.text;
                          _saveField(
                            'user_name',
                            _currentName,
                            (val) => _isEditingName = val,
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      // --- EMAIL FIELD ---
                      _buildEditableRow(
                        isEditing: _isEditingEmail,
                        controller: _emailController,
                        currentValue: _currentEmail,
                        label: "البريد الالكتروني",
                        icon: Icons.email,
                        isDark: isDark,
                        onEdit: () => setState(() => _isEditingEmail = true),
                        onCancel: () {
                          _emailController.text = _currentEmail;
                          setState(() => _isEditingEmail = false);
                        },
                        onSave: () {
                          _currentEmail = _emailController.text;
                          _saveField(
                            'user_email',
                            _currentEmail,
                            (val) => _isEditingEmail = val,
                          );
                        },
                      ),

                      const SizedBox(height: 30),

                      // Products Navigation
                      _buildProductsButton(context, isDark),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
    return _buildLoginPlaceholder(isDark);
  }

  // --- REUSABLE COMPONENTS ---

  Widget _buildEditableRow({
    required bool isEditing,
    required TextEditingController controller,
    required String currentValue,
    required String label,
    required IconData icon,
    required bool isDark,
    required VoidCallback onEdit,
    required VoidCallback onCancel,
    required VoidCallback onSave,
  }) {
    return Row(
      children: [
        Expanded(
          child: isEditing
              ? CustomTextField(
                  hintText: '',
                  controller: controller,
                  label: label,
                  icon: icon,
                )
              : Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 12,
                  ),
                  decoration: BoxDecoration(
                    color: isDark ? Colors.white10 : Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(icon, color: Constants.SECONDCOLOR, size: 20),
                      const SizedBox(width: 4),
                      Text(
                        currentValue,
                        style: TextStyle(
                          color: isDark ? Colors.white : Colors.black87,
                          fontSize: 15,
                        ),
                      ),
                    ],
                  ),
                ),
        ),
        isEditing
            ? Expanded(
                child: Row(
                  children: [
                    IconButton(
                      onPressed: onSave,
                      icon: const Icon(Icons.check_circle, color: Colors.green),
                    ),
                    IconButton(
                      onPressed: onCancel,
                      icon: const Icon(Icons.cancel, color: Colors.red),
                    ),
                  ],
                ),
              )
            : IconButton(
                onPressed: onEdit,
                icon: const FaIcon(
                  FontAwesomeIcons.penToSquare,
                  size: 18,
                  color: Constants.SECONDCOLOR,
                ),
              ),
      ],
    );
  }

  Widget _buildAvatarSection(GetStorage box) {
    return InkWell(
      onTap: () async {
        XFile? _picked = await ImagePicker().pickImage(
          source: ImageSource.gallery,
        );
        if (_picked != null)
          setState(() {
            box.write('user_image', _picked.path);
          });
      },
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            height: 85,
            width: 85,
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                width: 2,
                color: Constants.SECONDCOLOR.withOpacity(0.5),
              ),
            ),
            child: box.read('user_image') == null
                ? Image.asset("assets/icons/avatar.webp", fit: BoxFit.cover)
                : Image.file(File(box.read('user_image')), fit: BoxFit.cover),
          ),
          Positioned(
            top: 30,
            right: 25,
            child: Container(
              width: 30,
              height: 30,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black45,
              ),
              child: Center(child: Icon(Icons.edit)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductsButton(BuildContext context, bool isDark) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, 'client'),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: Constants.SECONDCOLOR.withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Constants.SECONDCOLOR.withOpacity(0.3)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "منتجاتي",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white70 : Colors.black87,
              ),
            ),
            const SizedBox(width: 8),
            const Icon(
              Icons.inventory_2_outlined,
              color: Constants.SECONDCOLOR,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLoginPlaceholder(bool isDark) {
    return Center(
      child: Text(
        "يرجى تسجيل الدخول او انشاء حساب جديد",
        style: TextStyle(color: isDark ? Colors.white54 : Colors.black54),
      ),
    );
  }
}
