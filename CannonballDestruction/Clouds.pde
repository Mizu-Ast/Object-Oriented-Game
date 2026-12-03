class Cloud {
  //adding Pvectors to the cloud and add movement
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  //making constructor for the clouds
  Cloud(float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(0.5, 0);
    acceleration = new PVector(0.001, 0);
  }
  
  //updating the clouds movements
  void update() {
    velocity.add(acceleration);
    position.add(velocity);
    
    //move the clouds back when it reaches off screen
    if (position.x > width + 60) {
      position.x = -60;
      velocity.x = 0.5;
    }
  }
  
  //drawing clouds
  void display() {
    noStroke();
    fill(255);
    
    ellipse(position.x, position.y, 65, 40);
    ellipse(position.x - 25, position.y + 8, 45, 30);
    ellipse(position.x + 25, position.y + 8, 45, 30);
  }
}
