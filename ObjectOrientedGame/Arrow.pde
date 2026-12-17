class Arrow
{
  //Create PVectors for the arrows current origin, displace, rotation and previous origin
  PVector currentOrigin, currentDisplace, rotationDirection, previousOrigin;
  
  //Create a float for the arrows current rotation and transparency
  float currentRotation, arrowTransparency;
  
  //Create a variable for the previous note the arrow was on
  int prevNote = 0;
  
  Arrow()
  {
    //Initialize default values for the arrow
    currentOrigin = new PVector(0,0);
    currentDisplace = new PVector(0,-27);
    rotationDirection = new PVector(0,-1);
    previousOrigin = new PVector(0,0);
    currentRotation = 0;
  }//End Arrow Constructor
  
  void pointArrowToNextPos()
  {
    currentOrigin.x = noteMap[currentNote][1];
    currentOrigin.y = noteMap[currentNote][2];
    
    rotationDirection.x = noteMap[currentNote+1][1] - currentOrigin.x;
    rotationDirection.y = noteMap[currentNote+1][2] - currentOrigin.y;
      
    rotationDirection.normalize();
  }//End pointArrowToNextPos
  
  void pointArrowToNextPosPrev()
  {
    currentOrigin.x = noteMap[currentNote-1][1];
    currentOrigin.y = noteMap[currentNote-1][2];
      
    rotationDirection.x = noteMap[currentNote][1] - currentOrigin.x;
    rotationDirection.y = noteMap[currentNote][2] - currentOrigin.y;
      
    rotationDirection.normalize();
  }//End pointarrowToNextPosPrev
  
  void updatePosition()
  {
    if (noteMap.length <= currentNote)
    {
      return;
    }
    
    //This is also where the fun begins :-)
    if (currentNote != 0)
    {
      float timeLeft = noteMap[currentNote][3] - timeline;
      
      float timeFrame = noteMap[currentNote][3] - noteMap[currentNote-1][3];
      
      arrowTransparency = 120;
      
      if (timeLeft < 0.2 && noteMap.length-1 > currentNote)
      {
        pointArrowToNextPos();
      }
      else if (timeLeft > timeFrame - .2)
      {
        PVector direction = new PVector(noteMap[currentNote][1] - noteMap[currentNote - 1][1], noteMap[currentNote][2] - noteMap[currentNote - 1][2]);
        
        direction.normalize();
        direction.mult(-130);
        
        pointArrowToNextPosPrev();
        
        direction.x += noteMap[currentNote][1];
        direction.y += noteMap[currentNote][2];
            
        currentOrigin.lerp(direction, 1 + (timeFrame-.2-timeLeft)/.2);
      }
      else if (noteMap.length - 1 > currentNote)
      {
        currentOrigin.x = noteMap[currentNote][1];
        currentOrigin.y = noteMap[currentNote][2];
        
        PVector direction = new PVector(noteMap[currentNote - 1][1] - noteMap[currentNote][1], noteMap[currentNote - 1][2] - noteMap[currentNote][2]);
        PVector destination = new PVector(noteMap[currentNote+1][1] - currentOrigin.x, noteMap[currentNote+1][2] - currentOrigin.y);
        
        destination.normalize();
        direction.normalize();
        
        rotationDirection = direction.lerp(destination, 1 - (timeLeft-.2)/(timeFrame-.2));
      }
      else
      {
        arrowTransparency = 0;
      }
    }
    else if (noteMap.length - 1 > currentNote)
    {
      float timeFrame = noteMap[currentNote][3] - timeline;
      
      arrowTransparency = 120 - timeFrame*400;
      
      pointArrowToNextPos();
    }
    
    currentRotation = returnRadianVector(rotationDirection);
  }//End updatePosition
  
  void drawArrow()
  {
    pushMatrix();
    
    translate(currentOrigin.x, currentOrigin.y);
    rotate(currentRotation);
    
    tint(255, arrowTransparency);
    
    image(arrow, currentDisplace.x, currentDisplace.y - 40, 30,10);
    
    popMatrix();
  }//End drawArrow
}//End Arrow
