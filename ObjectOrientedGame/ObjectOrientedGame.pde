import processing.sound.*;

float timeline = 0, previousTime = 0;
float mousePressTimeline = 0;

ArrayList<RegularNote> noteList = new ArrayList<RegularNote>();

PImage normalNote_Off, normalNote_On, arrow;

SoundFile mainTrack;

void setup()
{
  normalNote_Off = loadImage("Assets/RegularNote_Off.png");
  normalNote_On = loadImage("Assets/RegularNote_On.png");
  arrow = loadImage("Assets/Arrow.png");
  
  mainTrack = new SoundFile(this, "Assets/ReachOutToTheTruth(Edit).wav");
  
  size(400,400);
  frameRate(60);
  
  for (int i = 0; i < 4; i++)
  {
    noteList.add(new RegularNote(new PVector(20 + i*100,200), 5 + i*.5, 150,  50));
  }
  
  mainTrack.play();
}

void UpdateTimeline()
{
  timeline += (millis() - previousTime)/1000.0;
  
  previousTime = millis();
}

void draw()
{
  UpdateTimeline();
  
  background(30);
  
  for (RegularNote note : noteList)
  {
    note.CheckHit();
    note.Display();
  }
  
  stroke(255);
  drawDottedLine(150 + sin(frameCount/64.0)*100,300,350,300  + sin(frameCount/20.0)*20, 2, sin(frameCount/50.0)*30 + 35, sin(frameCount/80.0)*10 + 15, -frameCount);
}

void mousePressed()
{
  mousePressTimeline = timeline;
}

void mouseReleased()
{
  
}
