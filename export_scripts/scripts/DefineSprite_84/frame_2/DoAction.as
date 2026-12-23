moon._rotation += 0.01;
if(moon._rotation > 90)
{
   moon._rotation = 270;
}
cloud1._x -= 1;
cloud2._x -= 1.2;
cloud3._x -= 1.4;
if(cloud1._x < -650)
{
   cloud1._x = 420 + Math.random() * 100;
}
if(cloud2._x < -650)
{
   cloud2._x = 420 + Math.random() * 100;
}
if(cloud3._x < -650)
{
   cloud3._x = 420 + Math.random() * 100;
}
gotoAndStop("complex");
play();
