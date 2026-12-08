// One AppUse object = one data item (one app on one day).
class AppUse {
  String date;
  String app;
  float minutes;
  int category;
  float x, y;
  float diameter;

  AppUse(String date, String app, float minutes) {
    this.date = date;
    this.app = app;
    this.minutes = minutes;
    this.category = categoryOf(app);
    this.diameter = sizeFor(minutes);
  }

  void display() {
    noStroke();
    fill(categoryColours[category], isUnderMouse() ? 255 : 200);
    circle(x, y, diameter);

    // Label the bigger circles with the first letter of the app
    if (diameter > 22) {
      fill(255);
      textAlign(CENTER, CENTER);
      textSize(diameter * 0.4);
      text(app.substring(0, 1), x, y - 1);
    }
  }

  boolean isUnderMouse() {
    return dist(mouseX, mouseY, x, y) < diameter / 2;
  }

  void showDetails() {
    String label = app + "  |  " + date + "  |  " + nf(minutes, 0, 1) + " min";
    textSize(13);
    float w = textWidth(label) + 16;
    float bx = constrain(mouseX + 12, 0, width - w);
    float by = mouseY - 30;
    fill(30, 230);
    noStroke();
    rect(bx, by, w, 24, 6);
    fill(255);
    textAlign(LEFT, CENTER);
    text(label, bx + 8, by + 12);
  }
}
