if(attack == 1)
{
   gotoAndStop("attack");
   play();
}
else if(health > 0)
{
   gotoAndStop("walk");
   play();
}
else
{
   gotoAndStop("die");
   play();
}
