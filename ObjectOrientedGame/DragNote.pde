//This is where the fun begins :-)
class DragNote
{
  PVector noteOrigin_01, noteOrigin_02, noteControl_01, noteControl_02;
  
  float noteTimeHit, noteDiameter, noteHitTimeFrame, noteVisibleTime;
  
  int noteNum;
  
  DragNote(PVector origin_01, PVector origin_02, PVector control_01, PVector control_02, float diameter)
  {
    noteOrigin_01 = origin_01;
    noteOrigin_02 = origin_02;
    
    noteControl_01 = control_01;
    noteControl_02 = control_02;
    
    noteDiameter = diameter;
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
    
    noStroke();
     
    float xPosition = bezierPoint(noteOrigin_01.x, noteOrigin_01.x + noteControl_01.x, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.x, .5*sin(frameCount/10.0)+.5);
    float yPosition = bezierPoint(noteOrigin_01.y, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.y, .5*sin(frameCount/10.0)+.5);
    
    image(normalNote_On, xPosition, yPosition, noteDiameter, noteDiameter);
  }
}
