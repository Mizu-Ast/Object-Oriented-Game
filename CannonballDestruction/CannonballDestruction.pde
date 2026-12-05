Cannon cannon;
StrengthMeter strengthMeter;
ArrayList<Cloud> clouds;
ArrayList<House> houses;
ArrayList<Cannonball> cannonballs;

//timer and progress for game
int gameStartTime;
int timeLimit = 60;
int secondsRemaining;
int destroyedHouses;

//win/loss
boolean gameOver = false;
boolean playerWin = false;

void setup() {
  size(800, 500);
  gameReset();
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
  if (!gameOver) {
  cannon.update();
  }
  cannon.display();
  
  //update and display strength meter
  if (!gameOver) {
  strengthMeter.update();
  }
  strengthMeter.display();
  
  //update and display of the houses
  for (int i = 0; i < houses.size(); i++) {
    if (!gameOver) {
    houses.get(i).update();
    }
    houses.get(i).display();
  }
  
  //update and check every cannonball
  for (int i = cannonballs.size() - 1; i >= 0; i--) {
    Cannonball ball = cannonballs.get(i);
    
    if (!gameOver) {
    ball.update();
    }
    
    boolean hitHouse = false;
    
    //checking the cannonball against the houses
    for (int j = 0; j < houses.size(); j++) {
      House house = houses.get(j);
      
      //destroys the house after the collision
      if (ball.checkCollision(house)) {
        house.destroy();
        hitHouse = true;
        break;
      }
    }
 
  //deletes the cannonballs that hit a house or leaves the canvas
  if (hitHouse || ball.position.x < -50 || ball.position.x > width + 50 || ball.position.y < -50 || ball.position.y > height + 50) {
    cannonballs.remove(i);
    
    //displays the cannonball if its active
    } else {
      ball.display();
    }
  }
  if (!gameOver) {
  updateGameTimer();
  }
  
  displayTEXT();
  displayGameOver();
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
  //key to reset the game either from winning or lossing
  if (gameOver) {
    if (key == 'r' || key == 'R') {
      gameReset();
    }
    
    return;
  }
  
  
  if (key == ' ') {
    strengthMeter.toggleLock();
  }
  
  //shoots teh cannonball when ENTER is press and the meter is locked
  if (keyCode == ENTER || keyCode == RETURN) {
    if (strengthMeter.locked) {
      shootCannonball();
      
      //unlocks the meter for the next cannonball shot
      strengthMeter.toggleLock();
    }
  }
}

void shootCannonball() {
  
  //cannonbal stating position
  float startX = cannon.position.x + 40;
  float startY = cannon.position.y;
  
  //calculating the shooting strength
  float strength = map(strengthMeter.indicatorY, strengthMeter.position.y, strengthMeter.position.y + strengthMeter.meterHeight, 14, 5);
  
  //puts a direction based on the aim angle
  PVector startingVelocity = PVector.fromAngle(cannon.aimAngle);
  
  //adds the shooting strength
  startingVelocity.mult(strength);
  
  //makes a new cannonball
  Cannonball ball = new Cannonball(startX, startY, startingVelocity);
  
  //adding the new cannonball to the arraylist
  cannonballs.add(ball);
}

//updates the timer and counts the houses destroyed
void updateGameTimer() {
  int elapsedTime = (millis() - gameStartTime) / 1000;
  secondsRemaining = max(0, timeLimit - elapsedTime);
  
  destroyedHouses = 0;
  
  for (int i = 0; i < houses.size(); i++) {
    if (houses.get(i).destroyed) {
      destroyedHouses++;
    }
  }
  
  //checking to see if the houses were all destroyed
  if (destroyedHouses == houses.size()) {
    gameOver = true;
    playerWin = true;
  }
  
  //also checking for the timer to reach 0
  else if (secondsRemaining <= 0) {
    gameOver = true;
    playerWin = false;
  }
}

// timer and house counter
void displayTEXT() {
  fill(0);
  textSize(18);
  textAlign(LEFT, TOP);
  
  text("Time: " + secondsRemaining + " | Houses: " + destroyedHouses + "/3", 20, 20);
}

// show the gameover message when game finishes
void displayGameOver() {
  if (gameOver) {
    fill(0, 180);
    rectMode(CORNER);
    rect(0, 0, width, height);
    
    fill(255);
    textAlign(CENTER, CENTER);
    textSize(36);
    text((playerWin ? "YOU WIN!" : "TIME'S UP! YOU LOSE!") + "\nPress R to restart", width / 2, height / 2);
  }
}

//restarting the game assets and creating them again
void gameReset() {
  
  //this all used to be in setup but now moved in here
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
  
  //making the houses and cannonball
  houses = new ArrayList<House>();
  cannonballs = new ArrayList<Cannonball>();
  
  houses.add(new House(350, 390, 70));
  houses.add(new House(520, 390, 70));
  houses.add(new House(690, 390, 70));
  
  gameStartTime = millis();
  secondsRemaining = timeLimit;
  destroyedHouses = 0; 
  
  gameOver = false;
  playerWin = false;
  
}
