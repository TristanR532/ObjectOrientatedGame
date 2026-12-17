/*
  "Osu!" Inspired Object Oriented Game
  
  Written by Tristan Richardson
  
  A fun program that allows the user to play a game hevily inspired by "Osu!"
*/

//Import java sound library
import processing.sound.*;

//Create boolean variables for the game state, mouse held and to check if the player has clicked in the current frame
boolean gameActive, mouseHeld, clickedPastFrame;

//Create float variables for the timeline, pervious time to add to the timeline and mouse press timeline position
float timeline = 0, previousTime = 0;
float mousePressTimeline = 0;

//Create int variable for the current note the player is on
int currentNote = 0;

//Create array lists for regular and drag notes
ArrayList<RegularNote> normalNoteList = new ArrayList<RegularNote>();
ArrayList<DragNote> dragNoteList = new ArrayList<DragNote>();

//Create a start button for the player to enter the game
StartButton mainStartButton;

//Create PImage variables for the different sprites
PImage normalNote_Off, normalNote_On, arrow, shatter, ring, outerRing;  

//Create the global arrow that directs the player through the track
Arrow globalArrow;

//Create int variable for the song offset
int songStart = 4;

//Create int variable for the bands in the spectrum of the soundtrack power spectrum
int bands = 512;

//Create int variables for the system score and visible score
int score, textScore;

//Create a float variable for the spectrum of the soundtracks power spectrum
float[] spectrum = new float[bands];

//Create a Fast Fourier Transform analyzer
FFT fft;

//Create soundFiles for the main track and click sound
SoundFile mainTrack, click_01;

//Load all assets for the program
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
}//End loadAssets

//Load all the notes in the program and create notes based off of the note map array
void loadNotes()
{
  for (int i = 0; i < noteMap.length; i++)
  {
    //Check if the note is a regular note or not
    if (noteMap[i][0] == 0)
    {
      //Create a regular note
      normalNoteList.add(new RegularNote(new PVector(noteMap[i][1],noteMap[i][2]), noteMap[i][3], noteMap[i][4], noteMap[i][5], noteMap[i][6], i));
    }
    else
    {
      //Create a drag note
      dragNoteList.add(new DragNote(new PVector(noteMap[i][1], noteMap[i][2]), new PVector(noteMap[i][3], noteMap[i][4]), new PVector(noteMap[i][5], noteMap[i][6]), new PVector(noteMap[i][7], noteMap[i][8]), noteMap[i][9], noteMap[i][10], noteMap[i][11], noteMap[i][12], noteMap[i][13], i));
    }
  }
}//End loadNotes

void setup()
{
  //Set size and background
  size(900,900);
  background(0);
  
  //Load program assets
  loadAssets();
  
  //Set modes to center
  imageMode(CENTER);
  textMode(CENTER);
  
  //Initialize Fast Forier Transform object
  fft = new FFT(this, bands);
  
  //Tell the FFT object to track the main tracks power spectrum
  fft.input(mainTrack);
  
  //Initialize start button
  mainStartButton = new StartButton();
 
  //Set frame rate to 60
  frameRate(60);
  
  //Load notes
  loadNotes();
  
  //Initialize arrow to direct player
  globalArrow = new Arrow();
}//End setup

void drawBackground()
{
  //Set background to a dark gray
  background(20);
  
  //Create a float array for the main tracks power spectrum
  float[] volumeHeights = fft.analyze(spectrum);
  
  //Disable stroke
  noStroke();
  
  //Create bars that increase in height and colour depending on the power spectrum
  for (int i = 0; i < 50; i++)
  {
    float volumeHeight = volumeHeights[i*6]*20000;
    
    fill(30 + volumeHeight/5.0*(1+cos(i)), 30 + volumeHeight/5.0*(1+sin(i)), 30 + volumeHeight/5.0);
    
    rect(i*20,700,20,0 - volumeHeight);
  }
}//End drawBackground

void MusicHandeler()
{
  //Begin main track if the timeline is equal to the song start value
  if (gameActive && (int) timeline == songStart && !mainTrack.isPlaying())
  {
    mainTrack.play();
  }
  
  //Check if the track needs to be adjusted if its backtracking or too ahead
  if (abs(timeline - songStart - mainTrack.position()) > 0.1 && mainTrack.isPlaying())
  {
    mainTrack.jump(timeline - songStart);
  }
}//End Music Handeler

void UpdateTimeline()
{
  //Calculate the timeline based on the DT of the previous time to the current millis
  timeline += (millis() - previousTime)/1000.0;
  
  //Keep track of the current millis
  previousTime = millis();
  
  if (timeline > 20)
  {
    //Set the game state to off
    gameActive = false;
    
    //Reset the note counter
    currentNote = 0;
    
    //Reset normal note states
    for (int i = 0; i < normalNoteList.size(); i++)
    {
      normalNoteList.get(i).resetNote();
    }
    
    //Reset drag note states
    for (int i = 0; i < dragNoteList.size(); i++)
    {
      dragNoteList.get(i).resetNote();
    }
    
    timeline = 0;
  }
}//End UpateTimeline

void DisplayScore()
{
  //Increase the visible text score by a small amount to create a satisfying increasig number
  textScore = constrain(textScore + 70 + (int) (random(1,20)), 0, score);
  
  //Visualize the score on the top right of the screen
  fill(255);
  textSize(40);
  text(textScore, 800, 60);
}//End DisplayScore

void draw()
{
  //Check if the game is active to play the main track and progress the timeline
  if (gameActive)
  {
    MusicHandeler();
    UpdateTimeline();
  }
  
  //Draw the scene background
  drawBackground();
  
  //Update arrow position
  globalArrow.updatePosition();
  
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
  
  //Check if the notes should be visible if the game is active
  if (gameActive)
  {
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
  }
  
  
  //Draw the arrow that directs the player
  globalArrow.drawArrow();
  
  //Check if the player has clicked this frame, and reset the press timeline to force the player to click again for their input to be recognized
  if (clickedPastFrame)
  {
    mousePressTimeline = 0;
    
    clickedPastFrame = false;
  }
  
  //Check if the game is active to display the players score
  if (gameActive)
  {
    DisplayScore();
  }
  
  //Draw the start button
  mainStartButton.Draw();
}//End draw

void mousePressed()
{
  //Set the mouse pressed timeline to the current timeline
  mousePressTimeline = timeline;
  
  //Keep track that the player is actively holding down the mouse
  mouseHeld = true;
  
  //Check if the main start button is being hovered over
  mainStartButton.checkHit();
}//End mousePressed

void mouseReleased()
{
  //Keep track that the player is not actively holding down the mouse
  mouseHeld = false;
}//End mouseReleased
