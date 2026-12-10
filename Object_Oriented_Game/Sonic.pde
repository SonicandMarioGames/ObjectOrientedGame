class Sonic {

  PVector pos;  // Sonic's X and Y positions
  PVector vel;  // Sonic's X and Y velocity
  PVector accel;  // Sonic's X and Y acceleration

  boolean control = true;  // flag that allows Sonic to be controlled
  boolean ducking = false;  // turns true when the player holds down
  boolean spindash = false;  // flag for when Sonic's spindashing
  boolean chargeCooldown = false;  // flag that stops the player from holding SPACE to charge the Spindash
  boolean blastOff = false;  // flag for when Sonic is moving
  boolean airborne = false;  // flag for when Sonic isn't grounded
  boolean jumping = false;  // flag for when Sonic has jumped
  boolean aboveGap = false;  // flag for being above a pit
  boolean death = false;  // flag for dying sequence
  boolean deathRise = false;  // flag for Sonic rising during death
  boolean deathFall = false;  // flag for Sonic falling off the screen during death

  float minSpeed = 3;  // initial speed for Spindash
  float maxSpeed = 9.5;  // speed limit for Spindash
  float chargeSpeed = 0.5;  // amount to increment the Spindash speed by with each SPACE press
  float maxJumpHeight = 150;  // highest Y-position Sonic can reach while jumping
  float collX;
  float collY;
  float collXEnd;
  float collYEnd;

  int chargeResist; // how long the Spindash speed holds its new value before decreasing
  int spindashBuffer = 10;  // frames of buffer before the Spindash speed starts decreasing

  Sonic (float x, float y) {
    // initalize PVectors
    pos = new PVector(x, y);
    vel = new PVector(0, 0);
    accel = new PVector(0, 0);
  }

  void display () {
    if (pos.y > 230 && !death) {
      image(sonicFall[0], pos.x, pos.y);
    } else if (deathFall) {
      image(sonicDeath[1], pos.x, pos.y);
    } else if (deathRise) {
      image(sonicDeath[0], pos.x, pos.y);
      println(death);
    } else if (failure) {
      image(sonicIdle[2], pos.x, pos.y);
    } else if (victory) {
      image(sonicVictory[0], pos.x, pos.y);
    } else if (blastOff) {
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

  void update () {
    if (title) {
      control = false;
    }
    // hitbox
    collX = pos.x + 40;
    collY = pos.y + 38;
    collXEnd = pos.x + 97;
    collYEnd = pos.y + 97;

    if (chargeResist > 0) {
      chargeResist--;  // if charge resistance goes above zero, bring it back down
    }
    if (spindash && chargeResist == 0) {
      stage.accel.x -= 0.1;  // if spindashing and the charge resistance is over, decrease speed by 0.1
      if (stage.accel.x < minSpeed) {
        stage.accel.x = minSpeed;  // don't let speed go below 3
      }
    }
    if (victory) {
      control = false;  // if gameplay has been halted, remove control from Sonic
    }

    if (stage.pos.x < -2350 && !death) {
      if (pos.y > 227) {
        stage.pos.x = -2350;  // prevent Sonic from clipping through the right wall of the gap
      }
    }

    if (pos.y > height && !deathFall) {
      death();
    }

    // gravity
    if (aboveGap || airborne) {
      accel.y = 0.5;
      vel.y += accel.y;
      pos.y += vel.y;
    }
    if (blastOff || victory || failure) {
      if (pos.y < 227 || jumping) {
        airborne = true;  // set airborne to true
      } else if (!aboveGap) {
        if (!death) {
          pos.y = 227;  // snap to ground if y-position is lower than the ground
          airborne = false;  // set airborne to false
        }
      }
      if (jumping) {
        if (pos.y < maxJumpHeight) {
          jumping = false;  // if Sonic is going beyond his max jump height, bring him back down
          accel.y = 0.5;
          if (death) {
            deathRise = false;
            deathFall = true;
          }
        } else {
          vel.y = -8;  // otherwise, bring him up
          accel.y = 1;
        }
      }
      if (pos.y >= 227 && !jumping && !aboveGap) {
        if (!death) {
          vel.y = 0;  // if grounded, remove Y-speed
          accel.y = 0;
        }
      }
      if (stage.pos.x < -1607 && stage.pos.x > -2355) {
        aboveGap = true;
      } else {
        aboveGap = false;
      }
    }
  }

  void death () {
    control = false;
    blastOff = false;
    jumping = true;
    death = true;  // if Sonic hits the bottom of the screen, trigger death sequence
    deathRise = true;
    failure = true;
  }

  void inputs () {
    if (control) {
      if (key == 'S' || key == 's' || keyCode == DOWN) {
        ducking = true;  // set ducking flag to true if DOWN is pressed
      }
    }
    if (key == ' ') {
      if (ducking && !spindash) {
        spindash = true;  // start Spindash if SPACE is pressed while holding DOWN
        stage.accel.x = minSpeed;  // set stage acceleration to the initial Spindash speed
      } else if (spindash) {
        if (!chargeCooldown) {
          stage.accel.x += chargeSpeed;  // if charge cooldown is false, increment speed by the respective variable
          chargeResist = spindashBuffer;  // reset charge resistance (buffer before speed goes down)
          if (stage.accel.x > maxSpeed) {
            stage.accel.x = maxSpeed;  // cap the Spindash speed
          }
          chargeCooldown = true;  // set charge cooldown to true (prevents player from holding SPACE down to gain speed instantly)
        }
      } else if (blastOff) {
        if (!airborne) {
          if (!aboveGap) {
            jumping = true;  // allow Sonic to jump
          }
        }
      }
    }
  }

  void inputsReleased () {
    if (control) {
      if (key == 'S' || key == 's' || keyCode == DOWN) {
        ducking = false;  // stop ducking when letting go of DOWN
        if (spindash) {
          spindash = false;  // turn off Spindash flag
          blastOff = true;  // release Spindash
        }
      }
      if (key == ' ') {
        if (spindash) {
          chargeCooldown = false;  // letting go of SPACE allows the player to charge their Spindash again
        } else if (airborne && jumping) {
          jumping = false;  // if the player lets go of SPACE while jumping, turn jumping off
        }
      }
    }
  }
}
