int compassX;
int compassAngle;

void setup() {  //===============
  size(800, 600, P2D);
  compassX = 0;
  compassAngle = 0;
} //end Setup ===================

void draw() { //=================
  background(200);
  compass(compassX, 300, compassAngle);
  compassX = compassX + 5;
  compassAngle = compassAngle + 5;
  if (compassX > 1000) {
    compassX = -200;
  }
} //end draw ====================


//           Parameters   
void compass(int x, int y, int angle) { //==============
  pushMatrix();    //begin transformations
  translate(x, y);
  rotate(radians(angle));
  strokeWeight(0);

  //outer rings
  compassRing(200);
  compassRing(150);

  //directional spikes
  fill(0);
  drawSpikes(200);

  //inner rings
  compassRing(100);
  compassRing(50);

  popMatrix();
} // end Compass ================

// Draws a single compass ring with a shadow offset.
void compassRing(int diameter) {
  fill(0);
  ellipse(0, 0, diameter, diameter);
  fill(255);
  ellipse(4, 2, diameter, diameter);
}

// Draws the four directional spikes (N, E, S, W).
void drawSpikes(int spikeLength) {
  //north spike
  triangle(-10, 0, 0, -spikeLength, 10, 0);
  //east spike
  triangle(0, -10, spikeLength, 0, 0, 10);
  //south spike
  triangle(-10, 0, 0, spikeLength, 10, 0);
  //west spike
  triangle(0, -10, -spikeLength, 0, 0, 10);
}
