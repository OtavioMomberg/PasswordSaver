import 'package:flutter/material.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:password_saver/database/database_services.dart';
import 'package:password_saver/encryptation/encrypt_service.dart';
import 'package:password_saver/models/password_model.dart';
import 'package:password_saver/widgets/button.dart';
import 'package:password_saver/widgets/input_text.dart';
import 'package:password_saver/widgets/not_found.dart';
import 'package:password_saver/widgets/password_card.dart';
import 'package:password_saver/widgets/search_input.dart';

class MenuPage extends StatefulWidget {
  final bool theme;
  const MenuPage(this.theme, {super.key});

  @override
  State<MenuPage> createState() => _MenuPageState();
}

class _MenuPageState extends State<MenuPage> {
  final _databaseServices = DatabaseServices.instance;
  final _encryptService = EncryptService();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _wesiteController = TextEditingController();
  final TextEditingController _searchController = TextEditingController();
  String search = "ALL";
  bool isSearching = false;
  late bool newTheme;

  @override
  void initState() {
    super.initState();
    newTheme = widget.theme;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        surfaceTintColor: Colors.transparent,
        backgroundColor: newTheme ? const Color(0xFFF5F7FA) : const Color(0xFF121212),
        foregroundColor: newTheme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
        actions: [
          IconButton(
            onPressed: () {
              setState(() {
                newTheme = !newTheme;
                _databaseServices.updateTheme(1, newTheme ? 1 : 0);
              });
            },
            icon: Icon(
              newTheme ? Icons.dark_mode : Icons.light_mode,
              color: newTheme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
            ),
          ),
        ],
      ),
      body: _body(),
      backgroundColor: newTheme ? const Color(0xFFF5F7FA) : const Color(0xFF121212),
      floatingActionButton: _addPasswordButton(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _addPasswordButton() {
    return SizedBox(
      height: 80,
      width: 80,
      child: FloatingActionButton(
        backgroundColor: newTheme ? const Color(0xFFFFFFFF) : const Color(0xFF1E1E1E),
        onPressed: _addPassword,
        elevation: newTheme ? 10 : 5,
        child: Icon(
          Icons.add,
          color: newTheme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
          size: 40,
        ),
      ),
    );
  }

  void _addPassword() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
          ),
          child: DraggableScrollableSheet(
            initialChildSize: 0.4,
            maxChildSize: 0.6,
            expand: false,
            builder: (context, scrollController) {
              return Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(12),
                    topRight: Radius.circular(12),
                  ),
                  color: newTheme ? const Color(0xFFFFFFFF) : const Color(0xFF1E1E1E),
                ),
                width: MediaQuery.of(context).size.width,
                padding: EdgeInsets.only(top: 40, left: 20, right: 20),
                child: SingleChildScrollView(
                  reverse: false,
                  controller: scrollController,
                  child: Column(
                    children: [
                      AutoSizeText(
                        "Add a Website and a Password to save",
                        minFontSize: 12,
                        maxFontSize: 20,
                        maxLines: 1,
                        style: TextStyle(
                          color: newTheme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 20),
                      InputText(
                        "Website",
                        color: newTheme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
                        fontColor: !newTheme ? const Color(0xFFFFFFFF) : const Color(0xFF1E1E1E),
                        controller: _wesiteController,
                      ),
                      const SizedBox(height: 20),
                      InputText(
                        "Password",
                        color: newTheme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
                        fontColor: !newTheme ? const Color(0xFFFFFFFF) : const Color(0xFF1E1E1E),
                        controller: _passwordController,
                      ),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: MediaQuery.of(context).size.width,
                        child: Button(
                          "Save",
                          color: newTheme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
                          fontColor: newTheme ? const Color(0xFFFFFFFF) : const Color(0xFF1E1E1E),
                          onPressed: () {
                            _savePassword();
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _savePassword() async {
    if (_wesiteController.text.isEmpty || _passwordController.text.isEmpty) return;
    List<PasswordModel> websiteName = await _databaseServices.getPassword(_wesiteController.text);

    if(websiteName.isNotEmpty) {
      setState(() {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text("Already has a website with this name, choose another one.")
          )
        );
        Navigator.pop(context);
      });
      _wesiteController.clear();
      _passwordController.clear();
      return;
    }
    _databaseServices.addPassword(
      _wesiteController.text,
      _encryptService.encryptPassword(_passwordController.text),
    );

    setState(() {
      _wesiteController.clear();
      _passwordController.clear();
      Navigator.pop(context);
    });
  }

  Widget _body() {
    return Padding(
      padding: EdgeInsets.only(top: 10, left: 10, right: 10),
      child: Stack(
        fit: StackFit.expand,
        children: [
          SearchInput(
            "Search",
            newTheme,
            isSearching,
            controller: _searchController,
            onPressed: () {
              _searchWebsite();
            },
          ),
          Positioned(
            top: 100,
            left: 0,
            right: 0,
            bottom: 125,
            child: FutureBuilder(
              future: _databaseServices.getPassword(search),
              builder: (context, snapshot) {
                if (!snapshot.hasData || snapshot.data!.isEmpty && search != "ALL") {
                  return ListView.builder(
                    itemCount: 1,
                    itemBuilder: (context, index) => Card(
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)
                      ),
                      elevation: 10,
                      color: newTheme ? const Color(0xFFFFFFFF) : const Color(0xFF1E1E1E),
                      child: NotFound(newTheme)
                    ),
                  );
                }
                return ListView.builder(
                  itemCount: snapshot.data?.length ?? 0,
                  itemBuilder: (context, index) {
                    PasswordModel passwords = snapshot.data![index];
                    return GestureDetector(
                      child: PasswordCard(
                        passwords.website,
                        newTheme,
                        passwords.id,
                        onDelete: () {
                          setState(() {});
                        },
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _searchWebsite() {
    if (isSearching) {
      setState(() {
        search = "ALL";
        isSearching = false;
        _searchController.clear();
      });
    } else {
      setState(() {
        search = _searchController.text;
        isSearching = true;
      });
    }
  }
}