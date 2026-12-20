-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.Events.createEvent
-- Decompile time: 0.92 ms

local bindableEventQueue = require(script.Parent.bindableEventQueue)
return function(a1) -- Line: 3; upvalues: bindableEventQueue (val); types: a1: userdata
    return function(a1_2) -- Line: 4; upvalues: a1 (val), bindableEventQueue (upval)
        return function(...) -- Line: 5; upvalues: a1_2 (val), a1 (upval), bindableEventQueue (upval)
            local v1 = a1_2(...)

            if a1:GetAttribute("isConnected") ~= true then
                bindableEventQueue:add(v1)
                return
            end

            a1:Fire(v1)
        end
    end
end