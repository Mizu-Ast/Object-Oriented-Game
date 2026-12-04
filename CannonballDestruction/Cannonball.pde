class Cannonball {
  //adding PVector to the ball / bomb
  PVector position;
  PVector velocity;
  PVector acceleration;
  //variables
  float radius;
  
  //making constructor for the ball / bomb
  Cannonball(float x, float y, PVector startingVelocity) {
    position = new PVector(x, y);
    velocity = startingVelocity.copy();
    acceleration = new PVector(0, 0.015);
    radius = 10;
  }
  
  
  void update(){
  velocity.add(acceleration);
  position.add(velocity);
}
  
  //drawing the cannonball
  void display() {
    noStroke();
    fill(45);
    ellipse(position.x, position.y, radius * 2, radius * 2);
  }
  
  //ignores the houses that are destroyed
  boolean checkCollision(House house) {
    if (house.destroyed) {
      return false;
    }
    
    //checking the ball distance to the house
    float distance = dist(position.x, position.y, house.position.x, house.position.y);
        
        return distance < (house.size / 2) + radius;
  }
  
}
