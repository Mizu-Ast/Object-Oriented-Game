class Cannon {
  //adding PVector to the cannon
  PVector position;
  PVector velocity;
  PVector acceleration;
  //variable for the cannon's aiming
  float aimAngle;
  
  //making constructor for the cannon
  Cannon(float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
    aimAngle = radians(-45);
  }
  
  //updating the cannons aim
  void update() {
    //mouse moves the cannons aim
    float mousePosition = constrain(mouseY, 0, height);
    aimAngle = map(mousePosition, 0, height, radians(-70), radians(-15));
  }
  
  //drawing the cannon with rotation, push and pop matrix
  void display() {
    pushMatrix();
    translate(position.x, position.y);
    rotate(aimAngle);
    
    //making the cannon barrel
    rectMode(CENTER);
    noStroke();
    fill(90);
    rect(20, 0, 65, 22);
    
    //making the barrel opening
    fill(45);
    ellipse(53, 0, 18, 22);
    popMatrix();
    
    //making the base of the cannon
    fill(100);
    ellipse(position.x, position.y, 55, 30);
    
    fill(60);
    ellipse(position.x, position.y + 10, 35, 15);
  }
}
