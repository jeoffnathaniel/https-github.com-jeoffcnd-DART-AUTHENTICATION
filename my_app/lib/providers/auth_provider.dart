import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:my_app/api/firebase_auth_api.dart';

class AuthProvider with ChangeNotifier {
  FirebaseAuthAPI authService = FirebaseAuthAPI();
  User?
  user; // kailangan para matrack if may nakasign in or wala, tapos si tracker ung bahala sa pag update ng pages natin

  AuthProvider() {
    fetchUser(); // kapag may nabago sa provider natin, kapag naka initialize na ung provider, titingnan niya dito kung may naka sign in or wala
  }

  void fetchUser() {
    // bibigyan lng value ng user na variable
    user = authService.getUser();
    notifyListeners(); // alwauys do this kapag may nagbago na data
  }

  // TODO #10: Create the sign in function. It should fetch the user once it is done

  Future<void> signIn(String email, String password) async {
    await authService.signIn(
      email,
      password,
    ); // binabago niya ung current user, null->not valid, valid user model->sucess
    fetchUser();
    
  }

  // TODO #11: Create the sign out function. It should fetch the user once it is done
  Future<void> signOut() async {
    await authService.signOut();
    print("signed out na"); // hindi siya napasok dito
    fetchUser();
  }

  Future<void> signUp(String email, String password) async {
    await authService.signUp(email, password);
    fetchUser(); // kapag nag create ka ng account, illog in ka na niya
    // merong options para disable yon pero kayo na ung bahala para iexplore yon
    print(user);
  }
}
