class RegularNote
{
  PVector position;

  float noteTimeHit, noteDiameter, noteHitTimeFrame, noteVisibleTime, hitTime, failTime;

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
  
  void shatter()
  {
    float timeSinceHit = timeline - hitTime;

    tint(255, 120 - timeSinceHit*10000);
    image(ring, position.x, position.y, 100 + timeSinceHit*100, 100 + timeSinceHit*100);

    for (int i = 0; i < 6; i++)
    {
      pushMatrix();
      translate(position.x + cos(i)*1000*timeSinceHit, position.y + sin(i)*1000*timeSinceHit);
      rotate(i + 3.14 + timeSinceHit*25);

      tint(255, 255 - timeSinceHit*1000);

      image(shatter, 0, 0, 50, 30);

      popMatrix();
    }
  }

  void Display()
  {
    if (noteHit && timeline - hitTime < 1)
    {
      float timeSinceHit = timeline - hitTime;
      
      float size = 1 + 5*pow(1 - timeSinceHit - .4, 2);
      
      if (timeSinceHit > .6)
      {
        size = 1;
      }
      
      tint(255, -75 + size * 50);
      
      image(normalNote_On, position.x, position.y, noteDiameter + 30 / size, noteDiameter + 30 / size);
      
      tint(255, -100 + size * 100);
      image(outerRing, position.x, position.y, 45 + 160 / size, 45 + 160 / size);
    }
    
    if (noteFailed && timeline - failTime < 1)
    {
      float timeSinceFail = timeline - failTime;
      
      tint(120, 120 - timeSinceFail * 120);
      
      image(normalNote_On, position.x, position.y, noteDiameter, noteDiameter);
      
      textSize(40);
      fill(0, 120 - timeSinceFail * 190);
      text(noteNum % 9 + 1, position.x - 10, position.y + 15);
    }

    if (noteTimeHit - timeline > noteVisibleTime || noteHit || noteFailed)
    {
      return;
    } 

    if (noteTimeHit - timeline > 0)
    {
      float time = (noteTimeHit - timeline)/noteVisibleTime;
      
      tint(180 - 80*time);

      float size = 1 + 5*pow(1 - time - .4, 2);

      if (time < .6)
      {
        size = 1;
      }

      image(normalNote_On, position.x, position.y, noteDiameter*size, noteDiameter*size);
      
      tint(255, 150 - time * 150);
      image(outerRing, position.x, position.y, 100 + time * 300, 100 + time * 300);
      
      textSize(40*size);
      fill(255, 90 - 40*time);
      text(noteNum % 9 + 1, position.x - 10, position.y + 15);
    } 
    else
    {
      tint(255);
      
      image(normalNote_On, position.x, position.y, noteDiameter, noteDiameter);
      
      textSize(40);
      fill(255);
      text(noteNum % 9 + 1, position.x - 10, position.y + 15);
    }

    tint(255);
  }

  void CheckHit()
  {
    if (noteHit || noteFailed)
    {
      return;
    }

    if (timeline - noteTimeHit > noteHitTimeFrame || noteNum < currentNote)
    {
      noteFailed = true;
      
      failTime = timeline;

      currentNote++;
    }
    
    if (clickedPastFrame || noteNum < currentNote || sqrt(pow(mouseX - position.x, 2) + pow(mouseY - position.y, 2)) > noteDiameter/2 || timeline - mousePressTimeline > .1 || noteTimeHit - timeline > 0)
    {
      return;
    }

    noteHit = true;
    hitTime = timeline;
    
    clickedPastFrame = true;
    
    click_01.rate(random(0,1)*.2 + .9);
    click_01.play();

    currentNote++;
  }
}
