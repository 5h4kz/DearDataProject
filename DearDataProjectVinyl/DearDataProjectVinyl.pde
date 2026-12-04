int rotation;

boolean spin = true;


Song [] songs = new Song[100];


Table musicData;


void setup() {


  size(800, 800);
  rotation = 0;


  musicData = loadTable("MusicData.csv", "header");


for (int i = 0; i < 100; i ++){

  TableRow row = musicData.getRow(i);

  String name = row.getString("Song");
  String mood = row.getString("Mood"); 
  String genre = row.getString("Genre");
  int duration = row.getInt("Duration");
  float radius = random(110,280);
  float angle = random(0,TWO_PI);
  songs[i] = new Song(name, mood, genre, duration, radius, angle);
  
  

}

}

void draw(){
  
  noStroke();
  background(35,35,40);
  
  
  rectMode(CENTER);
  fill(65,65,70);
  rect(width/2,height/2,700,700);
  

  fill(15,15,18);
  noStroke();
  ellipseMode(CENTER);
  ellipse(width/2,height/2,580,580);
  
  
  noFill();
  strokeWeight(1);
  stroke(255);
  for(int r = 560; r > 200; r -= 20){
    ellipse(width/2,height/2,r,r);
  }


  pushMatrix();

  translate(width/2, height/2);
  rotate(radians(rotation%360));


  noStroke();
  fill(219,13, 13);
  ellipse(0,0,200,200);

  
  fill(255);
  textSize(20);
  textAlign(CENTER,CENTER);
  text("My Music Vinyl",0,-50);


  for (int n=0; n<songs.length; n++){
   songs[n].displaySong();
  }


  popMatrix();


  fill(255);
  ellipse(width/2,height/2,50,50);


  fill(30);
  ellipse(650,150,100,100);


  fill(150);
  ellipse(650,150,50,50);


  stroke(#FAD100);
  strokeWeight(10);
  line(650,150,650,330);
  line(650,330,610,430);


  stroke(#767468);
  strokeWeight(18);
  line(610,430,550,470);


  noStroke();
  fill(200);
  ellipse(550,470,5,5);


  if(spin == true){
    rotation ++;
  }

}

void keyPressed(){
  if (key == ' '){
    spin = !spin;
  }
}
