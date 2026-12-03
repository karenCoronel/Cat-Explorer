import 'package:mobx/mobx.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/cat.dart';

part 'cat_store.g.dart';

class CatStore = _CatStore with _$CatStore;

abstract class _CatStore with Store {
  @observable
  List<Cat> cats = [];
  @observable
  bool isLoading = false;
  @action
  Future<void> fetchCats() async {
    isLoading = true;
    cats = [];

    try {
      final url = Uri.parse('http://127.0.0.1:3000/api/cats');

      final res = await http.get(url);

      print('Status code: ${res.statusCode}');
      print('Body: ${res.body}');
      if (res.statusCode == 200) {
        final List data = json.decode(res.body);
        cats = data.map((json) => Cat.fromJson(json)).toList();
        for (var cat in cats) {
          print('Nombre: ${cat.name}, Origen: ${cat.origin}');
        }
      } else {
        print('Error de respuesta HTTP: ${res.statusCode}');
      }
    } catch (e, stack) {
      print('Error fetching cats: $e');
      print('StackTrace: $stack');
    }
    isLoading = false;
  }
}
