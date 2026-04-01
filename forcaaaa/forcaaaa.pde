String palavra, dica, tema;
char[] exibicao;

String[][] lista;

String[][] frutas = {
  {"ABACAXI","Fruta tropical"},
  {"BANANA","Fruta amarela"},
  {"MANGA","Fruta doce"},
  {"CAJU","Fruta ligada à castanha"},
  {"MELAO","Fruta doce com casca dura"},
  {"MACA","pode ser vermelha ou verde"},
};

String[][] animais = {
  {"GATO","Animal doméstico"},
  {"ELEFANTE","Tem tromba"},
  {"LEAO","Rei da selva"},
  {"MACACO","Gosta de subir em árvores"},
  {"PORCO","Animal de fazenda"},
  {"PATO","Nada e anda"}
};

ArrayList<Character> usadas = new ArrayList<Character>();

int erros = 0, pontos = 0;
boolean menu = true, fim = false;

void setup(){
  size(800,600);
  textAlign(CENTER,CENTER);
}

void draw(){
  background(240);

  if(menu){
    fill(0);
    textSize(40);
    text("FORCA", width/2, 150);

    fill(200);
    rect(width/2-100,250,200,50,10);
    rect(width/2-100,320,200,50,10);

    fill(0);
    textSize(20);
    text("FRUTAS", width/2,275);
    text("ANIMAIS", width/2,345);
  }else{

    String txt="";
    for(char c:exibicao) txt+=c+" ";
    textSize(30);
    fill(0);
    text(txt, width/2,300);

    textSize(16);
    text("Tema: "+tema, width/2,30);
    text("Dica: "+dica, width/2,50);
    text("Pontos: "+pontos, width-80,30);

    for(int i=0;i<26;i++){
      char l = char('A'+i);
      int x=50+(i%13)*50;
      int y=400+(i/13)*50;

      if(usadas.contains(l)){
        fill(palavra.indexOf(l)>=0 ? color(100,200,100) : color(200,100,100));
      }else fill(220);

      rect(x,y,40,40,8);
      fill(0);
      text(l,x+20,y+20);
    }

    line(200,300,300,300);
    line(250,300,250,100);
    line(250,100,350,100);
    line(350,100,350,130);

    if(erros>0) ellipse(350,150,40,40);
    if(erros>1) line(350,170,350,230);
    if(erros>2) line(350,180,320,210);
    if(erros>3) line(350,180,380,210);
    if(erros>4) line(350,230,320,260);
    if(erros>5) line(350,230,380,260);

    // fim
    if(fim){
      textSize(25);
      text(erros>=6 ? "Perdeu: "+palavra : "Ganhou!", width/2,200);
      textSize(16);
      text("Clique para próxima palavra", width/2,230);
    }
  }
}

void mousePressed(){

  if(menu){
    if(mouseY>250 && mouseY<300) iniciar(frutas,"FRUTAS");
    if(mouseY>320 && mouseY<370) iniciar(animais,"ANIMAIS");
    return;
  }

  if(fim){
    iniciarJogo();
    return;
  }

  for(int i=0;i<26;i++){
    char l = char('A'+i);
    int x=50+(i%13)*50;
    int y=400+(i/13)*50;

    if(mouseX>x && mouseX<x+40 && mouseY>y && mouseY<y+40){
      if(!usadas.contains(l)) testar(l);
    }
  }
}

void iniciar(String[][] t, String nome){
  lista = t;
  tema = nome;
  menu = false;
  iniciarJogo();
}

void iniciarJogo(){
  int i=int(random(lista.length));
  palavra = lista[i][0];
  dica = lista[i][1];

  exibicao = new char[palavra.length()];
  for(int j=0;j<exibicao.length;j++) exibicao[j]='_';

  usadas.clear();
  erros=0;
  fim=false;
}

void testar(char l){
  usadas.add(l);

  boolean ok=false;

  for(int i=0;i<palavra.length();i++){
    if(palavra.charAt(i)==l){
      exibicao[i]=l;
      ok=true;
    }
  }

  if(ok) pontos+=10;
  else erros++;

  boolean ganhou=true;
  for(char c:exibicao) if(c=='_') ganhou=false;

  if(ganhou || erros>=6) fim=true;
}
