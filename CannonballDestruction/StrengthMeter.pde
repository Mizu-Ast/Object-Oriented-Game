class StrengthMeter {
  //adding PVector for the meter
  PVector position;
  PVector velocity;
  PVector acceleration;
  
  //variables for the meter
  float indicatorY;
  float direction;
  boolean locked;
  float meterHeight;
  
  //making constructor for strength meter
  StrengthMeter(float x, float y) {
    position = new PVector(x, y);
    velocity = new PVector(0, 0);
    acceleration = new PVector(0, 0);
    
    meterHeight = 180;
    indicatorY = y + meterHeight;
    direction = -1;
    locked = false;
  }
  
  //updating the strength meter
  void update() {
    if(!locked) {
      indicatorY = indicatorY + (direction * 2);
      if (indicatorY <= position.y) {
        direction = 1;
      }
      
      if (indicatorY >= position.y + meterHeight) {
        direction = -1;
      }
    }
  }
  
  //locking or unlocking the meter indicator
  void toggleLock() {
    locked = !locked;
  }
  
  //drawing the strength meter
  void display() {
    //meter background
    noStroke();
    fill(60);
    rect(position.x, position.y, 22, meterHeight);
    
    //strength meter
    fill(255, 200, 50);
    rect(position.x, indicatorY, 30, 8);
  }
  
}
