/*ESTIMADO PROFESOR:

Mi idea al elaborar este programa era hacer una comparación de cuánto tiempo le dedico a las actividades que realmente me gustan, y cuánto tiempo paso en el teléfono, ya que hace unos meses atrás me di
cuenta de que pasaba demasiado tiempo en la pantalla del móvil, y que podía dedicar ese tiempo a las actividades que realmente me gustan. Desafortunadamente, el móvil se ha convertido en una adicción, y
reducir mi consumo no ha sido nada fácil, así que quise representar mis progresos y mis tiempos de una forma estética, con la idea de animarme a seguir utilizando mi tiempo libre para hobbies que realmente me
llenan.

Una vez que ya había decidido con qué datos quería trabajar, procedí a registrar el tiempo estimado que invertía cada día en mis pasatiempos, durante una semana. También registré, en la misma tabla,
mi tiempo en pantalla cada día. Cuando ya tenía la tabla completa, procedí a hacer un boceto en papel de cómo quería que fuera mi interfaz, y luego la diseñé en Figma; se puede acceder a través de
este link: https://www.figma.com/design/2x2koBer6fYQccOdSdnDuD/Visualizaci%C3%B3n-de-Datos-1?node-id=0-1&t=KZeUpWPrpuGJWmLU-1

El funcionamiento del sketch es el siguiente: una vez dentro del programa, el lienzo estará vacío. Tenemos que hacer clic en alguno de los días de la semana para ver la gráfica que genera el programa,
tomando los datos importados del archivo .csv del registro de minutos invertidos en cada actividad. El programa generará un cuadrado únicamente para aquellas actividades en las que se haya
invertido algo de tiempo ese día. El tamaño de cada cuadrado es proporcional a la cantidad de tiempo invertido en cada pasatiempo, y cada vez que se haga clic sobre un día de la semana o sobre el botón
"RESETEAR", la posición de los cuadrados cambiará, generando una obra de arte totalmente distinta, única para cada día. El botón "TOTAL" nos da un promedio de cuántos minutos le dedicamos a cada actividad
durante una semana, y el botón "BORRAR" limpia el lienzo, dejándolo con su aspecto inicial.

Por último, si posamos el cursor sobre los títulos de cada una de las actividades, podremos ver el número de minutos que representa cada cuadrado. Además de esto, quería implementar una función en la que los demás cuadrados
desaparecieran solo mientras se hace hover sobre el título del pasatiempo en cuestión, pero me fue imposible hacer que toda la lógica funcionara como era de esperarse, dentro del límite de tiempo
para la entrega. Si en la corrección me pudieran dar alguna pista, o ayuda, lo agradecería un montón. Lo que me pasaba es que los cuadrados no volvían a aparecer si el hover no estaba activo, o solo funcionaba bien con
el último cuadrado generado.

A medida que se desarrolla el código más abajo, hay notas del porqué de cada línea. Se recomienda instalar la fuente que viene en los archivos, antes de correr el programa. Si prefiere buscar la fuente
en medios oficiales, puede hacerlo a través de GoogleFonts, buscándola por el nombre "DotGothic16".

La verdad es que he disfrutado bastante desarrollando esta actividad, y no puedo esperar a la siguiente :)

Un saludo,
Sarah
*/



/* DEFINICIÓN DE VARIABLES UNIVERSALES DEL PROGRAMA */
//Crear el objeto tabla, bajo la variable table
Table table;
//Crear un objeto fuente, para poder utilizar una fuente personalizada (está incluida en la carpeta, se recomienda instalarla antes de correr el programa)
PFont f;
//Creo estas variables de tipo string para poder imprimir en pantalla textos que no están incluidos en la tabla
String title = "MINUTOS DEDICADOS A PASATIEMPOS VS. AL MÓVIL";
String reset = "RESETEAR";
String clear = "BORRAR";
float dayYPos, dayXPos, hobbieYPos; //Declaro estas variables, para usarlas más adelante en la creación de botones. Definidas en draw()
//Defino los valores de las variables paras las proporciones y posición del lienzo
int canvasWidth = 889; 
int canvasHeight = 433;
int canvasXPos = 80; 
int canvasYPos = 139;
//Paleta de colores a utilizar
color[] colors = {
  color(255,190,11),
  color(231,29,54),
  color(155,93,229),
  color(239,188,213),
  color(138,201,38),
  color(251,86,7),
  color(46,196,182)
};
hButton[] hobbies; //Declaro el array de objetos para los botones de hobbies
dButton [] weekDays; //Declaro el array de objetos para los botones de días de la semana
//hobbieSquare[] squares; //Declaro el array de objetos para los cuadrados de la representación gráfica dle tiempo que toma cada hobbie
ArrayList<hobbieSquare> squares = new ArrayList<hobbieSquare>(); //Declaración del ArrayList, con el uso de la clase hobbieSquare
//Array de números enteros, que utilizaré para ubicar la impresión en pantalla de cada pasatiempo. Conozco exactamente las posiciones por un diseño realizado antes de empezara  programar, en Figma
int[] hobbiesXPos = {80, 172, 244, 314, 509, 751, 902};
//Array para poder generar los cuadrados en la función mouseClicked()
String[] hobbiesTitles = {"dibujar", "leer", "tejer" ,"ver series/películas" ,"tiempo con amigos/familia", "hacer ejercicio", "el móvil"};


/* INICIALIZO LA FUNCIÓN SETUP, CON LOS DATOS MÁS IMPORTANTES QUE DEBE CARGAR EL PROGRAMA PARA PODER INCIAR CORRECTAMENTE*/
void setup() {
  size(1200, 700, P2D); //Tamaño de la pantalla, más la opción P2D de renderizado de figuras en dos dimensiones. Lo utilizo porque las letras y figuras no se mostraban nítidas sin esta opción
  table = loadTable("hobbiesTable.csv", "header"); //Cargo los datos del documento .csv al objeto "table", e indico que tiene un fila de títulos, o encabezado
  f = createFont("DotGothic16", 30); //Cargo la fuente al objeto "f", con el método createFont()
  hobbieYPos = 610;
  hobbies = new hButton[table.getColumnCount()-1]; //Creo el array que declaré más arriba, en las variables universales, para definir el largo y poder agregarle elementos más adelante
  //Con un for-each loop, creo cada objeto del array
  for (int i = 1; i < 8; i++){
    hobbies[i-1] = new hButton(colors[i-1], hobbiesXPos[i-1], hobbieYPos, 16, table.getColumnTitle(i));
  }
  
  //Defino los valores para las variables de posiciones de lo que serán los botones
  dayYPos = 155;
  dayXPos = 1063;
  
  weekDays = new dButton[8];//Creo el array para los botones de días de la semana
  
  for (int i = 0; i < 8; i++){
    TableRow row = table.getRow(i); // Creo un objeto TableRow para la fila, lo guardo en la variable "row" con el método .getRow()
    weekDays[i] = new dButton(dayXPos, dayYPos, 16, row.getString("día de la semana"), i);
    dayYPos += 50; //Para cada iteración, voy a ir aumentando el valor de la posición en y, para ubircar cada día de la semana uno debajo del otro, en espacios iguales
  };    
};

/* USO LA FUNCIÓN DRAW PARA IMPRIMIR EN PANTALLA LOS ELEMENTOS DE MI GUI */
 void draw() {
  textAlign(LEFT);
  background(0); //Defino el color negro para el fondo
  textFont(f); //Defino la fuente según los datos que cargué en el objeto "f"
  fill(255); //Todas las figura sy letras que se generen a continuación serán de color blanco
  textSize(30);
  text(title, 180, 110); //Imprimo en pantalla la frase que almacené en la variable title
  rectMode(CORNER);
  noStroke();
  fill(0);
  rect(canvasXPos, canvasYPos, canvasWidth, canvasHeight); //Genero el fondo blanco sobre el cual se imprimirán los datos más adelante
  
 
  //Utilizo un bucle for each para dibujar en pantalla cada uno de los elementos del array de objetos hButton
  for(hButton button : hobbies){
    button.display();
  };
    
  textAlign(CENTER); //Cambio la alineación del texto a "centrado"
  fill(255);
  
  //Utilizo el método de los botones de días de la semana, con un forEach, para imprimirlos en pantalla
  for(dButton button : weekDays){
    button.display();
  };
  
  //Sifo el mismo método que antes, pero para los cuadrados
    for(hobbieSquare square : squares){
    square.display();
  };
  
  //Llamo a la función hover, declarada y definida más abajo, para los comportamientos de hover de los elementos de la GUI
  hoverOver();
         
  // Imprimo en pantalla las frases que utilizaré para borrar los datos en pantalla o para resetear la gráfica generada, con sus comportamientos del hover del ratón integrados
  
  //Para la función de "reset"
  if(mouseX >= 1063 - 40 && mouseX <= 1063 + 40 && mouseY >= 575 - 10 && mouseY<= 575 + 10 ){
    fill(255);
    textSize(18);
    text(reset, 1063, 575);
    textSize(16);
    text(clear, 1063, 610);
  //Para la función de borrar
  } else if (mouseX >= 1063 - 40 && mouseX <= 1063 + 40 && mouseY >= 610 - 10 && mouseY<= 610 + 10 ) {
    fill(255);
    textSize(16);
    text(reset, 1063, 575);
    textSize(18);
    text(clear, 1063, 610);
  } else {
    fill(255);
    textSize(16);
    text(reset, 1063, 575);
    text(clear, 1063, 610);
  }
  
};

/* ------------------ FUNCIONES ADICIONALES ------------------ */

/*FUNCIONAMIENTO DE LOS BOTONES DE LA GUI*/

//CLICK SOBRE LOS BOTONES
void mouseClicked(){
    
    for(dButton button : weekDays){
      
      //Para cada botón del loop, evalúo si el mouse está sobre su posición y, en caso de que si lo esté....
      if(mouseX >= button.xPos - 40 && mouseX <= button.xPos + 40 && mouseY >= button.yPos - 10 && mouseY<= button.yPos + 10 ){
        squares.clear(); //Borro el arraylist de cuadrados, por si hubieran datos alamcenados antes
        
        //Utilizo este loop para generar cada instancia de un cuadrado, y rellenar el arraylist
        for (int i = 0; i < 7; i++){
          TableRow row = table.getRow(button.weekDay); //Guardo en esta variable row la fila correspondiente al día de la semana sobre el que se haya hecho click
          if(button.weekDay == 7){ //Cláusula para el valor para TOTAL, es decir, el promedio de todos los días de la semana
            squares.add(new hobbieSquare(colors[i], row.getInt(hobbiesTitles[i])/7)); //Agrego un nuevo objeto tipo hobbieSquare al arraylist squares, en cada iteración del loop, pero promedio el total de minuto entre 7
          } else { //Cláusula para cualquier otro botón que no se el de "TOTAL"
            squares.add(new hobbieSquare(colors[i], row.getInt(hobbiesTitles[i]))); //Agrego un nuevo objeto tipo hobbieSquare al arraylist squares, en cada iteración del loop
          }
        };
        
        //Cuando termina el loop anterior, y ya se han generado todos los cuadrados con los valores cargados de la tabla, genero para cada uno sus valores de proporción y posición, pero solo
        //si realmente se ha dedicado algo de tiempo a esa actividad, para no sobrecargar el programa
        for(hobbieSquare square : squares){          
           if(square.dedicationInMinutes > 0){     
             square.calcPercentage();
             square.calcSide();
             square.generateRandomX();
             square.generateRandomY();
           };
        };
      };
  };
  
  //Funcionamiento del botón "RESETEAR"
  if(mouseX >= 1063 - 40 && mouseX <= 1063 + 40 && mouseY >= 575 - 10 && mouseY<= 575 + 10 ){
    //Genero nuevas posiciones en X y Y para cada cuadrado, con un forEach en el arraylist
       for(hobbieSquare square : squares){
           if(square.dedicationInMinutes > 0){     
             square.generateRandomX();
             square.generateRandomY();
           };
        };
  //Para la función de borrar, simplemente uso la función .clear() para limpiar el arraylist
  } else if (mouseX >= 1063 - 40 && mouseX <= 1063 + 40 && mouseY >= 610 - 10 && mouseY<= 610 + 10 ) {
    squares.clear();
  }
};

//HOVER SOBRE LOS BOTONES
void hoverOver(){
   
  //Comportamiento de los botones alineados verticalmente a la derecha
    for(dButton button : weekDays){
     //Esto hace que los botones de días se vean más grandes si se pasa el ratón sobre ellos
    if(mouseX >= button.xPos - 40 && mouseX <= button.xPos + 40 && mouseY >= button.yPos - 10 && mouseY<= button.yPos + 10 ){
      button.textSize = 18;
    } else {
      button.textSize = 16;
    }
  };
  
  //Comportamiento de los títulos de hobbie, alineados en la parte inferior, horizontalmente
    for(int i = 0; i < hobbies.length; i++){
      //No utilizo un forEach, para poder utilizar el valor del index y asociar el array de instancias de hobbies con el de instancias de cuadrados
      //Utilizo tres bloques diferentes porque los anchos de los títulos varían mucho entre sí
      //El primero es para los títulos "ver series/películas" y "tiempo con amigos/familia"
      if(i > 2 && i < 5){
        if(mouseX >= hobbies[i].xPos && mouseX <= hobbies[i].xPos + 200 && mouseY >= hobbies[i].yPos - 10 && mouseY<= hobbies[i].yPos + 10 ){
          //Si el ratón está dentro del área especificada, significa que estamos sobre el botón, y por lo tanto el color cambiará a blanco
          hobbies[i].c = color(255);
          //Si hay datos generados dentro del arraylist de cuadrados, se mostrarán los minutos con el método displatTime(), solo mientras hagamos hover sobre el título del pasatiempo en cuestión
          if(squares.size() > 0){
            squares.get(i).displayTime();
          }
        } else {
          //Si el ratón no está sobre el área estipulada para los títulos "ver series/películas" y "tiempo con amigos/familia", les devolvemos su color original
          hobbies[i].c = colors[i];
        }
      //Repetimos lo mismo otras dos veces, cambiando el ancho del área, justo debajo será para el título "hacer ejercicio"
      } else if(i == 5){
        if(mouseX >= hobbies[i].xPos && mouseX <= hobbies[i].xPos + 120 && mouseY >= hobbies[i].yPos - 10 && mouseY<= hobbies[i].yPos + 10 ){
        hobbies[i].c = color(255);
        if(squares.size() > 0){
            squares.get(i).displayTime();
          }
        } else {
          hobbies[i].c = colors[i];
        }
      } else {
        if(mouseX >= hobbies[i].xPos && mouseX <= hobbies[i].xPos + 50 && mouseY >= hobbies[i].yPos - 10 && mouseY<= hobbies[i].yPos + 10 ){
          hobbies[i].c = color(255);
          if(squares.size() > 0){
            squares.get(i).displayTime();
          }
        } else {
          hobbies[i].c = colors[i];
        }
      }
      
     
};
   
};
