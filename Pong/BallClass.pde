class Ball
  {
    float x; float y;
    float dx; float dy;
    int radius;
    int ballColorX = 255;
    color ballColor = color(ballColorX, 0, 0);
    
    Ball()
    {
      x = random(SCREENX/4, SCREENX/2); 
      y = random(SCREENY/4, SCREENY/2); 
      dx = random(-3, 3);
      dy = random(2, 3);
      radius= 12; 
    }
     void move()
     { 
      x = x+dx;
      y = y+dy;
     }
     
  void draw()
  {
  fill(ballColor);
  ellipse(x, y, radius, radius);
  }
  
  void playerCollide(Player Player)
  {
    if (
        y + radius >= Player.yPosition &&  
        y - radius <= Player.yPosition + PADDLEHEIGHT && 
        x + radius >= Player.xPosition && 
        x - radius <= Player.xPosition + PADDLEWIDTH  ) 
    {  
        println("collided!");
        dy = -dy;
        dy *= 1.15;
        Player.computerSpeed *= 1.10;
        if (x+(radius/2) >= (Player.xPosition+PADDLEWIDTH/3) && (x+(radius/2) <= (Player.xPosition+PADDLEWIDTH/1.66)))
        {
          dx /= 2;
        }
        else if(x >= (Player.xPosition+PADDLEWIDTH/1.66) && dx >= 0)
        {
          dx = -dx;
          dx *= 1.25;
        }
        else if (x+radius/2 <= (Player.xPosition+PADDLEWIDTH) && dx <= 0)
        {
          dx = -dx;
          dx *= 1.25;
        }
 
   
        float speedIncreaseFactor = 1.05; 
        dx *= speedIncreaseFactor;
        dy *= speedIncreaseFactor;
    }
}

void computerCollide(Player Player) {
    if (
       y+radius >= Player.yPosition &&
       y-radius-4 <= Player.yPosition &&
       x+radius >= Player.xPosition &&
       x-radius <= Player.xPosition+PADDLEWIDTH) 
     {  
        println("collided with computer!");
        if (x+(radius/2) >= (Player.xPosition+PADDLEWIDTH/3) && (x+(radius/2) <= (Player.xPosition+PADDLEWIDTH/1.66)))
        {
          dx /= 2;
          dy = -dy;
        }
        else if(x >= (Player.xPosition+PADDLEWIDTH) && dx >= 0)
        {
          Math.abs(dx);
          dx *= 1.10;
          dy = -dy;
        }
        else if (x+radius/2 <= (Player.xPosition+PADDLEWIDTH) && dx <= 0)
        {
          dx = -dx;
          dx *= 1.10;
          dy = -dy;
        }
        else
        {
          dy = -dy;
        }
        
       
        float speedIncreaseFactor = 1.05;
        dx *= speedIncreaseFactor;
        dy *= speedIncreaseFactor;

    }
}



void wallCollide()
 {  
    if(x <= 0)
    {
      dx = -dx;
    }
     else if ((x + radius) >= SCREENX)
     {
       dx = -dx;
     }
     else if ((y - radius <= 0))
     {
       println("nice job  lil bruzz");
     }
     else if( y - radius >= SCREENY)
     {
       
       println("game over buddy");
     }
 }

void ballReset(Player Player)
{
   if (y <= 0 || y >= SCREENY) 
   {
     
     dx = 0;
     dy = 0;
     x = SCREENX / 2;
     y = SCREENY / 2;
     ballColorX = 0;
   }
   
   if (mousePressed && (dx == 0 && dy ==0))
   {
     x = SCREENX/2;
     y = SCREENY/2;
     dx = random(-4, 4);
     dy = random(2, 4);
     ballColorX = 255;
     if(Player.playerLives <= 0 || Player.computerLives <= 0)
     {
       Player.playerLives =3;
       Player.computerLives =3;
     }
   }  
}

  

  }
