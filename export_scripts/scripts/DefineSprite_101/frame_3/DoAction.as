if(start_pause > 0)
{
   start_pause--;
}
else if(line._height < blood_length)
{
   blood_add = (1 - line._height / blood_length) / 2;
   line._height += blood_add;
   drop._y += blood_add;
}
gotoAndStop("loop");
play();
