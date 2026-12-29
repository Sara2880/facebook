import 'dart:async';
import 'package:flutter/material.dart';

const blue = Color(0xFF1877F2);
const gray = Color(0xFF8B8F9C);
const black = Color(0xFF242527);
const red = Color(0xFFE4403D);

void main() => runApp(const FacebookApp());

class FacebookApp extends StatelessWidget {
  const FacebookApp({super.key});

  @override
  Widget build(BuildContext context) {
    OutlineInputBorder border(Color c) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(color: c, width: 2));

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        colorScheme: ColorScheme.fromSeed(seedColor: blue, primary: blue),
        appBarTheme: const AppBarTheme(
            backgroundColor: Colors.white, surfaceTintColor: Colors.transparent),
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: black),
          titleMedium: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: black),
          bodyLarge: TextStyle(fontSize: 16, color: gray),
        ),
        textSelectionTheme: const TextSelectionThemeData(cursorColor: blue),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          hintStyle: const TextStyle(color: gray, fontSize: 16),
          contentPadding: const EdgeInsets.all(16),
          errorMaxLines: 2,
          enabledBorder: border(gray),
          focusedBorder: border(blue),
          errorBorder: border(red),
          focusedErrorBorder: border(red),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: blue,
            foregroundColor: Colors.white,
            overlayColor: Colors.transparent,
            padding: const EdgeInsets.all(16),
            textStyle: const TextStyle(fontSize: 20),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

/// Shows the asset if it exists, otherwise a gray placeholder.
Widget img(String name, {double? width, double? height}) => Image.asset(
  'assets/images/$name.png',
  width: width,
  height: height,
  fit: BoxFit.cover,
  errorBuilder: (_, __, ___) => Container(
      width: width,
      height: height,
      color: const Color(0xFFE4E6EB),
      child: const Icon(Icons.image, color: gray)),
);

Widget avatar() => ClipOval(child: img('user', width: 40, height: 40));

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Timer? timer;

  @override
  void initState() {
    super.initState();
    timer = Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const LoginScreen()));
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => const Scaffold(
    body: SafeArea(
      child: Column(children: [
        Expanded(child: Center(child: Icon(Icons.facebook, color: blue, size: 100))),
        Text('from', style: TextStyle(color: gray)),
        Text('∞ Meta', style: TextStyle(color: blue, fontSize: 22)),
        SizedBox(height: 16),
      ]),
    ),
  );
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final formKey = GlobalKey<FormState>();
  bool hidden = true;

  String? validateEmail(String? v) =>
      RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v?.trim() ?? '')
          ? null
          : 'Invalid email';

  String? validatePassword(String? v) =>
      RegExp(r'^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[^A-Za-z0-9]).{8,}$')
          .hasMatch(v ?? '')
          ? null
          : 'Use 8+ characters with upper, lower, number and symbol';

  void login() {
    if (formKey.currentState!.validate()) {
      Navigator.pushReplacement(
          context, MaterialPageRoute(builder: (_) => const HomeScreen()));
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(children: [
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                child: Form(
                  key: formKey,
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Icon(Icons.facebook, color: blue, size: 80),
                        const SizedBox(height: 48),
                        TextFormField(
                          keyboardType: TextInputType.emailAddress,
                          validator: validateEmail,
                          decoration: const InputDecoration(
                              hintText: 'Mobile Number or Email address'),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          obscureText: hidden,
                          validator: validatePassword,
                          decoration: InputDecoration(
                            hintText: 'Password',
                            suffixIcon: IconButton(
                              icon: Icon(hidden
                                  ? Icons.visibility_off
                                  : Icons.visibility),
                              onPressed: () => setState(() => hidden = !hidden),
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton(onPressed: login, child: const Text('Login')),
                        TextButton(
                          onPressed: () {},
                          child: const Text('Forgotten Password?',
                              style: TextStyle(color: black, fontSize: 16)),
                        ),
                      ]),
                ),
              ),
            ),
          ),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {},
              style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: blue),
                  padding: const EdgeInsets.all(14)),
              child: const Text('Create Account'),
            ),
          ),
          const SizedBox(height: 12),
          const Text('∞ Meta', style: TextStyle(color: black, fontSize: 18)),
        ]),
      ),
    ),
  );
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) => DefaultTabController(
    length: 6,
    child: Scaffold(
      appBar: AppBar(
        title: const Text('Facebook',
            style: TextStyle(color: blue, fontSize: 28, fontWeight: FontWeight.bold)),
        actions: [
          for (final i in [Icons.add_circle, Icons.search, Icons.chat_bubble])
            IconButton(onPressed: () {}, icon: Icon(i, color: black)),
        ],
        bottom: TabBar(tabs: [
          for (final i in [
            Icons.home,
            Icons.ondemand_video,
            Icons.storefront,
            Icons.account_circle_outlined,
            Icons.notifications_none,
          ])
            Tab(icon: Icon(i)),
          Tab(icon: avatar()),
        ]),
      ),
      body: TabBarView(children: [
        const Feed(),
        for (var i = 0; i < 5; i++) const Center(child: Text('Coming soon')),
      ]),
    ),
  );
}

class Feed extends StatelessWidget {
  const Feed({super.key});

  @override
  Widget build(BuildContext context) => ListView(children: [
    Padding(
      padding: const EdgeInsets.all(16),
      child: Row(children: [
        avatar(),
        const SizedBox(width: 12),
        const Expanded(
          child: TextField(
            decoration: InputDecoration(
              hintText: "What's in Your Mind?",
              filled: false,
              enabledBorder: InputBorder.none,
              focusedBorder: InputBorder.none,
            ),
          ),
        ),
        const Icon(Icons.photo_library, color: Colors.green),
      ]),
    ),
    const Divider(thickness: 4),
    SizedBox(
      height: 220,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 6,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) => ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: SizedBox(
            width: 120,
            child: i == 0 ? createStory(context) : img('story$i'),
          ),
        ),
      ),
    ),
    const Divider(thickness: 4),
    for (var i = 1; i <= 3; i++) PostCard(image: 'post$i'),
  ]);

  Widget createStory(BuildContext context) => Container(
    color: const Color(0xFFF0F2F5),
    child: Column(children: [
      SizedBox(
        height: 165,
        child: Stack(children: [
          Positioned.fill(bottom: 18, child: img('user')),
          const Align(
            alignment: Alignment.bottomCenter,
            child: CircleAvatar(
                radius: 18,
                backgroundColor: blue,
                child: Icon(Icons.add, color: Colors.white)),
          ),
        ]),
      ),
      const SizedBox(height: 6),
      Text('Create a\nStory',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontSize: 14)),
    ]),
  );
}

class PostCard extends StatefulWidget {
  const PostCard({super.key, required this.image});
  final String image;

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  bool liked = false;
  bool saved = false;

  Widget action(IconData icon, VoidCallback onTap, [Color color = black]) =>
      IconButton(onPressed: onTap, icon: Icon(icon, color: color));

  @override
  Widget build(BuildContext context) => Column(children: [
    ListTile(
      leading: avatar(),
      title: Text('Route', style: Theme.of(context).textTheme.titleMedium),
      subtitle: const Text('29 December', style: TextStyle(color: gray)),
      trailing: const Icon(Icons.more_horiz, color: black),
    ),
    img(widget.image, width: double.infinity, height: 300),
    Row(children: [
      action(liked ? Icons.favorite : Icons.favorite_border,
              () => setState(() => liked = !liked), liked ? red : black),
      action(Icons.chat_bubble_outline, () {}),
      action(Icons.send_outlined, () {}),
      const Spacer(),
      action(saved ? Icons.bookmark : Icons.bookmark_border,
              () => setState(() => saved = !saved)),
    ]),
    const Divider(thickness: 4),
  ]);
}