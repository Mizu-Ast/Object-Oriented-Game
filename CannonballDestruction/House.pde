class House {
 //adding PVector to the houses
 PVector position;
 //declaring variables for the houses
 float size;
 boolean destroyed;
 
 //making the contructor for the houses
 House(float x, float y, float houseSize) {
   position = new PVector(x, y);
   size = houseSize;
   destroyed = false;
 }
 
 //marking the house when destroyed
 void destroy() {
   destroyed = true;
 }
 
 void update() {
   //LATER
 }
 
 void display() {
   //draws the house ONLY if it isnt destroyed
   if (!destroyed) {
     rectMode(CENTER);
     
     noStroke();
     fill(210, 170, 120);
     rect(position.x, position.y, size, size * 0.8);
     
     fill(130, 65, 45);
     triangle(
       position.x - size / 2,
       position.y - size * 0.4,
       position.x + size / 2,
       position.y - size * 0.4,
       position.x,
       position.y - size);
       
       rectMode(CORNER);
   }
 }
  
}
