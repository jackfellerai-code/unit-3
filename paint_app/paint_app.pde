// Paint App
// Jack Feller

color ash = #BCABAE;
color onyx = #0F0F0F;
color graphite = #2D2E2E;
color grey = #716969;
color white = #FBFBFB;

color selectedColor;

void setup() {
  size(800, 600);
  strokeWeight(3);
  selectedColor = grey;
}

void draw() {
  background(onyx);

  // Big display box
  tactile(200, 25, 400, 400);
  fill(selectedColor);
  square(200, 25, 400);

  // Three color blocks at bottom
  drawBlock(110, 480, 80, grey);
  drawBlock(310, 480, 80, graphite);
  drawBlock(510, 480, 80, onyx);
}

void tactile(int x, int y, int w, int h) {
  if (mouseX > x && mouseX < x + w && mouseY > y && mouseY < y + h) {
    stroke(ash);
  } else {
    stroke(white);
  }
}

void drawBlock(int x, int y, int size, color c) {
  tactile(x, y, size, size);
  fill(c);
  rect(x, y, size, size);
}

void mouseReleased() {
  if (mouseX > 110 && mouseX < 190 && mouseY > 480 && mouseY < 560) {
    selectedColor = grey;
  }
  if (mouseX > 310 && mouseX < 390 && mouseY > 480 && mouseY < 560) {
    selectedColor = graphite;
  }
  if (mouseX > 510 && mouseX < 590 && mouseY > 480 && mouseY < 560) {
    selectedColor = onyx;
  }
}

 // if (dist(700, 500, mouseX, mouseY) < 50) {
   // selectedColor = onyx;
  //}  
    
 //if (dist(400, 500, mouseX, mouseY) < 50) {
   // selectedColor = graphite;
  //}  
    
//if (dist(100, 500, mouseX, mouseY) < 50) {
 //   selectedColor = grey;
//  }  
