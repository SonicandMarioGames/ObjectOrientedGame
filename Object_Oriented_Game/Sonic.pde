class Sonic {
  PVector pos; // Sonic's X and Y positions
  PVector vel; // Sonic's X and Y velocity
  PVector accel; // Sonic's X and Y acceleration

  boolean control = true; // flag that allows Sonic to be controlled
  boolean ducking = false; // turns true when the player holds down
  boolean spindash = false; // flag for when Sonic's spindashing
  boolean chargeCooldown = false; // flag that stops the player from holding SPACE to charge the Spindash
  boolean blastOff = false; // flag for when Sonic is moving

  Sonic (float x, float y) {
    // initalize PVectors
    pos = new PVector(x, y);
    vel = new PVector(0, 0);
    accel = new PVector(0, 0);
  }

  void display () {
    if (!ducking) {
      fill(255);
    } else if (spindash) {
      fill(0, 255, 0);
    } else {
      fill(255, 0, 0);
    }
    rect(pos.x, pos.y, 32, 32);
  }

  void inputs () {
    if (control) {
      if (key == 'S' || key == 's' || keyCode == DOWN) {
        ducking = true;
      }
      if (key == ' ') {
        if (ducking && !spindash) {
          spindash = true;
          accel.x = 5;
        } else if (spindash) {
          if (!chargeCooldown) {
            accel.x += 5;
            chargeCooldown = true;
          }
        }
      }
    }
  }

  void inputsReleased () {
    if (control) {
      if (key == 'S' || key == 's' || keyCode == DOWN) {
        ducking = false;
        if (spindash) {
          spindash = false;
          blastOff = true;
        }
      }
      if (key == ' ') {
        if (spindash) {
          chargeCooldown = false;
        }
      }
    }
  }
}
