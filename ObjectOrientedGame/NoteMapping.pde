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
  {0, 400, 450, 4.6, 1.9 , 1, 100},
  {0, 370, 400, 4.8, 1.8 , 1, 100},
  {0, 350, 360, 5, 1.7 , 1, 100},
  {0, 340, 300, 5.2, 1.6 , 1, 100},
  {1, 300,200, 500, 250, 100,0,-60,-40, 80, 6, 7, 2, .5},
};
