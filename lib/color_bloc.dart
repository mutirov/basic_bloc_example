import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

//Abstract Base Class: Tüm event'lerin ortak türü
//Polimorfizm için kullanılır
abstract class ColorEvent {}

//Concrete Event Classes: Her biri farklı bir aksiyonu temsil eder
//Boş class'lar çünkü sadece "sinyal" görevi görüyorlar
class RedColorEvent extends ColorEvent {}

class GreenColorEvent extends ColorEvent {}

//BLoC Sınıfı: Bloc<Event, State> generic class'ından türetilir
//ColorEvent: Gelen event tipi
//Color: Üretilen state tipi
class ColorBloc extends Bloc<ColorEvent, Color> {
  //Constructor:super(Colors.red): İlk state kırmızı
  //on<RedColorEvent>(): RedColorEvent geldiğinde ne yapılacak
  //emit(Colors.red): Yeni state'i yayınla
  ColorBloc() : super(Colors.red) {
    on<RedColorEvent>((event, emit) => emit(Colors.red));
    on<GreenColorEvent>((event, emit) => emit(Colors.green));
    //Parametreler:
    //event: Gelen event instance'ı
    //emit: State yayınlama fonksiyonu
  }
}
