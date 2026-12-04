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
}//End returnDegreeVector
