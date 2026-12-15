//This is where the fun begins :-)
class DragNote
{
  PVector noteOrigin_01, noteOrigin_02, noteControl_01, noteControl_02;
  
  float noteTimeHit, noteDiameter, noteHitTimeFrame, noteVisibleTime, notePerfectHit, notePerfectEnd, noteRevealTime, noteAvailableTime, noteStart;
  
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
  }
  
  void CheckHit()
  {
    if (noteHit || noteFail)
    {
      return;
    }
    
    if (noteNum < currentNote)
    {
    }
  }
  
  void Display()
  {
    noFill();
    strokeWeight(noteDiameter);
    stroke(255);
    bezier(noteOrigin_01.x, noteOrigin_01.y, noteOrigin_01.x + noteControl_01.x, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.x, noteOrigin_02.y);
    
    strokeWeight(noteDiameter - 15);
    stroke(0);
    bezier(noteOrigin_01.x, noteOrigin_01.y, noteOrigin_01.x + noteControl_01.x, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.x, noteOrigin_02.y);
    
    for (int i = 0; i < 5; i++)
    {
      strokeWeight(noteDiameter - 16-i*5);
      stroke(i*10+1);
      bezier(noteOrigin_01.x, noteOrigin_01.y, noteOrigin_01.x + noteControl_01.x, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.x, noteOrigin_02.y);
    }
    
    noStroke();
     
    float xPosition = bezierPoint(noteOrigin_01.x, noteOrigin_01.x + noteControl_01.x, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.x, 0);
    float yPosition = bezierPoint(noteOrigin_01.y, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.y, 0);
    
    tint(255);
    
    image(normalNote_On, xPosition, yPosition, noteDiameter, noteDiameter);
  }
}
