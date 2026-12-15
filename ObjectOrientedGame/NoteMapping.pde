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
  {0, 500, 500, 4.2, 2 , 1, 100},
  {0, 300, 420, 4.5, 2 , 1, 100},
  {0, 200, 300, 4.8, 2 , 1, 100},
  {0, 600, 200, 5.1, 2 , 1, 100},
  {1, 100,800, 300, 800, 1,0,-1,0, 80, 6, 7, 2, .5},
};
