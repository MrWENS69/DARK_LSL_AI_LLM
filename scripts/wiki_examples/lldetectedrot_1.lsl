// Second Life wiki example 1 of 1 on the page llDetectedRot, as published by Linden Lab:
//   https://create.secondlife.com/script/lsl-reference/functions/lldetectedrot/
// Content adapted from the Second Life Wiki, https://wiki.secondlife.com/wiki/LlDetectedRot
// Copyright 2007-2026 Linden Research, Inc. Licensed under CC BY-SA 3.0,
// https://creativecommons.org/licenses/by-sa/3.0/
// Imported by import_examples.py from secondlife/create b87dd794787d, src/content/docs/script/lsl-reference/functions/lldetectedrot.mdx;
// the code below this header is unchanged. Do not edit: run import_examples.py again.

//-- list of compass directions starting at East, rotated clockwise
list gLstCompassPoints = [ "East", "NorthEast", "North", "NorthWest", "West", "SouthWest", "South", "SouthEast" ];

//-- convert rotation to z-axis compass direction
string CompassDirection( rotation rRotBase )
{
  integer iCountCompassPoints = llGetListLength(gLstCompassPoints);
  //-- convert rotation to a direction
  vector vDirection = <0.0, 1.0, 0.0> / rRotBase;
  //-- take the direction and determine the z rotation
  float fAngle = llAtan2(vDirection.x, vDirection.y);
  //-- take the angle and find the compass point
  integer iCompassPoint = llRound(fAngle * iCountCompassPoints / TWO_PI);
  //-- convert to string
  return llList2String( gLstCompassPoints, iCompassPoint );
}

default{
  state_entry()
  {
    llSay( 0, "Touch me to get your compass facing" );
  }

  touch_start( integer vIntTouchCount )
  {
    integer vIntCounter = 0;
    do
    {
      llSay( 0,
             llDetectedName( vIntCounter )
             + " is facing "
              //-- next line gets avatar rotation and converts to compass direction
             + CompassDirection( llDetectedRot( vIntCounter ) ) );
    } while ( ++vIntCounter < vIntTouchCount );
  }
}
