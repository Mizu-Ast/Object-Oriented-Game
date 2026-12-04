Cannon cannon;
StrengthMeter strengthMeter;
ArrayList<Cloud> clouds;

void setup() {
  size(800, 500);
  
  //making an arraylist for the clouds
  clouds = new ArrayList<Cloud>();
  
  //putting clouds in different starting positions
  clouds.add(new Cloud(100, 90));
  clouds.add(new Cloud(350, 140));
  clouds.add(new Cloud(600, 75));
  clouds.add(new Cloud(750, 170));
  
  //making the cannon and strength meter
  cannon = new Cannon(110, 410);
  strengthMeter = new StrengthMeter(35, 150);
}

void draw() {
  background(129, 237, 255);
  
  //draw landscape
  drawLandscape();
  
  //update and display all clouds
  for (int i = 0; i < clouds.size(); i++) {
    clouds.get(i).update();
    clouds.get(i).display();
  }
  
  //update and display cannon
  cannon.update();
  cannon.display();
  
  //update and display strength meter
  strengthMeter.update();
  strengthMeter.display();
  
}

void drawLandscape() {
  //drawing hills
  noStroke();
  fill(100, 180, 110);
  ellipse(150, 470, 400, 180);
  ellipse(500, 470, 500, 200);
  ellipse(850, 470, 400, 180);
  
  //drawing the ground
  fill(75, 145, 75);
  rect(0, 420, width, 80);
}

//space lcoks onto the strength meter
void keyPressed() {
  if (key == ' ') {
    strengthMeter.toggleLock();
  }
}
