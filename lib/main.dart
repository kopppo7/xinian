import 'package:designer/common/balance_type.dart';
import 'package:designer/routes/app_pages.dart';
import 'package:designer/util/balance_util.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lunar/lunar.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';
import 'package:logger/logger.dart';

void main() {
  runApp(GetMaterialApp(
    getPages: AppPages.routes,
    initialRoute: AppPages.initial,
    defaultTransition: Transition.leftToRight,
    initialBinding: InitialBinding(),
  ));
}

class InitialBinding implements Bindings {
  @override
  void dependencies() {
    Get.lazyPut<Logger>(() => Logger());
  }
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // This widget is the home page of your application. It is stateful, meaning
  // that it has a State object (defined below) that contains fields that affect
  // how it looks.

  // This class is the configuration for the state. It holds the values (in this
  // case the title) provided by the parent (in this case the App widget) and
  // used by the build method of the State. Fields in a Widget subclass are
  // always marked "final".

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;
  String _bazi = '';

  void _incrementCounter() {
    setState(() {
      // This call to setState tells the Flutter framework that something has
      // changed in this State, which causes it to rerun the build method below
      // so that the display can reflect the updated values. If we changed
      // _counter without calling setState(), then the build method would not be
      // called again, and so nothing would appear to happen.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    DateTime now = DateTime.now();
    return Scaffold(
      appBar: AppBar(
        // TRY THIS: Try changing the color here to a specific color (to
        // Colors.amber, perhaps?) and trigger a hot reload to see the AppBar
        // change color while the other colors stay the same.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // Here we take the value from the MyHomePage object that was created by
        // the App.build method, and use it to set our appbar title.
        title: Text(widget.title),
      ),
      body: Center(
        // Center is a layout widget. It takes a single child and positions it
        // in the middle of the parent.
        child: Column(
          // Column is also a layout widget. It takes a list of children and
          // arranges them vertically. By default, it sizes itself to fit its
          // children horizontally, and tries to be as tall as its parent.
          //
          // Column has various properties to control how it sizes itself and
          // how it positions its children. Here we use mainAxisAlignment to
          // center the children vertically; the main axis here is the vertical
          // axis because Columns are vertical (the cross axis would be
          // horizontal).
          //
          // TRY THIS: Invoke "debug painting" (choose the "Toggle Debug Paint"
          // action in the IDE, or press "p" in the console), to see the
          // wireframe for each widget.
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            ElevatedButton(
                onPressed: () {
                  TDPicker.showDatePicker(
                    context,
                    title: '选择时间',
                    onConfirm: (selected) {
                      Solar solar = Solar.fromYmdHms(selected['year']!, selected['month']!, selected['day']!, selected['hour']!, 0, 0);
                      Lunar date = Lunar.fromSolar(solar);
                      String day = date.getDayGan();
                      String mouth = date.getMonthZhiExact();
                      String? balance = BalanceUtil.SHI_ER_GONG[day]![mouth];
                      if (balance != null) {
                        String fiveElement = date.getEightChar().getDayWuXing()[0] + balance;
                        BalanceType balanceType = BalanceType.fromStrengthAndWeakness(fiveElement);
                        setState(() {
                          _bazi = '测算生辰：${selected['year']}年${selected['month']}月${selected['day']}日 ${selected['hour']}时\n';
                          _bazi += '八字：${date.getBaZi()}\n';
                          _bazi += '自身五行：${balanceType.fiveElements}\n';
                          _bazi += '五行强弱：${balanceType.strengthAndWeakness}\n';
                          _bazi += '平衡方式：${balanceType.balanceMode}\n';
                          _bazi += '使用元素：${balanceType.useElement}\n';
                          _bazi += '对应颜色：${balanceType.color}\n';
                          _bazi += '对应晶石：${balanceType.gem}\n';
                        });
                      }
                      Navigator.of(context).pop();
                    },
                    useHour: true,
                    dateStart: [1960, 1, 1],
                    dateEnd: [now.year, now.month, now.day],
                    initialDate: [2000, 1, 1],
                  );
                },
                child: const Text('平衡测算')),
            Text(_bazi),
            const Text(
              'You have pushed the button this many times:',
            ),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ), // This trailing comma makes auto-formatting nicer for build methods.
    );
  }
}
