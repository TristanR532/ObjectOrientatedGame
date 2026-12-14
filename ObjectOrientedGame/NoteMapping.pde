/*
  [0] = Note type
  
  [Note type 0, normal note]
  [1] = Note X position
  [2] = Note Y position
  [3] = Note perfect time hit
  [4] = Note reveal time
  [5] = Note hit time
  [6] = Diameter of note
  
  [Note type 1, drag note]
*/

float[][] noteMap = {
  {0, 60, 200, 5, 2 , 1, 50},
  {0, 160, 140, 5.4, 2 , 1, 50},
  {0, 230, 120, 5.8, 2 , 1, 50},
  {0, 280, 130, 6.2, 2 , 1, 50},
  {1, 100, 300, 300, 100, 100, 0, -100, 0, 50},
};
