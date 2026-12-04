module ('engine', package.seeall)

Engine = {
		tempi = nil,
	}
Class_Metatable = { __index = Engine }

function Engine:new ()

	local temp = {}

    setmetatable ( temp, Class_Metatable )

	return temp;
end

function Engine:buffer(obj)
	if obj:isAlive() == true then
		local temp = obj:getPosicao();
		local w, h = self:getCanvasSize();
		local sx, sy = w / 640, h / 480;
		local img = obj:getSprite():getCanvas();
		img:attrScale(sx, sy);
		canvas:compose(temp[1] * sx, temp[2] * sy, img);
	end
end

function Engine:getCanvasSize()
	local w,h = canvas:attrSize();
	return w,h;
end

function Engine:limpar()
	canvas:clear();
end

function Engine:atualizar()
	canvas:flush();
end

function Engine:timer(tempo,func)
	event.timer(tempo,func);
end

function Engine:exibeTexto(x, y, texto, size)
	local w, h = self:getCanvasSize();
	local sx, sy = w / 640, h / 480;
	canvas:attrColor('white');
	canvas:attrFont('vera', size * sy, 'bold');
	canvas:drawText(x * sx, y * sy, texto);
	canvas:attrColor('black');
end
