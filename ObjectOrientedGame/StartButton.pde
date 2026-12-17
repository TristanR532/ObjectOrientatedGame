class StartButton
{
  //Create PVectors for the origin, position, velocity and acceleration of the start button
  PVector origin, position, velocity, acceleration;
  
  //Create boolean to keep track if the start button has been pressed
  boolean pressed;
  
  StartButton()
  {
    //Initialize the start buttons origin (center of screen)
    origin = new PVector(450,450);
    
    //Set the start buttons position to the origin
    position = new PVector(origin.x, origin.y);
    
    //Initialize the velocity and acceleration of the start button
    velocity = new PVector(0,0);
    acceleration = new PVector(0,-.3);
  }//End StartButton constructor
  
  void Draw()
  {
    //Check if the start button has pressed and if it should fall
    if (pressed)
    {
      //Make the start button fall off of screen with gravity
      velocity.sub(acceleration);
      position.add(velocity);
      
      //Make the start button solid
      tint(255);
      
      //Check if the game is currently not active and if the start button should be reset
      if (!gameActive)
      {
        //Reset the velocity of the start button
        velocity.x = 0;
        velocity.y = 0;
        
        //Set the start buttons current position equal to its origin
        position.x = origin.x;
        position.y = origin.y;
        
        //Reset the buttons pressed state
        pressed = false;
      }
    }
    else
    {
      //Make the start button blink in and out
      tint(200 + sin(frameCount/10.0)*55);
    }
    
    //Visualize the start button
    image(normalNote_On, position.x, position.y, 100, 100);
  }//End Draw
  
  void checkHit()
  {
    //Check if the mouse is outside of the mouse button
    if (!(abs(mouseX - origin.x) < 50 && abs(mouseY - origin.y) < 50))
    {
      return;
    }
    
    //Keep track that the button has been pressed and the game should start
    pressed = true;
    gameActive = true;
    
    //Play a click sound
    click_01.play();
    
    //Set the timeline starting point to the current time
    previousTime = millis();
    
    //Change the veloicty of hte start button to bounce up
    velocity.y = -10;
    velocity.x = 3;
  }//End checkHit
}//End StartButton
