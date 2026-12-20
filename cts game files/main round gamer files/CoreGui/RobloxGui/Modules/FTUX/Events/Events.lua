-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.Events
-- Decompile time: 1.11 ms

local Parent = script.Parent.Parent
local PlatformEnum = require(Parent.Enums.PlatformEnum)
local v1 = require(Parent.Resources.FTUXEventTypes)[PlatformEnum.QuestVR]
local v2 = {}
v2[PlatformEnum.QuestVR] = {
    {v1.PerspectiveTooltipEvent, v1.FirstPersonToggleEvent, v1.HapticFeedbackEvent},
    {
        v1.MovementTooltipEvent,
        v1.MoveToGoalEvent,
        v1.SoundFeedbackEvent,
        v1.HapticFeedbackTwiceEvent,
    },
    {v1.HapticFeedbackEvent, v1.SoundFeedbackEvent},
    {v1.SoundFeedbackEvent, v1.LeaveGameIconHighlightEvent},
}

return v2