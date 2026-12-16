/*
  "Osu!" Inspired Object Oriented Game
  
  Written by Tristan Richardson
  
  A fun program that allows the user to play a game hevily inspired by "Osu!"
*/

//Import java sound library
import processing.sound.*;

boolean gameActive, mouseHeld, clickedPastFrame;

float timeline = 0, previousTime = 0;
float mousePressTimeline = 0;

int currentNote = 0;

ArrayList<RegularNote> normalNoteList = new ArrayList<RegularNote>();
ArrayList<DragNote> dragNoteList = new ArrayList<DragNote>();

PImage normalNote_Off, normalNote_On, arrow, shatter, ring, outerRing;

Arrow globalArrow;

int songStart = 4;

int bands = 512;
float[] spectrum = new float[bands];
FFT fft;

SoundFile mainTrack, click_01;

void loadAssets()
{
  normalNote_Off = loadImage("Assets/RegularNote_Off.png");
  normalNote_On = loadImage("Assets/RegularNote_On.png");
  arrow = loadImage("Assets/Arrow.png");
  shatter = loadImage("Assets/Shatter.png");
  ring = loadImage("Assets/Ring.png");
  outerRing = loadImage("Assets/OuterRing.png");
  
  mainTrack = new SoundFile(this, "Assets/ReachOutToTheTruth(Edit).wav");
  
  click_01 = new SoundFile(this, "Assets/Click_01.wav");
  click_01.amp(0.2);
}

void loadNotes()
{
  for (int i = 0; i < noteMap.length; i++)
  {
    if (noteMap[i][0] == 0)
    {
      normalNoteList.add(new RegularNote(new PVector(noteMap[i][1],noteMap[i][2]), noteMap[i][3], noteMap[i][4], noteMap[i][5], noteMap[i][6], i));
    }
    else
    {
      dragNoteList.add(new DragNote(new PVector(noteMap[i][1], noteMap[i][2]), new PVector(noteMap[i][3], noteMap[i][4]), new PVector(noteMap[i][5], noteMap[i][6]), new PVector(noteMap[i][7], noteMap[i][8]), noteMap[i][9], noteMap[i][10], noteMap[i][11], noteMap[i][12], noteMap[i][13], i));
    }
  }
}

void setup()
{
  size(900,900);
  background(0);
  
  loadAssets();
  
  imageMode(CENTER);
  textMode(CENTER);
  
  fft = new FFT(this, bands);
  
  fft.input(mainTrack);
 
  frameRate(60);
  
  loadNotes();
  
  globalArrow = new Arrow();
  
  gameActive = true;
}

void drawBackground()
{
  background(20);
  
  float[] volumeHeights = fft.analyze(spectrum);
  
  for (int i = 0; i < 50; i++)
  {
    float volumeHeight = volumeHeights[i*6]*20000;
    
    fill(30 + volumeHeight/5.0*(1+cos(i)), 30 + volumeHeight/5.0*(1+sin(i)), 30 + volumeHeight/5.0);
    
    rect(i*20,700,20,0 - volumeHeight);
  }
}

void MusicHandeler()
{
  if (gameActive && (int) timeline == songStart && !mainTrack.isPlaying())
  {
    mainTrack.play();
  }
  
  if (abs(timeline - songStart - mainTrack.position()) > 0.1 && mainTrack.isPlaying())
  {
    mainTrack.jump(timeline);
  }
}

void UpdateTimeline()
{
  if (!gameActive)
  {
    return;
  }
  
  timeline += (millis() - previousTime)/1000.0;
  
  previousTime = millis();
}

void draw()
{
  MusicHandeler();
  UpdateTimeline();
  
  background(200);
  
  drawBackground();
  
  globalArrow.updatePosition();
  //globalArrow.drawArrow();
  
  //Go through array list checking each notes if they are hit
  for (int i = 0; i < normalNoteList.size(); i++)
  {
    normalNoteList.get(i).CheckHit();
  }
  
  //Go through array list checking each notes if they are hit
  for (int i = 0; i < dragNoteList.size(); i++)
  {
    dragNoteList.get(i).CheckHit();
  }
  
  //Go in reverse so first notes get displayed above notes that shouldn't have priority
  for (int i = normalNoteList.size()-1; i >= 0; i--)
  {
    normalNoteList.get(i).Display();
  }
  
  //Go in reverse so first notes get displayed above notes that shouldn't have priority
  for (int i = dragNoteList.size()-1; i >= 0; i--)
  {
    dragNoteList.get(i).Display();
  }
  
  globalArrow.drawArrow();
  
  if (clickedPastFrame)
  {
    mousePressTimeline = 0;
    
    clickedPastFrame = false;
  }
}

void mousePressed()
{
  mousePressTimeline = timeline;
  
  mouseHeld = true;
}

void mouseReleased()
{
  mouseHeld = false;
}
