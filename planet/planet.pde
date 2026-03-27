ArrayList<Circle> CircleList = new ArrayList<Circle>();
int CircleNumber = 600;
void setup() {
  size(800, 800, P3D);
  noStroke();
  fill(220);
  for (int i = 0; i<CircleNumber; i++) {
    CircleList.add(new Circle(random(width), random(height), random(1, 20), random(0.2, 10), random(-300, -20)));
  }
}

void draw() {
  background(20);
  for (int i = CircleList.size()-1; i>=0; i--) {
    pushMatrix();
    CircleList.get(i).move();
    CircleList.get(i).display();
    popMatrix();
    if (CircleList.get(i).z > 20) {
      CircleList.remove(i);
      CircleList.add(new Circle(random(width), random(height), random(1, 20), random(0.8, 3), random(-300, -20)));
    }
  }
}
class Circle {
  float x;
  float y;
  float z;
  float r;
  float v;
  Circle(float _x, float _y, float _r, float _v, float _z) {
    x = _x;
    y = _y;
    z = _z;
    r = _r;
    v = _v;
  }
  void display() {
    circle(0, 0, r * 2);
  }
  void move() {
    translate(x, y, z);
    z+=v;
  }
}
