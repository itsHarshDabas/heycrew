import 'app.dart';
import 'client.dart';
import 'ui/flutter.dart';
import 'ui/look.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await connectToHub();
  runApp(const HeyCrew());
}

class HeyCrew extends StatelessWidget {
  const HeyCrew({super.key});

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'HeyCrew',
    debugShowCheckedModeBanner: false,
    theme: theme(),
    home: const Front(),
  );
}
