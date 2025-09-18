 class Player
  {
    float computerSpeed = 2.5;
    float xPosition; int yPosition; 
    color paddleColor = color(255);
    int computerLives = 3; int playerLives = 3;
    
    Player(int screenY)
    {
      xPosition = SCREENX/2;
      yPosition = screenY;
    }
    
    void move(int x)
    {
    if (x > SCREENX - PADDLEWIDTH )
    {
      xPosition = SCREENX - PADDLEWIDTH;
    }
    else
    {
      xPosition = x;
    }
    }
    
    void moveComputer(float ballPosition, Ball Ball)
    {
      if (xPosition < ballPosition)
      {
        xPosition = xPosition + computerSpeed;
      }
      else if (xPosition+PADDLEWIDTH > ballPosition)
      {
         xPosition = xPosition - computerSpeed;
      }
       if (xPosition >= SCREENX - PADDLEWIDTH )
    {
      xPosition = SCREENX - PADDLEWIDTH;
    }
    else if(xPosition <= 0)
    {
      xPosition = 0;
    }
    else if (Ball.dx == 0 && Ball.dy ==0)
    {
      xPosition = SCREENX/2;
    }
    
    }
    
    boolean modifyLives(Ball Ball)
    {
       fill(0, 0, 255);
      textFont(livesFont);
      text("Computer Lives: "+computerLives, 20, 20);
      text("Player Lives: "+playerLives, 20, SCREENY-20);
      text("Current Speed: "+Ball.dx, 20, 40);
      if (Ball.y <= 0)
      {
        computerLives -= 1;
      }
     else if (Ball.y >= SCREENY)
     {
       playerLives -= 1;
     }
     else if (playerLives <= 0)
     {
       fill(255, 0, 0);
       textFont(endFont);
       text("GAME OVER", SCREENX/2-70, SCREENY/2-10);
       return true;
     }
     else if (computerLives <= 0)
     {
       fill(0, 255, 0);
       textFont(endFont);
       text("VICTORY ROYALE", SCREENX/2-70, SCREENY/2-10);
       return true;
     }
     else if((mousePressed && computerLives <= 0) || (playerLives <= 0))
     {
       playerLives = 3;
       computerLives = 3;
     }
     return false;
     
     
    }
      
    void draw() 
    {  
      fill (paddleColor);
      rect(xPosition, yPosition, PADDLEWIDTH, PADDLEHEIGHT);
    }
    
    
  }
