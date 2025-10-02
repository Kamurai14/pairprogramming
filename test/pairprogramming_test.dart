  import 'package:pairprogramming/pairprogramming.dart';
  import 'package:test/test.dart';
  void main() {
    test('Debe regresar la lista al reves', () {
      var numeros = [1, 2, 3, 8, 9, 3, 2, 1];
      var esperado = [1, 2, 3, 9, 8, 3, 2, 1];
      var resultado = invertirLista(numeros);
    expect(resultado, orderedEquals(esperado));
    });

    test('salio el mirror', (){
      var numeros = [1, 2, 3, 8, 9, 3, 2, 1];
      expect(maxMirror(numeros), 3);
    });
  }

    
