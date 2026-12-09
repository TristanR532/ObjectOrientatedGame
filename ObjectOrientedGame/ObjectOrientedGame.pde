import processing.sound.*;

float timeline = 0, previousTime = 0;
float mousePressTimeline = 0;

int currentNote = 0;

ArrayList<RegularNote> noteList = new ArrayList<RegularNote>();

PImage normalNote_Off, normalNote_On, arrow;

Arrow globalArrow;

SoundFile mainTrack;

void setup()
{
  normalNote_Off = loadImage("Assets/RegularNote_Off.png");
  normalNote_On = loadImage("Assets/RegularNote_On.png");
  arrow = loadImage("Assets/Arrow.png");
  
  mainTrack = new SoundFile(this, "Assets/ReachOutToTheTruth(Edit).wav");
  
  imageMode(CENTER);
  
  size(400,400);
  frameRate(60);
  
  for (int i = 0; i < regularNoteMap.length; i++)
  {
    noteList.add(new RegularNote(new PVector(regularNoteMap[i][1],regularNoteMap[i][2]), regularNoteMap[i][3], regularNoteMap[i][4], regularNoteMap[i][5], regularNoteMap[i][6], i));
  }
  
  globalArrow = new Arrow();
  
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
  
  background(200);
  
  for (RegularNote note : noteList)
  {
    note.CheckHit();
    note.Display();
  }
  
  globalArrow.updatePosition();
  globalArrow.drawArrow();
}

void mousePressed()
{
  mousePressTimeline = timeline;
}

void mouseReleased()
{
  
}
