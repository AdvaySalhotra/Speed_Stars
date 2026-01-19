PImage[] playerFrames = new PImage[2];
PImage[] botFrames = new PImage[2];
PImage bg;

private double startTime;
private double finishTime;


private int finishLine = 1230;

Ball player;
Ball[] bots;

private int cooldown = 50;
private int lastClick = 0;
 


private boolean raceStarted = false;
//private raceEnded = false;
private String winner = "";

void setup() {
  size(1500, 400);   // Set the window size to 600x40  0 pixels
  bg = loadImage("track.png");

  for (int i = 0; i < 2; i++) {
    playerFrames[i] = loadImage("runner" + (i+1) + ".png" );
    botFrames[i] = loadImage("bot" + (i+1) + ".png" );
  }

  player = new Ball(50, 0, 75, 50, 0, playerFrames);
  bots = new Ball[3];
  for (int i = 0; i < bots.length; i++) {

    bots[i] = new Ball(50, 100*i+100,75, random(30, 45), 25, botFrames);
  }
  //
}

void draw() {
  Boolean botWon = false;
  image(bg, 0, 0, 1500, 400);
  player.display();
  for (int i = 0; i < bots.length; i++) {
    bots[i].display();
    if (raceStarted) {
      bots[i].update();
    }
    if (bots[i].x >= finishLine) {
      botWon = true;
    }
  }


  if (player.x >= 1230 || botWon) {
    finishTime = millis();
    noLoop();
    if (!botWon) {
      winner = "Player won!" ;
    } else {
      winner = "Player lost!";
    }
  }

  if (!winner.equals("")) {
    fill(0, 0, 0);
    textSize(64);
    textAlign(CENTER, CENTER);
    text(winner, width/2, height/2);
    text("Race ended in " + ((finishTime - startTime)/1000) + " seconds", width/2, height/2 - 50);
  }
}

private Boolean wasLeft = false;

void restart() {
  raceStarted = false;
  winner = "";
  startTime = 0;
  
  player.x = 0;
  player.currentFrame = 0;
  
  for (int i = 0; i<3; i++) {
    bots[i].x = 0;
    bots[i].currentFrame = 0;
  }
  
  
  
}
  
void keyPressed() {
  
  
  
  if ((keyCode == LEFT || keyCode == RIGHT) && !raceStarted) {
    raceStarted = true;
    startTime = millis();
  }
  
  if (millis() - lastClick > cooldown) {
    if (keyCode == LEFT && !wasLeft ) {
      player.update();
      wasLeft = true;
      lastClick = millis();
    }
    else if (keyCode == RIGHT && wasLeft) {
      player.update();
      wasLeft = false;
      lastClick = millis();
    }
  } else {
    return;
    
  }
  
  if (key == 'r' ) {
    restart();
    return;
    
  }
  
 
  
  if (millis() - lastClick > cooldown)  {
    lastClick = 0;
    lastClick = millis(); 
    
    
  } else if (millis() - lastClick < cooldown) {
    return; 
  }
  
  
  
  
  
}
