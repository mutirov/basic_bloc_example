import 'package:bloc_flutter_example/color_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: BlocProvider(create: (context) => ColorBloc(), child: HomeScreen()),
    );
  }
}

/*
BlocProvider = BLoC'u widget tree'de paylaşan widget
Görevi:

BLoC instance'ını oluşturur
Alt widget'lara erişim sağlar
Otomatik dispose işlemini yapar.

1. create Parametresi:
Lazy creation: BLoC sadece gerektiğinde oluşturulur
context parametresi dependency injection için kullanılabilir
Bu fonksiyon sadece bir kez çalışır.

2. child Parametresi:
BLoC'a erişebilecek widget'lar
HomeScreen ve onun alt widget'ları ColorBloc'u kullanabilir.

MaterialApp
└── BlocProvider<ColorBloc>  ← BLoC burada yaşar
    └── HomeScreen           ← BLoC'a erişebilir
        ├── AppBar          ← BLoC'a erişebilir  
        ├── Body            ← BLoC'a erişebilir
        │   └── Container   ← BLoC'a erişebilir
        └── FloatingButton  ← BLoC'a erişebilir
*/

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    ColorBloc _bloc = BlocProvider.of<ColorBloc>(context);
    return Scaffold(
      appBar: AppBar(title: Text('Bloc with flutter_bloc'), centerTitle: true),
      //Generic Parametreler:
      //<ColorBloc>: Hangi BLoC'u dinliyor
      //<Color>: BLoC'un state tipi
      body: BlocBuilder<ColorBloc, Color>(
        //builder Fonksiyonu:
        //context: BuildContext
        //currentColor: BLoC'un güncel state'i (renk)
        //Her state değiştiğinde çalışır
        builder: (context, currentColor) => Center(
          child: AnimatedContainer(
            duration: Duration(milliseconds: 500),
            height: 250,
            width: 250,
            color: currentColor,
          ),
        ),
      ),

      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(
            onPressed: () {
              //_bloc.add() Metodu:
              //BLoC'a event gönderir
              //RedColorEvent() instance'ı oluşturur ve gönderir
              //BLoC bu event'i yakalar ve işler
              _bloc.add(RedColorEvent()); // ← Event gönder
            },
            backgroundColor: Colors.red,
          ),
          SizedBox(width: 12),
          FloatingActionButton(
            onPressed: () {
              _bloc.add(GreenColorEvent());
            },
            backgroundColor: Colors.green, // ← Event gönder
          ),
        ],
      ),
    );
  }
}
/*
1. BlocProvider.of() Yöntemi:
  ColorBloc _bloc = BlocProvider.of<ColorBloc>(context);
  Ne yapar:

Widget tree'de yukarı doğru arar
En yakın BlocProvider<ColorBloc>'u bulur
ColorBloc instance'ını döndürür

1. ColorBloc state değişir (Colors.red → Colors.green)
   ↓
2. BlocBuilder bunu yakalar
   ↓  
3. builder() fonksiyonu çalışır
   ↓
4. AnimatedContainer yeni renkle güncellenir
   ↓
5. Ekranda yumuşak renk geçişi görülür
*/