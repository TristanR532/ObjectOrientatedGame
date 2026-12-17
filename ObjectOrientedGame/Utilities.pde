//PVector variable for the world up vector, primarily used for the returnRadianVector method
PVector worldUp = new PVector(0,1);

/*
  bezierCurveInterpolate Method
  
  Returns position of a point on a bezier curve interpolation based off of a time
*/
PVector bezierCurveInterpolate(PVector pointA, PVector pointB, PVector pointC, float T)
{
  return pointA.copy().lerp(pointC, T).lerp(pointB, T); //Return position of a point on a bezier curve interpolation based off of a time
}//End bezierCurveInterpolate

/*
  returnRadianVector Method
  
  Returns the radian value of a vector based off of a world up vector, which should usually be (0,1)
*/
float returnRadianVector(PVector vector)
{
  //Copy the vector and normalize it
  PVector vectorCopy = vector.copy().normalize();
  
  if (vectorCopy.y == 1) //Check if the vector is pointing directly up
  {
    return 0; //Return the radian value of the vectors rotation that is up
  }
  else if (vectorCopy.y == -1) //Check if the vector is pointing directly down
  {
    return 3.14; //Return the radian value of the vectors rotation that is down
  }
  
  //Calculate the side connecting the vector to the world up vector
  PVector sideC = worldUp.copy().sub(vectorCopy);
  
  //Calculate the magnitudes of the triangles
  float aMag = vectorCopy.mag();
  float bMag = worldUp.mag();
  float cMag = sideC.mag();
  
  //Calculate the radian value of the angle opposite to side C
  float radian = acos((pow(cMag,2) - pow(aMag, 2) - pow(bMag, 2)) / (2*aMag*bMag));
  
  if (vectorCopy.x > 0) //Check if the vector is pointing right
  {
    return radian; //Return the calculated radian value of the vectors rotation
  }
  else //Vector is pointing left
  {
    return 6.28 - radian; //Return the calculated radian value of the vectors rotation that is inverted
  }
}//End returnRadianVector

/*
  drawDottedLine method
  
  Creates a line with dots that can have its properties changes
*/
void drawDottedLine(float x1, float y1, float x2, float y2, float thickness, float sparce, float lineLength, float displace)
{
  //Calculate the lines x and y length and its magnitude
  float lineX = x2 - x1;
  float lineY = y2 - y1;
  float mag = sqrt(pow(lineX, 2) + pow(lineY, 2));
  
  //Calculate the normal vectors of the line
  float lineXNormal = lineX/mag;
  float lineYNormal = lineY/mag;
  
  //Modulus the displace to ensure the line doesn't fly off the screen
  displace = displace % (sparce + lineLength);
  
  //Calculate the min and max for x and y to ensure that all the lines are kept where they should be
  float xMin = min(x1,x2);
  float xMax = max(x1,x2);
  float yMin = min(y1,y2);
  float yMax = max(y1,y2);
  
  //Subtract with displace to the lines origins
  x1 -= lineXNormal*displace;
  y1 -= lineYNormal*displace;
  
  //Calculate the amount of lines that are needed
  float amountOfLines = mag/(sparce + lineLength) + 1;
  
  //Increase the stroke weight
  strokeWeight(thickness);
  
  //Create a for loop
  for (int i = -1; i < amountOfLines; i++)
  {
    //Calculate the starting position of the current line
    float lineStartX = x1 + lineXNormal*i*(sparce+lineLength);
    float lineStartY = y1 + lineYNormal*i*(sparce+lineLength);
    
    //Check if the current line is out of bounds
    if (lineStartX + lineXNormal*lineLength < xMin || lineStartX > xMax)
    {
      continue;
    }
    
    //Create a line using the starting position data and line length data, ensuring that it is under the constraining size
    line(constrain(lineStartX, xMin, xMax), constrain(lineStartY, yMin, yMax), constrain(lineStartX + lineXNormal*lineLength, xMin, xMax), constrain(lineStartY + lineYNormal*lineLength, yMin, yMax));
  }
  
  //Reset the stroke weight
  strokeWeight(1);
}//End drawDottedLine

/*
  drawNoteText method
  
  Creates text that displays on notes
*/
void drawNoteText(float textSize, float colour, float opacity, float num, float textX, float textY)
{
  //Create text based on arguments
  textSize(textSize);
  fill(colour, opacity);
  text((int) num, textX, textY);
}//End drawNoteText
