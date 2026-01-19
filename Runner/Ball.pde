class Ball {
  
  
  PImage[] frames; 
  private int currentFrame = 0; 
  private float x, y;      
  private float radius;        
  private float xSpeed;  
  private int my_delay;
 
  Ball(float startX, float startY, float r, float xS, int my_delay, PImage[] frames) {
    x = startX;
    y = startY;
    radius = r;
    xSpeed = xS;
    this.frames = frames;
    this.my_delay = my_delay;
  }

  void update() {
    x += xSpeed;
   
    
    currentFrame = (currentFrame + 1)%frames.length;
  }

  void display() {
    
    image(frames[currentFrame],x,y,radius*2,radius*2);
    delay(my_delay);
  }
}

//done
