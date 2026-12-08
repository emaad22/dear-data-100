// Dear Data 100 - My App Usage
// Each row of app_usage.csv becomes one AppUse object.
// Columns = days, circles = one app on one day,
// circle size = minutes used, colour = type of app.
// Hover over a circle to see its details.

Table usage;
ArrayList<AppUse> items = new ArrayList<AppUse>();
ArrayList<String> days = new ArrayList<String>();

String[] categories = { "Social", "Entertainment", "AI", "Food & shopping", "Money", "Other" };
color[] categoryColours;

float left = 60;
float right = 40;
float top = 150;

void setup() {
  size(1200, 680);
  textFont(createFont("SansSerif", 12));

  categoryColours = new color[] {
    color(232, 93, 117),   // Social
    color(245, 166, 35),   // Entertainment
    color(80, 160, 120),   // AI
    color(70, 130, 200),   // Food & shopping
    color(140, 100, 190),  // Money
    color(150, 150, 150)   // Other
  };

  usage = loadTable("app_usage.csv", "header");

  // Work out the list of days, in the order they appear
  for (TableRow row : usage.rows()) {
    String d = row.getString("date");
    if (!days.contains(d)) {
      days.add(d);
    }
  }

  // Create one object per observation
  float columnWidth = (width - left - right) / days.size();
  float[] nextY = new float[days.size()];
  for (int i = 0; i < nextY.length; i++) {
    nextY[i] = top + 40;
  }

  for (TableRow row : usage.rows()) {
    String d = row.getString("date");
    String app = row.getString("app");
    float minutes = row.getInt("seconds") / 60.0;

    AppUse a = new AppUse(d, app, minutes);

    int col = days.indexOf(d);
    a.x = left + columnWidth * col + columnWidth / 2;
    a.y = nextY[col] + a.diameter / 2;
    nextY[col] += a.diameter + 6;

    items.add(a);
  }
}

void draw() {
  background(250, 247, 240);
  drawTitle();
  drawDayLabels();

  AppUse hovered = null;
  for (AppUse a : items) {
    a.display();
    if (a.isUnderMouse()) {
      hovered = a;
    }
  }

  drawLegend();

  if (hovered != null) {
    hovered.showDetails();
  }
}

void drawTitle() {
  fill(30);
  textAlign(LEFT, BASELINE);
  textSize(28);
  text("Inside My Phone", left, 50);
  textSize(14);
  fill(80);
  text(items.size() + " observations from iPhone Screen Time  |  "
       + days.get(0) + " to " + days.get(days.size() - 1), left, 75);
  text("Each circle is one app on one day. Bigger circle = more minutes. Hover for details.", left, 97);
}

void drawDayLabels() {
  float columnWidth = (width - left - right) / days.size();
  textAlign(CENTER, BASELINE);
  textSize(11);
  for (int i = 0; i < days.size(); i++) {
    float x = left + columnWidth * i + columnWidth / 2;
    fill(90);
    text(shortDate(days.get(i)), x, top + 15);
    stroke(220);
    line(x, top + 25, x, height - 80);
  }
}

void drawLegend() {
  float x = left;
  float y = height - 45;
  textAlign(LEFT, CENTER);
  textSize(13);
  for (int i = 0; i < categories.length; i++) {
    noStroke();
    fill(categoryColours[i]);
    circle(x + 8, y, 16);
    fill(40);
    text(categories[i], x + 22, y);
    x += textWidth(categories[i]) + 55;
  }

  // Size key
  float[] keyMinutes = { 10, 60, 120 };
  x = width - right - 330;
  fill(40);
  text("Size:", x, y);
  x += 45;
  for (float m : keyMinutes) {
    float d = sizeFor(m);
    noFill();
    stroke(120);
    circle(x + d / 2, y, d);
    fill(40);
    text(int(m) + " min", x + d + 6, y);
    x += d + 60;
  }
}

// Circle size for a number of minutes.
// Area grows with minutes, so twice the area means twice the time.
float sizeFor(float minutes) {
  return max(6, sqrt(minutes) * 4.5);
}

// "2026-10-26" -> "26/10"
String shortDate(String d) {
  String[] parts = split(d, '-');
  return parts[2] + "/" + parts[1];
}

// Which category an app belongs to (index into categories)
int categoryOf(String app) {
  String[] social = { "TikTok", "Snapchat", "WhatsApp", "Messages", "Instagram" };
  String[] entertainment = { "YouTube", "Spotify", "Block Blast!", "Netflix", "ODEON" };
  String[] ai = { "ChatGPT", "Claude" };
  String[] food = { "Popeyes", "Just Eat", "Uber Eats", "Deliveroo", "Amazon", "Vinted", "DealsFinder UK" };
  String[] money = { "Lloyds", "Revolut", "Santander", "Monzo", "Lucid Trading" };

  if (contains(social, app)) return 0;
  if (contains(entertainment, app)) return 1;
  if (contains(ai, app)) return 2;
  if (contains(food, app)) return 3;
  if (contains(money, app)) return 4;
  return 5;
}

boolean contains(String[] list, String value) {
  for (String s : list) {
    if (s.equals(value)) return true;
  }
  return false;
}
