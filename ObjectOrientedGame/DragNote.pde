//This is where the fun begins :-)
class DragNote
{
  PVector noteOrigin_01, noteOrigin_02, noteControl_01, noteControl_02;
  
  float noteDiameter, noteHitTimeFrame, notePerfectHit, notePerfectEnd, noteRevealTime, noteAvailableTime, noteStart, hitTime, failTime;
  
  int noteNum;
  
  boolean noteHeld, noteHit, noteFail;
  
  DragNote(PVector origin_01, PVector origin_02, PVector control_01, PVector control_02, float diameter, float perfectHit, float perfectEnd, float revealTime, float availableTime, int orderNum)
  {
    noteOrigin_01 = origin_01;
    noteOrigin_02 = origin_02;
    
    noteControl_01 = control_01;
    noteControl_02 = control_02;
    
    noteDiameter = diameter;
    
    notePerfectHit = perfectHit;
    notePerfectEnd = perfectEnd;
    
    noteRevealTime = revealTime;
    noteAvailableTime = availableTime;
    
    noteNum = orderNum;
  }//End DragNote constructor
  
  void CheckHit()
  {
    if (noteHit || noteFail)
    {
      return;
    }
    
    if (!noteHeld)
    {
      if (timeline > notePerfectEnd || noteNum < currentNote)
      {
        noteFail = true;
        
        currentNote++;
        
        failTime = timeline;
      }
    
      if (clickedPastFrame || noteNum < currentNote || sqrt(pow(mouseX - noteOrigin_01.x, 2) + pow(mouseY - noteOrigin_01.y, 2)) > noteDiameter/2 || timeline - mousePressTimeline > .1 || notePerfectHit - timeline > 0)
      {
        return;
      }
   
      noteHeld = true;
      noteStart = timeline;
      
      score += 500*((notePerfectEnd - noteStart) - (timeline - notePerfectEnd));
      
      click_01.rate(random(0,1)*.2 + .9);
      click_01.play();
    }
    else
    {
      float timeLength = notePerfectEnd - noteStart;
       
      float xPosition = bezierPoint(noteOrigin_01.x, noteOrigin_01.x + noteControl_01.x, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.x, (timeline - noteStart)/timeLength);
      float yPosition = bezierPoint(noteOrigin_01.y, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.y, (timeline - noteStart)/timeLength);
      
      if (!mouseHeld || sqrt(pow(mouseX - xPosition, 2) + pow(mouseY - yPosition, 2)) > noteDiameter)
      {
        noteFail = true;
        noteHeld = false;
        
        currentNote++;
        
        failTime = timeline;
      }
      
      if (timeline > notePerfectEnd)
      {
        noteHit = true;
        
        currentNote++;
        
        hitTime = timeline;
        
        click_01.play();
        
        score += 500*(timeLength - (timeline - notePerfectEnd));
      }
    }
  }//End CheckHit
  
  void DrawBacking(float visibility)
  {
    strokeWeight(noteDiameter);
    stroke(255, visibility);
    bezier(noteOrigin_01.x, noteOrigin_01.y, noteOrigin_01.x + noteControl_01.x, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.x, noteOrigin_02.y);
      
    strokeWeight(noteDiameter - 15);
    stroke(0, visibility);
    bezier(noteOrigin_01.x, noteOrigin_01.y, noteOrigin_01.x + noteControl_01.x, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.x, noteOrigin_02.y);
      
    for (int i = 0; i < 5; i++)
    {
      strokeWeight(noteDiameter - 16-i*5);
      stroke(i*10+1, visibility);
      bezier(noteOrigin_01.x, noteOrigin_01.y, noteOrigin_01.x + noteControl_01.x, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.x, noteOrigin_02.y);
    }
  }//End DrawBacking
  
  void Display()
  {
    noFill();
    
    if (notePerfectHit - timeline > noteRevealTime)
    {
      return;
    }
    
    if (noteHit)
    {
      float timeSinceHit = timeline - hitTime;
      
      DrawBacking(120 - timeSinceHit * 120);
      
      float size = 1 + 5*pow(1 - timeSinceHit - .4, 2);
      
      if (timeSinceHit > .6)
      {
        size = 1;
      }
      
      tint(255, -75 + size * 50);
      
      image(normalNote_On, noteOrigin_02.x, noteOrigin_02.y, noteDiameter + 30 / size, noteDiameter + 30 / size);
      
      tint(255, -100 + size * 100);
      image(outerRing, noteOrigin_02.x, noteOrigin_02.y, 45 + 160 / size, 45 + 160 / size);
    }
    
    if (noteFail)
    {
      float timeSinceFail = timeline - failTime;
      
      DrawBacking(120 - timeSinceFail * 120);
    }
    
    if (noteHit || noteFail)
    {
      return;
    }
    
    noFill();
    
    if (notePerfectHit - timeline > 0)
    {
      float time = (notePerfectHit - timeline)/noteRevealTime;
      
      tint(180 - 80*time);

      float size = 1 + 5*pow(1 - time - .4, 2);
      
      if (time < .6)
      {
        size = 1;
      }
      
      DrawBacking(255 * (1 - time));
      
      image(normalNote_On, noteOrigin_01.x, noteOrigin_01.y, noteDiameter*size, noteDiameter*size);
      
      tint(255, 150 - time * 150);
      image(outerRing, noteOrigin_01.x, noteOrigin_01.y, 100 + time * 300, 100 + time * 300);
      
      drawNoteText(40*size, 255, 90 - 40*time, noteNum % 9 + 1, noteOrigin_01.x - 10, noteOrigin_01.y + 15);
    }
    else if (noteHeld)
    {
      DrawBacking(255);
      
      noStroke();
      
      float timeLength = notePerfectEnd - noteStart;
       
      float xPosition = bezierPoint(noteOrigin_01.x, noteOrigin_01.x + noteControl_01.x, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.x, (timeline - noteStart)/timeLength);
      float yPosition = bezierPoint(noteOrigin_01.y, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.y, (timeline - noteStart)/timeLength);
      
      tint(255);
      
      image(normalNote_On, xPosition, yPosition, noteDiameter, noteDiameter);
      
      drawNoteText(40, 255, 255, noteNum % 9 + 1, xPosition - 10, yPosition + 15);
    }
    else
    {
      DrawBacking(255);
      
      noStroke();
      
      tint(255);
      
      image(normalNote_On, noteOrigin_01.x, noteOrigin_01.y, noteDiameter, noteDiameter);
      
      drawNoteText(40, 255, 255, noteNum % 9 + 1, noteOrigin_01.x - 10, noteOrigin_01.y + 15);
    }
  }//End Display
  
  void resetNote()
  {
    noteHeld = false;
    noteFail = false;
    noteHit = false;
    
    hitTime = 0;
    failTime = 0;
  }//End resetNote
}//End DragNote
