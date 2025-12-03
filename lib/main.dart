import 'package:disparu/features/auth/data/firebase_auth_repo.dart';
import 'package:disparu/features/auth/domain/repository/auth_repo.dart';
import 'package:disparu/features/auth/presentation/pages/auth_page.dart';
import 'package:disparu/features/auth/presentation/pages/login_page.dart';
import 'package:disparu/firebase_options.dart';
import 'package:disparu/themes/light_mode.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'app.dart';

void main()  async {

  //firebase SetUp
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp( MyApp());
}


