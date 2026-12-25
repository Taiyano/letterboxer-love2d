local letterboxer = require("letterboxer");

function love.load()
	letterboxer.init(500, 250, "nearest", "nearest");
	text = love.graphics.getFont();
	text:setFilter("nearest", "nearest");
end

function love.update(dt)
	letterboxer.update();
end

function love.draw()
	letterboxer.drawInit();
		love.graphics.setColor(1, 1, 1, 1);
		love.graphics.rectangle("fill", 0, 0, 500, 250);
		love.graphics.setColor(0, 0, 0, 1);
		love.graphics.circle("fill", letterboxer.mx, letterboxer.my, 5);
		love.graphics.printf("HelloWorld", 0, 125, 125, "center", 0, 4, 4);
	letterboxer.draw();
end
