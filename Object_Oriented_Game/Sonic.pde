class Sonic {

  PVector pos;  // Sonic's X and Y positions
  PVector vel;  // Sonic's X and Y velocity
  PVector accel;  // Sonic's X and Y acceleration

  boolean control = true;  // flag that allows Sonic to be controlled
  boolean ducking = false;  // turns true when the player holds down
  boolean spindash = false;  // flag for when Sonic's spindashing
  boolean chargeCooldown = false;  // flag that stops the player from holding SPACE to charge the Spindash
  boolean blastOff = false;  // flag for when Sonic is moving

  float maxSpeed = 50;  // speed limit for Spindash

  Sonic (float x, float y) {
    // initalize PVectors
    pos = new PVector(x, y);
    vel = new PVector(0, 0);
    accel = new PVector(0, 0);
  }

  void display () {
    if (blastOff) {
      image(sonicSpin[0], pos.x, pos.y + 10);
    } else if (!ducking) {
      image(sonicIdle[0], pos.x, pos.y);
    } else if (spindash) {
      image(sonicSpindash[0], pos.x, pos.y);
      image(spindashDust[0], pos.x - 2, pos.y + 12);
    } else {
      image(sonicDuck[1], pos.x, pos.y);
    }
  }

  void inputs () {
    if (control) {
      if (key == 'S' || key == 's' || keyCode == DOWN) {
        ducking = true;
      }
      if (key == ' ') {
        if (ducking && !spindash) {
          spindash = true;
          stage.accel.x = 5;
        } else if (spindash) {
          if (!chargeCooldown) {
            stage.accel.x += 5;
            if (stage.accel.x > maxSpeed) {
              stage.accel.x = maxSpeed;
            }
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
