import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/watchlist_bloc.dart';
import 'screen/watchlist_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const O21TradeApp());
}

class O21TradeApp extends StatelessWidget {
  const O21TradeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<WatchlistBloc>(create: (context) => WatchlistBloc()),
      ],
      child: MaterialApp(
        title: '021 Trade',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          scaffoldBackgroundColor: Colors.white,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            elevation: 0,
            centerTitle: false,
            iconTheme: IconThemeData(color: Colors.black54),
            titleTextStyle: TextStyle(
              color: Colors.black87,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          dividerTheme: const DividerThemeData(
            color: Color(0xFFF5F5F5),
            thickness: 1,
            space: 1,
          ),
        ),
        home: const WatchlistScreen(),
      ),
    );
  }
}
