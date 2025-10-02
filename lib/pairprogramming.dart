
  List<int> invertirLista(List<int> lista){
    List<int> alRevez = [];
    for(int i= lista.length -1; i>=0; i--){
      alRevez.add(lista[i]);
    }
    return alRevez;
  }

  int maxMirror(List<int> lista){
    if(lista.isEmpty){
      return 0;
    }
    int longMax = 0;
    var listaInvertida = invertirLista(lista);
    for(int i = 0; i <= lista.length; i++){
      for(int j = 0; j <= listaInvertida.length; j++){
        int longActual=0;
        int indexOriginal = i;
        int indexInvertido = j;
        while (indexOriginal < lista.length && indexInvertido < listaInvertida.length && lista[indexOriginal] == listaInvertida[indexInvertido]) {
          longActual++;
          indexOriginal++;
          indexInvertido++;
        }
        if(longActual > longMax){
          longMax = longActual;
        }
      }
    }
    if(longMax == 0 && lista.isNotEmpty){
      return 1;
    }
    return longMax;
  }