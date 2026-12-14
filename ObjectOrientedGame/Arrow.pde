class Arrow
{
  PVector currentOrigin, currentDisplace, rotationDirection, previousOrigin;
  
  float currentRotation, flyNoteTimeline;
  
  int prevNote = 0;
  
  boolean arrowFly;
  
  Arrow()
  {
    currentOrigin = new PVector(0,0);
    currentDisplace = new PVector(0,-27);
    rotationDirection = new PVector(0,-1);
    previousOrigin = new PVector(0,0);
    currentRotation = 0;
    
    flyNoteTimeline = 1;
  }
  
  void updatePosition()
  {
    if (!arrowFly && noteMap.length > currentNote+1)
    {
      rotationDirection = new PVector(noteMap[currentNote][1] - noteMap[currentNote+1][1], -(noteMap[currentNote][2] - noteMap[currentNote+1][2]));
      currentRotation = -returnRadianVector(rotationDirection);
    }
    else
    {
      return;
    }
    
    if (arrowFly)
    {
      previousOrigin.x = noteMap[prevNote-1][1];
      previousOrigin.x = noteMap[prevNote-1][2];
      flyNoteTimeline = 0;
      
      arrowFly = false;
    }
    
    currentDisplace.y = -noteMap[currentNote][6]/2;
    
    currentOrigin.x = noteMap[currentNote][1];
    currentOrigin.y = noteMap[currentNote][2];
    
    if (currentNote != prevNote)
    {
      prevNote = currentNote;
      
      arrowFly = true;
    }
  }
  
  void drawArrow()
  {
    if (noteMap.length <= currentNote+1)
    {
      return;
    }
    
    pushMatrix();
    
    translate(currentOrigin.x, currentOrigin.y);
    rotate(currentRotation);
    
    image(arrow, currentDisplace.x, currentDisplace.y, 30,10);
    
    popMatrix();
  }
}
