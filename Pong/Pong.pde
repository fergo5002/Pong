  final int SCREENX = 640;
  final int SCREENY = 480;
  final int PADDLEHEIGHT = 15;
  final int PADDLEWIDTH = 50;
  final int MARGIN = 40;
  final int RADIUS = 12;
  
  
  
  
 PFont endFont;
 PFont livesFont;
 Player computer;
 Player thePlayer;
Ball theBall;
void settings()
{
size(SCREENX, SCREENY);
}
void setup()
{
  endFont = loadFont("Arial-BoldMT-32.vlw");
  livesFont = loadFont("Arial-BoldMT-18.vlw");
thePlayer = new Player(SCREENY-MARGIN-PADDLEHEIGHT);
computer = new Player(MARGIN);
theBall = new Ball();
ellipseMode(RADIUS);
}
void draw() 
{
  background(0);
  thePlayer.move(mouseX);
  computer.moveComputer(theBall.x, theBall);

  theBall.move();
  theBall.playerCollide(thePlayer);
  theBall.computerCollide(computer);
  theBall.wallCollide();

  computer.draw();
  thePlayer.draw();
  theBall.draw();

  thePlayer.modifyLives(theBall);
  theBall.ballReset(thePlayer);
  
}
