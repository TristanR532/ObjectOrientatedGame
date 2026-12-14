class RegularNote
{
  PVector position;
  
  float noteTimeHit, noteDiameter, noteHitTimeFrame, noteVisibleTime;
  
  int noteNum;
  
  boolean noteHit, noteFailed;
  
  RegularNote(PVector origin, float timeHit, float visibleTime, float hitTimeFrame, float diameter, int orderNum)
  {
    position = origin;
    noteTimeHit = timeHit;
    noteDiameter = diameter;
    noteHitTimeFrame = hitTimeFrame;
    noteVisibleTime = visibleTime;
    noteNum = orderNum;
  }
  
  void Display()
  {
    if (noteTimeHit - timeline > noteVisibleTime || noteHit || noteFailed)
    {
      return;
    }
    
    if (noteTimeHit - timeline > 0)
    {
      tint(180 - 80*(noteTimeHit - timeline)/noteVisibleTime);
      
      float size = -25*pow(1 - (noteTimeHit - timeline)/noteVisibleTime - .2,2) + 1;
      
      if ((noteTimeHit - timeline)/noteVisibleTime < .8)
      {
        size = 1;
      }
      
      image(normalNote_Off, position.x, position.y, noteDiameter*size, noteDiameter*size);
    }
    else
    {
      image(normalNote_On, position.x, position.y, noteDiameter, noteDiameter);
    }
    
    tint(255);
  }
  
  void CheckHit()
  {
    if (timeline - noteTimeHit > noteHitTimeFrame && !noteFailed)
    {
      noteFailed = true;
      currentNote++;
    }
    
    if (noteNum < currentNote || sqrt(pow(mouseX - position.x,2) + pow(mouseY - position.y,2)) > noteDiameter/2 || timeline - mousePressTimeline > .1 || noteTimeHit - timeline > 0 || noteFailed || noteHit)
    {
      return;
    }
    
    noteHit = true;
    
    currentNote++;
  }
}
