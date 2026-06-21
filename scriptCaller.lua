-- Author:Rafik
-- Name:scriptCaller
-- Description:
-- Icon:
-- Hide: no

ScriptCaller = {}

function ScriptCaller:keyEvent(unicode, sym, modifier, isDown)
    if isDown and sym == Input.KEY_KP_4 then
		  print("Hello script caller!")
    end
end

function ScriptCaller:debug()
    print("debug")
end

-- if listener ~= nil then
--     removeDrawListener(listener)
--     listener = nil
-- else
--     listener = addDrawListener("debug")
-- end

-- debug()

-- ScriptCaller.keyEvent()

function editor()
  print("main function")
end