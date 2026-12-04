module ('audio', package.seeall)

Audio = {
			playing = false,
			paused = false,
			muted = false,
			id = ''
		}
Class_Metatable = { __index = Audio }

function Audio:new ()
    return setmetatable ( {}, Class_Metatable )
end

function Audio:pause()
	if self.playing == true and self.paused == false then
		event.post{
			class  = 'ncl',
			type   = 'presentation',
			label   = self.id ..'Play',
			action = 'pause',
		}
		self.paused = true;
		self.playing = false;
	else
		print('Audio OFF');
	end
end

function Audio:unPause()
	if self.playing == false and self.paused == true then
		event.post{
			class  = 'ncl',
			type   = 'presentation',
			label   = self.id ..'Play',
			action = 'resume',
		}
		self.paused = false;
		self.playing = true;
	else

	end
end

function Audio:setAudio(sound)
	self.id = sound;
	event.post{
		class  = 'ncl',
		type   = 'presentation',
		label   = self.id ..'Start',
		action = 'start',
	}
end

function Audio:start()
	if self.playing == false and self.paused == false then
		event.post{
			class  = 'ncl',
			type   = 'presentation',
			label   = self.id ..'Play',
			action = 'start',
		}
		self.playing = true;
	else

	end
end

function Audio:stop()
	if self.playing == true or self.paused == true then
		event.post{
			class  = 'ncl',
			type   = 'presentation',
			label   = self.id ..'Play',
			action = 'stop',
		}
		self.playing = false;
		self.paused = false;
	else

	end
end

function Audio:mute()
	if self.playing == true and self.paused == false then
		event.post{
			class  = 'ncl',
			type   = 'presentation',
			label   = self.id ..'Mute',
			action = 'start',
		}
		self.muted = true;
	else

	end
end

function Audio:muteT(tempo)
	if self.playing == true and self.paused == false then
		event.post{
			class  = 'ncl',
			type   = 'presentation',
			label   = self.id ..'Mute',
			action = 'start',
		}
		self.muted = true;
		event.timer(tempo,
			function ()
				event.post{
					class  = 'ncl',
					type   = 'presentation',
					label   = self.id ..'Mute',
					action = 'stop',
				}
				self.muted = false;
			end

		);
	else

	end
end

function Audio:unMute()
	if self.muted == true then
		event.post{
			class  = 'ncl',
			type   = 'presentation',
			label   = self.id ..'Mute',
			action = 'stop',
		}
		self.muted = false;
	else

	end
end

function Audio:isMuted()
	return self.muted;
end

function Audio:isPlaying()
	return self.playing;
end

function Audio:isPaused()
	return self.paused;
end
