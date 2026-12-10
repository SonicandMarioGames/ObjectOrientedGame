class Hazard {

  PVector pos;
  PVector size;
  int type;  // 0 = rock, 1 = spikes
  float collX;

  Hazard (float x, float y, int givenType) {
    pos = new PVector(x, y);
    size = new PVector(0, 0);
    type = givenType;
    if (givenType == 0) {
      size.x = 96;
      size.y = 64;
    }
    if (givenType == 1) {
      size.x = 80;
      size.y = 64;
    }
  }

  void display () {
    collX = stage.pos.x + pos.x;
    if (type == 0) {
      image(hazard[0], collX, pos.y);
    }
    if (type == 1) {
      image(hazard[1], collX, pos.y);
    }
  }

  void collision () {
    if (!sonic.death) {
      if (collX <= sonic.collXEnd && collX >= sonic.collX && pos.y >= sonic.collY && pos.y <= sonic.collYEnd || collX + size.x <= sonic.collXEnd && collX + size.x >= sonic.collX && pos.y + size.y >= sonic.collY && pos.y + size.y <= sonic.collYEnd) {
        sonic.death();
      }
    }
  }
}
