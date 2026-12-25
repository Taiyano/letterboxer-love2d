# LETTERBÖXER Library

LETTERBÖXER LIBRARY v1.0 FOR LÖVE2D
A lightweight and simple letterboxing library for simpler game development

With LETTERBÖXER, you don't have to worry about scaling anymore. Just include it and call 
`letterboxer.init(num:game_size_x, num:game_size_y, string:canvas_filter_when_window_is_smaller, string:canvas_filter_when_window_is_larger, bool:optional_debug)`
in your love.load() or anywhere if you want to change the resolution. Then call 
`letterboxer.update()`
in your love.update(dt) and then call
`letterboxer.drawInit(bool:no_clear_screen_before_drawing)`
to begin the letterboxing process in your love.draw(). After that, call all the draw functions you want. Then finally, close with
`letterboxer.draw()`
to draw to the screen and finish the love.draw() loop.
To get the virtual mouse position, use the variables:
`num:letterboxer.mx`
and
`num:letterboxer.my`
Have fun making games!

<br>
<b><a href="https://github.com/Taiyano/letterboxer-love2d/tree/main/examples/1">You can find an example in /examples/</a></b>

<br>
I made this without AI (Im saying this because there have been a lot of repos with ai generated code.
<br>

COPYRIGHT (C) 2026 TAIYANO
This library is under the <a href="https://github.com/Taiyano/letterboxer-love2d/blob/main/LICENSE">MIT-License</a>
