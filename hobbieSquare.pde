/*CLASE PARA LOS CUADRADOS DEL GRÁFICO*/

//Creo esta clase para poder crear instancias para cuada cuadrado, y así poder controlar mejor su funcionamiento

class hobbieSquare{
  color c; //Color, para diferenciar cada uno
  float xPos; //Para definir la posición en x
  float yPos; //Para definir la posición en y
  float extent; //Para definir el tamaño el cuadrado
  int dedicationInMinutes; //Para acceder a la información de cuántos minutos se invirtió en cada actividad
  
  //Constructor, solo utilizamos los valores de minutos que obtenemos de la tabla, y le asignamos un color del array de colores
  hobbieSquare(color cArg, int dedicationInMinutesArg){
    c = cArg;
    dedicationInMinutes = dedicationInMinutesArg;
  };
  
  /* PARA NUESTROS CÁLCULOS, SUPONEMOS QUE EL ÁREA DEL LIENZO REPRESENTA 7 HORAS DEL DÍA, QUE ES UN ESTIMADO DEL TIEMPO LIBRE DIARIO, Y POR LO TANTO EL LIENZO ES LA
  REPRESENTACIÓN GRÁFICA DEL 100% DEL TIEMPO DE BASE DE ESTE CÁLCULO*/
  
  //MÉTODOS
  
  /*CALCULAR LA PROPORCIÓN DEL TIEMPO DEDICADO A UN HOBBIE*/
  float calcPercentage(){
    //Calculamos el porcentaje
    return (dedicationInMinutes*100)/420; //Usamos una regla de tres básica, siendo 420 minutos el equivalente a 7 horas
  };
  
  /*CALCULAR EL TAMAÑO EN PX DE UNO DE LOS LADOS, EN BASE AL PORCENTAJE DE LA FUNCIÓN ANTERIOR*/
  float calcSide(){
    float timePercentage = calcPercentage(); //Guardamos el valor obtenido usando el método definido anteriormente
    extent = (timePercentage*canvasHeight)/100; //Le asignamos a la instancia el tamaño del cuadrado, en proporción al lado más corto del lienzo, para que el cuadrado no sea más grande que el espacio asignado
    return extent;
  };
  
  //GENERAR UN VALOR ALEATORIO PARA LA POSICIÓN EN X
    float generateRandomX() {
      //Utilizammos los valores de la variables universales de las posición y tamaño del lienzo, así como el tamaño del cadrado generado con el método anterior, para asegurarnos que el cuadrado no
      //se salga del límite del lienzo
      xPos = random(canvasXPos+(extent/2), canvasXPos+canvasWidth-extent/2);
      return xPos;
    };
  
    //GENERAR UN VALOR ALEATORIO PARA LA POSICIÓN EN Y, con el mismo principio anterior
    float generateRandomY() {
    yPos = random(canvasYPos+(extent/2), (canvasYPos+canvasHeight-extent/2)-2);
    return yPos;
  };
  
  /* GENERAR REPRESENTACIÓN GRÁFICA EN LA GUI DEL TIEMPO INVERTIDO EN UN HOBBIE */
  //La idea es ir generando cuadrados pequeños, dentro de un cuadrado más grande, jugando con la opacidad y el ancho de borde de cada uno, para generar un efecto visual bonito
  void display() {
    float fakeExtent = extent;//Variable generada para poder usar en el while loop, y no alterar nuestro tamaño original
    float lineWeight = 2;//Variable generada para poder variar con el ancho de borde en el while loop
   while(fakeExtent > 0){
     rectMode(CENTER);
     stroke(c);
     strokeWeight(lineWeight);
     fill(c, 40);
     square(xPos, yPos, fakeExtent);
     fakeExtent -= 50;
     if(lineWeight > 0){
       lineWeight -= 0.5;
     }
    };
  };
  
  //Método para imprimir debajo del cuadrado el tiempo en minutos
  void displayTime() {
    if(dedicationInMinutes > 0){
        fill(c);
        text(dedicationInMinutes, xPos, (yPos+extent/2)+20);
    }
  };
  
};
