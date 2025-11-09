import 'dart:math';

class EncryptService {
  
  static const maxValue = 94;

  String encryptPassword(String password) {
    if (password.contains(" ")) password = password.replaceAll(" ", "#");
    if (password.contains("Z")) password = password.replaceAll("Z", "%");
    if (password.contains("A")) password = password.replaceAll("A", "=");
    
    for (int i=0; i<password.length; i++) {
      if(password[i] == "#" || password[i] == "%" || password[i] == "=") continue;
      int code = password.codeUnitAt(i);
      if (code % 2 == 0) { 
        password = password.replaceFirst(password[i], String.fromCharCode(code + 1));
      } else {
        password = password.replaceFirst(password[i], String.fromCharCode(code - 1));
      }
    }

    String left = String.fromCharCodes(
      [
        Random().nextInt(maxValue) + 33,
        Random().nextInt(maxValue) + 33,
        Random().nextInt(maxValue) + 33,
        Random().nextInt(maxValue) + 33,
      ]
    );

    String right = String.fromCharCodes(
      [
        Random().nextInt(maxValue) + 33,
        Random().nextInt(maxValue) + 33,
      ]
    );
    
    return left + password + right;
  }

  String decryptPassword(String encryptedPassword) {
    String decryptedPassword = encryptedPassword.substring(4, encryptedPassword.length-2);
    
    if (decryptedPassword.contains("#")) decryptedPassword = decryptedPassword.replaceAll("#", " ");
    if (decryptedPassword.contains("%")) decryptedPassword = decryptedPassword.replaceAll("%", "Z");
    if (decryptedPassword.contains("=")) decryptedPassword = decryptedPassword.replaceAll("=", "A");
    
    for (int i=0; i<decryptedPassword.length; i++) {
      if(decryptedPassword[i] == " " || decryptedPassword[i] == "Z" || decryptedPassword[i] == "A") continue;
      int code = decryptedPassword.codeUnitAt(i);
      if (code % 2 == 0) { 
        decryptedPassword = decryptedPassword.replaceFirst(decryptedPassword[i], String.fromCharCode(code + 1));
      } else {
        decryptedPassword = decryptedPassword.replaceFirst(decryptedPassword[i], String.fromCharCode(code - 1));
      }
    }

    return decryptedPassword;
  }
}