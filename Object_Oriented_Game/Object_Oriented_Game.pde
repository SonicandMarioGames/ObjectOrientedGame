// Assignment

Sonic sonic;  // declare Sonic's class
Stage stage;  // declare stage's class
Hazard[] hazardObj;  // declare array for hazard class

int level;  // current stage ID
int textFlashTimer;  // timer for flashing text

boolean title = true;
boolean victory = false;
boolean failure = false;

// Sonic's PImage variables
PImage[] sonicIdle;
PImage[] sonicDuck;
PImage[] sonicSpindash;
PImage[] sonicSpin;
PImage[] sonicDeath;
PImage[] sonicVictory;
PImage[] sonicFall;
PImage[] spindashDust;

// The level's PImage variable
PImage[] zone;
PImage[] bg;
PImage[] flag;
PImage[] hazard;

PImage[] text;

void setup () {
  size(400, 400);  // define dimensions (400x400 pixels)
  noStroke();  // disable lines on shapes
  noSmooth();  // ensure any pixel art has no seams

  loadSprites();  // loads images from data folder to the PImage variables

  // loading objects from classes
  sonic = new Sonic(0, 227);  // constructing Sonic
  stage = new Stage(0, 327);  // constructing stage
  hazardObj = new Hazard[3];  // constructing hazards
  hazardObj[0] = new Hazard(1004, 271, 0);
  hazardObj[1] = new Hazard(2666, 271, 1);
}

void draw () {
  background(0, 147, 222);  // clear background each frame
  image(bg[0], stage.pos.x, stage.pos.y - 350);  // draw level background
  drawFlags();  // draw starting and finishing flags
  if (!sonic.death) {
    sonic.animate();  // if not dead, draw Sonic behind the stage
  }
  sonic.display();  // handles Sonic's animations
  sonic.update();  // handles Sonic's external flags
  hazardObj[0].display();
  hazardObj[0].collision();
  hazardObj[1].display();
  hazardObj[1].collision();
  stage.display();  // draw level map
  stage.update();  // handles movement through level
  if (sonic.death) {
    sonic.animate();  // if dead, draw Sonic infront of the stage
  }
  drawText();  // handles all the flashing text

  println(stage.pos.x);
}

void keyPressed () {
  sonic.inputs();
  if (keyCode == ENTER) {
    if (title) {
      title = false;  // if ENTER is pressed on the title screen, start the game
      sonic.control = true;  // give control to the player
    }
    if (victory || failure) {
      resetGame();  // if ENTER is pressed on any of the result screens, reset the game
    }
  }
}

void keyReleased () {
  sonic.inputsReleased();
}

void drawFlags () {
  if (level == 0) {
    image(flag[0], stage.pos.x + 107, stage.pos.y - 110); // draw starting flag
    image(flag[0], stage.pos.x + 4140, stage.pos.y - 110); // draw finishing flag
  }
}

void drawText () {
  if (textFlashTimer <= 30) {
    textFlashTimer++;  // increment timer for flashing text
    if (textFlashTimer > 30) {
      textFlashTimer = 0;  // reset to 0 after 30 frames
    }
  }
  if (title) {
    if (textFlashTimer >= 15) {
      imageMode(CENTER);
      image(text[0], width/2, 100);  // "START"
      imageMode(CORNER);
    }
  }
  if (failure) {
    if (sonic.death) {
      if (textFlashTimer >= 10) {
        imageMode(CENTER);
        image(text[1], width/2, height/2);  // "GAME OVER"
        imageMode(CORNER);
      }
    } else {
      if (textFlashTimer >= 10) {
        imageMode(CENTER);
        image(text[2], width/2, height/2);  // "TOO SLOW!!"
        imageMode(CORNER);
      }
    }
  }
  if (sonic.spindash) {
    if (stage.accel.x == sonic.maxSpeed) {
      if (textFlashTimer >= 10) {
        imageMode(CENTER);
        image(text[4], width/2, height/2);  // "READY"
        imageMode(CORNER);
      }
    } else {
      if (textFlashTimer >= 10) {
        imageMode(CENTER);
        image(text[3], width/2, height/2);  // "REV IT UP!!"
        imageMode(CORNER);
      }
    }
  }
  if (victory) {
    if (textFlashTimer >= 10) {
      imageMode(CENTER);
      image(text[5], width/2, height/2);  // "TOO COOL!!"
      imageMode(CORNER);
    }
  }
}

void resetGame () {
  failure = false;
  victory = false;

  stage.pos.x = 0;
  stage.vel.x = 0;
  stage.accel.x = 0;

  sonic.pos.x = 0;
  sonic.pos.y = 227;
  sonic.vel.x = 0;
  sonic.vel.y = 0;
  sonic.accel.x = 0;
  sonic.accel.y = 0;
  sonic.sonicAnimTimer = 0;

  sonic.control = true;
  sonic.airborne = false;
  sonic.jumping = false;
  sonic.aboveGap = false;
  sonic.death = false;
  sonic.deathRise = false;
  sonic.deathFall = false;
}

// loads images from data folder to the PImage variables
void loadSprites () {
  sonicIdle = new PImage[4];
  sonicIdle[0] = loadImage("sonic_idle_0.png");
  sonicIdle[1] = loadImage("sonic_idle_1.png");
  sonicIdle[2] = loadImage("sonic_idle_2.png");
  sonicIdle[3] = loadImage("sonic_idle_3.png");

  sonicDuck = new PImage[2];
  sonicDuck[0] = loadImage("sonic_duck_0.png");
  sonicDuck[1] = loadImage("sonic_duck_1.png");

  sonicSpindash = new PImage[10];
  sonicSpindash[0] = loadImage("sonic_spindash_0.png");
  sonicSpindash[1] = loadImage("sonic_spindash_1.png");
  sonicSpindash[2] = loadImage("sonic_spindash_0.png");
  sonicSpindash[3] = loadImage("sonic_spindash_2.png");
  sonicSpindash[4] = loadImage("sonic_spindash_0.png");
  sonicSpindash[5] = loadImage("sonic_spindash_3.png");
  sonicSpindash[6] = loadImage("sonic_spindash_0.png");
  sonicSpindash[7] = loadImage("sonic_spindash_4.png");
  sonicSpindash[8] = loadImage("sonic_spindash_0.png");
  sonicSpindash[9] = loadImage("sonic_spindash_5.png");

  sonicSpin = new PImage[5];
  sonicSpin[0] = loadImage("sonic_spin_0.png");
  sonicSpin[1] = loadImage("sonic_spin_1.png");
  sonicSpin[2] = loadImage("sonic_spin_2.png");
  sonicSpin[3] = loadImage("sonic_spin_3.png");
  sonicSpin[4] = loadImage("sonic_spin_4.png");

  sonicDeath = new PImage[2];
  sonicDeath[0] = loadImage("sonic_death_0.png");
  sonicDeath[1] = loadImage("sonic_death_1.png");

  sonicVictory = new PImage[2];
  sonicVictory[0] = loadImage("sonic_victory_0.png");
  sonicVictory[1] = loadImage("sonic_victory_1.png");

  sonicFall = new PImage[2];
  sonicFall[0] = loadImage("sonic_fall_0.png");
  sonicFall[1] = loadImage("sonic_fall_1.png");

  spindashDust = new PImage[7];
  spindashDust[0] = loadImage("spindash_dust_0.png");
  spindashDust[1] = loadImage("spindash_dust_1.png");
  spindashDust[2] = loadImage("spindash_dust_2.png");
  spindashDust[3] = loadImage("spindash_dust_3.png");
  spindashDust[4] = loadImage("spindash_dust_4.png");
  spindashDust[5] = loadImage("spindash_dust_5.png");
  spindashDust[6] = loadImage("spindash_dust_6.png");

  zone = new PImage[1];
  zone[0] = loadImage("map1.png");

  bg = new PImage[1];
  bg[0] = loadImage("bg1.png");

  flag = new PImage[2];
  flag[0] = loadImage("flag_0.png");
  flag[1] = loadImage("flag_1.png");

  hazard = new PImage[2];
  hazard[0] = loadImage("rock.png");
  hazard[1] = loadImage("spikes.png");

  text = new PImage[6];
  text[0] = loadImage("start.png");
  text[1] = loadImage("game_over.png");
  text[2] = loadImage("too_slow.png");
  text[3] = loadImage("rev_it_up.png");
  text[4] = loadImage("ready.png");
  text[5] = loadImage("too_cool.png");
}
