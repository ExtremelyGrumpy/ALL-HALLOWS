_quality = "HIGH";
l = _root.getBytesLoaded();
t = _root.getBytesTotal();
percent = Math.ceil(l / t * 100);
loader_stone.percent_shadow.gotoAndStop(percent);
loader_stone.percent_highlight.gotoAndStop(percent);
darkness._alpha = percent;
if(l < t)
{
   gotoAndStop("preloader_loop");
   play();
}
