class Bullet extends Floater
{
  public Bullet(Spaceship theShip){
    myCenterX = theShip.getX();
    myCenterY = theShip.getY();
    myXspeed = theShip.getmyXspeed();
    myYspeed = theShip.getmyYspeed();
    myPointDirection = theShip.getPointDirection();
    myColor = color(0, 0, 255);
    accelerate(6.0);
  }

  public void show(){
    fill(myColor);
    stroke(myColor);
    ellipse((float)myCenterX, (float)myCenterY, 10, 10);
  }

  public double getX(){ return myCenterX; }
  public double getY(){ return myCenterY; }
}
