import 'package:flutter/material.dart';
import 'package:password_saver/encryptation/encrypt_service.dart';
import 'package:password_saver/models/password_model.dart';
import '../database/database_services.dart';
import 'button.dart';
import 'input_text.dart';

class PasswordCard extends StatefulWidget {
  final String website;
  final bool theme;
  final int id;
  final VoidCallback? onDelete;
  const PasswordCard(this.website, this.theme, this.id, {required this.onDelete, super.key});

  @override
  State<PasswordCard> createState() => _PasswordCardState();
}

class _PasswordCardState extends State<PasswordCard> {
  final _databaseServices = DatabaseServices.instance;
  final _encryptService = EncryptService();
  final TextEditingController _newPasswordController = TextEditingController();
  bool sizeHeight = true;
  bool isPressed = false;
  bool passwordVisible = false;
  late List<PasswordModel> password;

  @override
  void initState() {
    super.initState();
    _getPassword(widget.website);
  }

  @override
  void didUpdateWidget(covariant PasswordCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.website != widget.website) {
      _getPassword(widget.website);
    }
  }

  Future<void> _getPassword(String website) async {
    password = await _databaseServices.getPassword(website);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: sizeHeight ? 125 : 200,
      width: MediaQuery.of(context).size.width,
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        color: widget.theme ? const Color(0xFFFFFFFF) : const Color(0xFF1E1E1E),
        elevation: 5,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget> [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget> [ 
                Padding(
                  padding: EdgeInsets.only(left: 20),
                  child: Text(
                    widget.website,
                    style: TextStyle(
                      fontSize: 20,
                      color: widget.theme ? Color(0xFF00BFA5) : Color(0xFF2F80ED),
                    ),
                    textAlign: TextAlign.left,
                  ),
                ),
                Row(
                  children: <Widget> [
                    IconButton(
                      onPressed: () async {
                        await showDialog(
                            context: context, 
                            builder: (_) => _updatePassword(widget.id, widget.theme)
                        );
                        _getPassword(password.single.website);
                        setState(() {
                          _newPasswordController.clear();
                        });
                      }, 
                      icon: Icon(
                        Icons.edit,
                        color: widget.theme ? Color(0xFF00BFA5) : Color(0xFF2F80ED)
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        _deletePassword(widget.website);
                      }, 
                      icon: Icon(
                        Icons.close,
                        color: widget.theme ? Color(0xFF00BFA5) : Color(0xFF2F80ED)
                      ),
                    ),
                  ],
                ),
              ],
            ),
            if(!sizeHeight) 
              Padding(
                padding: EdgeInsets.only(top: 20, left: 20, bottom: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: <Widget> [ 
                    Text(
                      !passwordVisible ? _encryptService.decryptPassword(password.single.password) : "Hidden Text",
                      style: TextStyle(
                        fontSize: 20,
                        color: widget.theme ? Color(0xFF00BFA5) : Color(0xFF2F80ED),
                      ),
                      textAlign: TextAlign.left,
                    ),
                    IconButton(
                      onPressed: (){
                        setState(() {
                          passwordVisible = !passwordVisible;
                        });
                      },
                      icon: Icon(
                        !passwordVisible ? Icons.visibility_off : Icons.visibility,
                        color: widget.theme ? Color(0xFF00BFA5) : Color(0xFF2F80ED)
                      ),
                    ),
                  ],
                ),
              ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget> [
                IconButton(
                  onPressed: () {
                    setState(() {
                      sizeHeight = !sizeHeight;
        
                      if(!sizeHeight && !passwordVisible) {
                        passwordVisible = !passwordVisible;
                      }
                    });
                  }, 
                  icon: Icon(
                    sizeHeight ? Icons.arrow_drop_down : Icons.arrow_drop_up, 
                    color: widget.theme ? Color(0xFF00BFA5) : Color(0xFF2F80ED)
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Future<void> _deletePassword(String website) async {
    _databaseServices.deletePassword(website);
    widget.onDelete?.call();
  }

  Widget _updatePassword(int id, bool newTheme) {
    return AlertDialog(
      backgroundColor: newTheme ? const Color(0xFFFFFFFF) : const Color(0xFF1E1E1E),
      title: Text(
        "Update your Password",
        style: TextStyle(
          color: widget.theme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
        ),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget> [
          InputText(
            "Type the new password", 
            color: widget.theme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED), 
            fontColor: !widget.theme ? const Color(0xFFFFFFFF) : const Color(0xFF1E1E1E),
            controller: _newPasswordController
          ),
          const SizedBox(height: 30),
          Button(
            "Update", 
            color: widget.theme ? const Color(0xFF00BFA5) : const Color(0xFF2F80ED),
            fontColor: widget.theme ? const Color(0xFFF5F7FA) : const Color(0xFF121212), 
            onPressed: () {
              if(_newPasswordController.text.isNotEmpty) {
                _databaseServices.updatePassword(id, _encryptService.encryptPassword(_newPasswordController.text));
                setState(() {});
              }
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}