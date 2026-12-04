Star[] orbs = new Star[100];
Spaceship bob = new Spaceship();
ArrayList <Asteroid> ball = new ArrayList <Asteroid>();
ArrayList <Bullet> shots = new ArrayList <Bullet>();

public void setup() 
{
  size(400,400);
  background(0);
  for(int i=0;i<orbs.length;i++)
    orbs[i] = new Star();
  for(int i=0;i<10;i++)
    ball.add(new Asteroid());
}
public void draw() 
{
  background(0);
  for(int i=0;i<orbs.length;i++)
    orbs[i].show();
  bob.move();
  bob.show();

  // move and draw every bullet
  for(int i=0;i<shots.size();i++){
    shots.get(i).move();
    shots.get(i).show();
  }

  // asteroids
  for(int i=0;i<ball.size();i++){
    float d = dist((float)bob.getX(), (float)bob.getY(),
                   (float)ball.get(i).getX(), (float)ball.get(i).getY());
    if(d < 20){
      ball.remove(i);
      i--; // an item was removed, so step back to avoid skipping one
    }
    else{
      ball.get(i).move();
      ball.get(i).show();

      // loop inside a loop: check this asteroid against every bullet
      for(int j=0;j<shots.size();j++){
        float bd = dist((float)shots.get(j).getX(), (float)shots.get(j).getY(),
                        (float)ball.get(i).getX(), (float)ball.get(i).getY());
        if(bd < 15){
          ball.remove(i);
          shots.remove(j);
          i--;   // step back because the asteroid list shrank
          break; // stop the inner loop so we don't go out of bounds
        }
      }
    }
  }
}

public void keyPressed(){
 if(key == 'a') //Turn left
   bob.turn(-10);
 else if(key == 'd') //Turn right
   bob.turn(10);
 else if(key == 'w') // Accelerate
   bob.accelerate(0.2);
 else if(key == 's') //Slow DOWN
   bob.accelerate(-0.2);
 else if(key == 'f'){ //Hyperspace
   bob.hyperspace();
   for(int i=0;i<orbs.length;i++)
     orbs[i] = new Star();
 }
 else if(key == ' ') // Shoot Bullet
   shots.add(new Bullet(bob));
}
