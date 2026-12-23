if(health <= - total_health)
{
   gotoAndStop("explode");
   play();
}
else if(health <= (- total_health) / 2)
{
   gotoAndStop("really_die");
   play();
}
else if(health <= 0)
{
   gotoAndStop("die");
   play();
}
