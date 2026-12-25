-- LETTERBÖXER LIBRARY v1.0 FOR LÖVE2D
-- A lightweight and simple letterboxing library for simpler game development

-- With LETTERBÖXER, you don't have to worry about scaling anymore. Just include it and call 
-- letterboxer.init(num:game_size_x, num:game_size_y, string:canvas_filter_when_window_is_smaller, string:canvas_filter_when_window_is_larger, bool:optional_debug)
-- in your love.load() or anywhere if you want to change the resolution. Then call 
-- letterboxer.update()
-- in your love.update(dt) and then call
-- letterboxer.drawInit(bool:no_clear_screen_before_drawing)
-- to begin the letterboxing process in your love.draw(). After that, call all the draw functions you want. Then finally, close with
-- letterboxer.draw()
-- to draw to the screen and finish the love.draw() loop.
-- To get the virtual mouse position, use the variables:
-- num:letterboxer.mx
-- and
-- num:letterboxer.my
-- Have fun making games!

-- COPYRIGHT (C) 2026 TAIYANO
-- This library is under the MIT-License

-- Copyright 2026 TAIYANO
-- Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the “Software”), to deal in the -- Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the -- -- Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:
-- The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.
-- THE SOFTWARE IS PROVIDED “AS IS”, WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

local letterboxer = {}

local cx = 0;
local cy = 0;
local omx = 0;
local omy = 0;
local wx = 0;
local wy = 0;
local lwx = 0;
local lwy = 0;
local lmx = 0;
local lmy = 0;
local mx = 0;
local my = 0;
local r = 0;
local g = 0;
local b = 0;
local a = 0;
letterboxer.mx = 0;
letterboxer.my = 0;
local letterboxerWindowResized = false;
local letterboxerCanvas = 0;

function letterboxer.init(x, y, f1, f2, d)
	lwx = 0;
	lwy = 0;
	if(d == true) then
		letterboxer.debug = true;
		print("[LETTERBÖXER]: Initializing new LETTERBÖXER canvas...");
	else
		letterboxer.debug = false;
	end
	wx, wy = love.graphics.getDimensions();
	letterboxerCanvas = love.graphics.newCanvas(x, y);
	if(not(f1 == nil) and not(f2 == nil)) then
		letterboxerCanvas:setFilter(f1, f2);
	else
		letterboxerCanvas:setFilter("nearest", "nearest");
	end
	cx = x;
	cy = y;
	letterboxer.scale = 0;
	letterboxer.offset = 0;
	letterboxer.isXOffset = 0;
	letterboxer.isYOffset = 0;
	if(letterboxer.debug == true) then print("[LETTERBÖXER]: Created and initialized new canvas: X: " .. cx .. "; Y: " .. cy); end
end

function letterboxer.update()
	wx, wy = love.graphics.getDimensions();
	if(not(lwx == wx) or not(lwy == wy)) then
	
		if(letterboxer.debug == true) then print("[LETTERBÖXER]: Updating Window Scale and Offset...") end
		
		letterboxerWindowResized = true;
		
		if(wx / cx > wy / cy) then
			letterboxer.scale = (wy / cy);
			letterboxer.offset = (wx / 2) - ((cx / 2) * letterboxer.scale);
			letterboxer.isXOffset = 1;
			letterboxer.isYOffset = 0;
		else
			letterboxer.scale = (wx / cx);
			letterboxer.offset = (wy / 2) - ((cy / 2) * letterboxer.scale);
			letterboxer.isXOffset = 0;
			letterboxer.isYOffset = 1;
		end
		
		if(letterboxer.debug == true) then print("[LETTERBÖXER]: New scale: " .. letterboxer.scale .. "; New offset (isXOffset: " .. letterboxer.isXOffset .. "): " .. letterboxer.offset) end
	end
	
	lwx = wx
	lwy = wy
	
	
	omx = love.mouse.getX();
	omy = love.mouse.getY();
	
	if((not(lmx == omx) or not(lmy == omy)) or letterboxerWindowResized == true) then
		if(letterboxer.debug == true) then print("[LETTERBÖXER]: Updating mouse position (mx, my)...") end
		
		if(letterboxer.isXOffset == 1) then
			mx = (omx - letterboxer.offset) / letterboxer.scale;
			my = omy / letterboxer.scale;
		else
			mx = omx / letterboxer.scale;
			my = (omy - letterboxer.offset) / letterboxer.scale;
		end
		
		letterboxer.mx = mx;
		letterboxer.my = my;
		
		if(letterboxer.debug == true) then print("[LETTERBÖXER]: New mx: " .. mx .. "; New my: " .. my) end
	end
	
	lmx = omx;
	lmy = omy;
	letterboxerWindowResized = false;
end

function letterboxer.drawInit(noClear)
	love.graphics.setCanvas(letterboxerCanvas);
	if(not(noClear == true)) then
		love.graphics.clear();
	end
end

function letterboxer.draw()
	love.graphics.setCanvas();
	r, g, b, a = love.graphics.getColor();
	love.graphics.setColor(1, 1, 1, 1)
	if(letterboxer.isXOffset == 1) then
		love.graphics.draw(letterboxerCanvas, letterboxer.offset, 0, 0, letterboxer.scale, letterboxer.scale);
	else
		love.graphics.draw(letterboxerCanvas, 0, letterboxer.offset, 0, letterboxer.scale, letterboxer.scale);
	end
	love.graphics.setColor(r, g, b, a);
end

return(letterboxer);
