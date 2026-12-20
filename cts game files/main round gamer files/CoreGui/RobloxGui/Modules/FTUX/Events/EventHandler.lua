-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.EventHandler
-- Decompile time: 1.41 ms

local Parent = script.Parent.Parent
local PlatformEnum = require(Parent.Enums.PlatformEnum)
local VRFTUXEventHandler = require(Parent.Events.VR.VRFTUXEventHandler)
local Events = require(Parent.Events.Events)
local u16 = {[PlatformEnum.QuestVR] = VRFTUXEventHandler}

return {
    StartEvents = function(a1, a2, a3) -- Line: 14; upvalues: u16 (val), Events (val); types: a2: number, a3: function
        local v1 = u16[a1]
        local v2 = Events[a1][a2]

        if v2 then
            for k, v in pairs(v2) do
                v1.StartEvent(v, a3)
            end
        end
    end,
    StopEvents = function(a1, a2) -- Line: 25; upvalues: u16 (val), Events (val); types: a2: number
        local v1 = u16[a1]
        local v2 = Events[a1][a2]

        if v2 then
            for k, v in pairs(v2) do
                v1.StopEvent(v)
            end
        end
    end,
}