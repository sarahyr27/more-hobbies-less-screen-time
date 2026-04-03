/*CLASE PARA LOS BOTONES DE HOBBIES*/

//Creo esta clase para poder crear instancias de títulos para cada uno de los hobbies, y así poder controlar mejor su funcionamiento

class hButton{
  color c; //Color, para diferenciar cada uno
  float xPos; //Para definir la posición en x
  float yPos; //Para definir la posición en y
  int textSize; //Para definir el tamaño de la fuente cuando hagamos hover
  String text; //Para especificar el texto que se imprimirá en pantalla
  
  //Constructor de la clase
  hButton(color cArg, float xPosArg, float yPosArg, int textSizeArg, String textArg){
    c = cArg;
    xPos = xPosArg;
    yPos = yPosArg;
    textSize = textSizeArg;
    text = textArg;
  }
  
  //Método para dibujar en pantalla cada hobbie
  void display(){
      fill(c);
      textSize(textSize);
      text(text, xPos, yPos);
    };
 
};
