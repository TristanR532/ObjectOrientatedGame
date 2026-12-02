class RegularNote
{
  PVector position;
  
  float noteTimeHit, noteDiameter, noteVisibleTime;
  
  boolean noteHit;
  
  RegularNote(PVector origin, float timeHit, float visibleTime, float diameter)
  {
    position = origin;
    noteTimeHit = timeHit;
    noteDiameter = diameter;
    noteVisibleTime = visibleTime;
  }
  
  void Display()
  {
    if (noteTimeHit - timeline > 3 || noteHit)
    {
      return;
    }
    
    if (noteTimeHit - timeline > 0)
    {
      tint(noteVisibleTime - (noteTimeHit - timeline)*noteVisibleTime/3);
      
      
      image(normalNote_Off, position.x, position.y, noteDiameter, noteDiameter);
    }
    else
    {
      tint(255);
      
      image(normalNote_On, position.x, position.y, noteDiameter, noteDiameter);
    }
  }
  
  void CheckHit()
  {
    if (noteHit || timeline - mousePressTimeline > .1 || sqrt(pow(abs(mouseX - position.x),2) + pow(abs(mouseY - position.y),2)) > noteDiameter/2)
    {
      return;
    }
    
    if (noteTimeHit - timeline < 0)
    {
      noteHit = true;
    }
  }
}
