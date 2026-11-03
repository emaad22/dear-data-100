Table usage;

void setup() {
  size(1000, 850);
  background(245);

  usage = loadTable("app_usage.csv", "header");

  fill(30);
  textSize(26);
  text("My App Usage", 30, 40);

  textSize(14);
  text("26 October - 2 November 2026", 30, 65);
  text(usage.getRowCount() + " observations | Bar length shows minutes",
       30, 90);

  for (int i = 0; i < usage.getRowCount(); i++) {
    TableRow row = usage.getRow(i);

    String date = row.getString("date");
    String app = row.getString("app");
    float minutes = secondsToMinutes(row.getInt("seconds"));

    float y = 120 + i * 13;

    fill(30);
    textSize(11);
    text(date + "  " + app, 30, y + 10);

    fill(60, 140, 210);
    noStroke();
    rect(260, y, minutes * 2, 11);

    fill(30);
    text(nf(minutes, 0, 2), 270 + minutes * 2, y + 10);
  }
}

// Takes seconds as input and returns minutes.
float secondsToMinutes(int seconds) {
  return seconds / 60.0;
}
