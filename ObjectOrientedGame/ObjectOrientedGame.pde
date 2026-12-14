/*
  "Osu!" Inspired Object Oriented Game
  
  Written by Tristan Richardson
  
  A fun program that allows the user to play a game hevily inspired by "Osu!"
*/

//Import java sound library
import processing.sound.*;

float timeline = 0, previousTime = 0;
float mousePressTimeline = 0;

int currentNote = 0;

ArrayList<RegularNote> normalNoteList = new ArrayList<RegularNote>();
ArrayList<DragNote> dragNoteList = new ArrayList<DragNote>();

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
  
  size(1000,1000);
  frameRate(60);
  
  for (int i = 0; i < noteMap.length; i++)
  {
    if (noteMap[i][0] == 0)
    {
      normalNoteList.add(new RegularNote(new PVector(noteMap[i][1],noteMap[i][2]), noteMap[i][3], noteMap[i][4], noteMap[i][5], noteMap[i][6], i));
    }
    else
    {
      dragNoteList.add(new DragNote(new PVector(noteMap[i][1], noteMap[i][2]), new PVector(noteMap[i][3], noteMap[i][4]), new PVector(noteMap[i][5], noteMap[i][6]), new PVector(noteMap[i][7], noteMap[i][8]), noteMap[i][9]));
    }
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
  
  for (RegularNote note : normalNoteList)
  {
    note.CheckHit();
    note.Display();
  }
  
  for (DragNote note : dragNoteList)
  {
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
