//This is where the fun begins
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
    strokeWeight(noteDiameter);
    stroke(0);
    bezier(noteOrigin_01.x, noteOrigin_01.y, noteOrigin_01.x + noteControl_01.x, noteOrigin_01.y + noteControl_01.y, noteOrigin_02.x + noteControl_02.x, noteOrigin_02.y + noteControl_02.y, noteOrigin_02.x, noteOrigin_02.y);
    
    noStroke();
        
    image(normalNote_Off, noteOrigin_01.x, noteOrigin_01.y, noteDiameter, noteDiameter);
    image(normalNote_Off, noteOrigin_02.x, noteOrigin_02.y, noteDiameter, noteDiameter);
    
    image(normalNote_On, noteOrigin_01.x, noteOrigin_01.y, noteDiameter, noteDiameter);
  }
}
