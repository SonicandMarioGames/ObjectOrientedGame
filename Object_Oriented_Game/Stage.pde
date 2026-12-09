class Stage {

  PVector pos; // Stage's X and Y positions
  PVector vel; // Stage's X and Y velocity
  PVector accel; // Stage's X and Y acceleration

  Stage (float x, float y) {
    // initalize PVectors
    pos = new PVector(x, y);
    vel = new PVector(0, 0);
    accel = new PVector(0, 0);
  }

  void display () {
    image(zone[level], pos.x, pos.y);  // draw level map at assigned coordinates
  }

  void update () {
    if (sonic.blastOff) {
      if (accel.x < 0) {
        accel.x = 0;
      }
      if (vel.x > 0) {
        accel.x -= 0.7;
      } else if (vel.x < 0) {
        vel.x = 0;
        accel.x = 0;
      }

      vel.add(accel);
      pos.sub(vel);

      if (pos.x < -4190) {
        pos.x = -4190;
      }
      if (vel.x == 0) {
        if (pos.x <= -3950) {
          victory = true;
          sonic.blastOff = false;
        } else {
          failure = true;
          sonic.blastOff = false;
        }
      }
    }
  }
}
