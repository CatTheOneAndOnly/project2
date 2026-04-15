int compassX;
float compassAngle;

void setup() {  //===============
  size(800, 600, P2D);
  compassX = 0;
  compassAngle = 0;
} //end Setup ===================

void draw() { //=================
  background(200);
  compass(compassX, 300, compassAngle);
  compassX = compassX + 5;
  // Rotation speed based on mouseX: further right = faster spin
  float speed = map(mouseX, 0, width, 0, 10);
  compassAngle = compassAngle + speed;
  if (compassX > 1000) {
    compassX = -200;
  }
} //end draw ====================


//           Parameters   
void compass(int x, int y, float angle) { //==============
  pushMatrix();    //begin transformations
  translate(x, y);
  rotate(radians(angle));
  strokeWeight(0);
  //fourth ring
  fill(0);
  ellipse(0, 0, 200, 200);
  fill(255);
  ellipse(4, 2, 200, 200);

  //third ring
  fill(0);
  ellipse (0, 0, 150, 150);
  fill(255);
  ellipse(4, 2, 150, 150);

  //north spike
  fill(0);
  triangle (-10, 0, 0, -200, 10, 0);

  //east spike
  triangle (0, -10, 200, 0, 0, 10);

  //south spike
  triangle (-10, 0, 0, 200, 10, 0);

  ///west spike
  triangle (0, -10, -200, 0, 0, 10);

  //second ring
  fill(0);
  ellipse(0, 0, 100, 100);
  fill(255);
  ellipse(4, 2, 100, 100);

  //center
  fill(0);
  ellipse(0, 0, 50, 50);
  fill(255);
  ellipse(4, 2, 50, 50);
  popMatrix();
} // end Compass ================
