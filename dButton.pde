/*CLASE PARA LOS BOTONES DE DÍAS DE LA SEMANA*/

//Creo esta clase para poder crear instancias de cada botón de día de la semana, y así poder controlar mejor su funcionamiento

class dButton{
  float xPos; //Para definir la posición en x
  float yPos; //Para definir la posición en y
  int textSize; //Para definir el tanmaño de la fuente cuando hagamos hover
  String text;  //Para especificar el texto que se imprimirá en pantalla
  int weekDay;  //Para poder asociarlo a cada fila de la tabla
  
  //Constructor, para poder construir instancias en el programa principal
  dButton(float xPosArg, float yPosArg, int textSizeArg, String textArg, int weekDayArg){
    xPos = xPosArg;
    yPos = yPosArg;
    textSize = textSizeArg;
    text = textArg;
    weekDay = weekDayArg;
  }
  
  //Método para dibujar en pantalla cada días de la semana
  void display(){
      textSize(textSize);
      text(text, xPos, yPos);
    };
 
  
  
};
