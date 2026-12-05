class Cannonball {
  //adding PVector to the ball / bomb
  PVector position;
  PVector previousPosition;
  PVector velocity;
  PVector acceleration;
  //variables
  float radius;
  
  //making constructor for the ball / bomb
  Cannonball(float x, float y, PVector startingVelocity) {
    position = new PVector(x, y);
    previousPosition = position.copy();
    velocity = startingVelocity.copy();
    acceleration = new PVector(0, 0.015);
    radius = 10;
  }
  
  
  void update(){
    
    previousPosition = position.copy();
    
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
    //this calculates the cannonballs path
    PVector path = PVector.sub(position, previousPosition);
    
    //finds the direction from the presvious position to the house
    PVector toHouse = PVector.sub(house.position, previousPosition);
    
    float pathLength = path.dot(path);
    float amount = 0;
    
    if (pathLength > 0) {
      amount = toHouse.dot(path) / pathLength;
    }
    
    //keeps the point within the path
    amount = constrain(amount, 0, 1);
    
    //this calculates the closest point to the house
    PVector closestPoint = PVector.add(previousPosition, PVector.mult(path, amount));
    
    //distance between path and house
    float distance = PVector.dist(closestPoint, house.position);
    
    //does the path overlap the house hitbox
    return distance < (house.size / 2) + radius;
  }
  
}
