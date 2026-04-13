//sliders
// Jack Feller
// April 10 2026

color darkSpruce = #244F26;

float sliderY;
float thickness;

void setup() {
  size(800, 600);
  strokeWeight(5);
  stroke(darkSpruce);
  fill(darkSpruce);
  sliderY = 400;
  thickness = 0;
}

void draw() {
  println(mouseX, mouseY);
  background(thickness);

  thickness = map(sliderY, 60, 540, 1, 15);

  strokeWeight(thickness);

  line(400, 60, 400, 540);
  circle(400, sliderY, 50);
}

void mouseDragged() {
  controlSlider();
}


void mouseReleased() {
  controlSlider();
}

void controlSlider() {
  if (mouseX > 375 && mouseX < 425 && mouseY > 60 && mouseY < 540) {
    sliderY = mouseY;
  }

  thickness = map(sliderY, 60, 540, 0, 255);
}
