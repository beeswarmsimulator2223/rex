-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.VR.VRFTUXEventHandler
-- Decompile time: 2.48 ms

local Parent = script.Parent.Parent.Parent
local FirstPersonToggleEvent = require(Parent.Events.VR.FirstPersonToggleEvent)
local HapticFeedbackEvent = require(Parent.Events.VR.HapticFeedbackEvent)
local HapticFeedbackTwiceEvent = require(Parent.Events.VR.HapticFeedbackTwiceEvent)
local SoundFeedbackEvent = require(Parent.Events.VR.SoundFeedbackEvent)
local JumpEvent = require(Parent.Events.VR.JumpEvent)
local MoveToGoalEvent = require(Parent.Events.VR.MoveToGoalEvent)
local PerspectiveTooltipEvent = require(Parent.Events.VR.PerspectiveTooltipEvent)
local MovementTooltipEvent = require(Parent.Events.VR.MovementTooltipEvent)
local LeaveGameIconHighlightEvent = require(Parent.Events.VR.LeaveGameIconHighlightEvent)
local PlatformEnum = require(Parent.Enums.PlatformEnum)
local FTUXEventTypes = require(Parent.Resources.FTUXEventTypes)

require(script.Parent.Parent.EventType)

local u64 = FTUXEventTypes[PlatformEnum.QuestVR]

return {
    Name = "VRFTUXEventHandler",
    StartEvent = function(a1, a2)
        -- Line: 25
        -- upvalues: u64 (val), FirstPersonToggleEvent (val), MoveToGoalEvent (val), JumpEvent (val)
        -- upvalues: PerspectiveTooltipEvent (val), MovementTooltipEvent (val), HapticFeedbackEvent (val)
        -- upvalues: SoundFeedbackEvent (val), HapticFeedbackTwiceEvent (val), LeaveGameIconHighlightEvent (val)
        -- types: a2: function
        if a1 == u64.FirstPersonToggleEvent then
            task.spawn(FirstPersonToggleEvent.StartEvent, a2)
            return
        end

        if a1 == u64.MoveToGoalEvent then
            task.spawn(MoveToGoalEvent.StartEvent, a2)
            return
        end

        if a1 == u64.JumpEvent then
            task.spawn(JumpEvent.StartEvent, a2)
            return
        end

        if a1 == u64.PerspectiveTooltipEvent then
            task.spawn(PerspectiveTooltipEvent.StartEvent)
            return
        end

        if a1 == u64.MovementTooltipEvent then
            task.spawn(MovementTooltipEvent.StartEvent)
            return
        end

        if a1 == u64.HapticFeedbackEvent then
            task.spawn(HapticFeedbackEvent.StartEvent)
            return
        end

        if a1 == u64.SoundFeedbackEvent then
            task.spawn(SoundFeedbackEvent.StartEvent)
            return
        end

        if a1 == u64.HapticFeedbackTwiceEvent then
            task.spawn(HapticFeedbackTwiceEvent.StartEvent)
            return
        end

        if a1 == u64.LeaveGameIconHighlightEvent then
            task.spawn(LeaveGameIconHighlightEvent.StartEvent)
            return
        end

        warn("Unmapped VRFTUX event type: " .. tostring(a1))
    end,
    StopEvent = function(a1)
        -- Line: 49
        -- upvalues: u64 (val), FirstPersonToggleEvent (val), MoveToGoalEvent (val), JumpEvent (val)
        -- upvalues: PerspectiveTooltipEvent (val), MovementTooltipEvent (val), LeaveGameIconHighlightEvent (val)
        if a1 == u64.FirstPersonToggleEvent then
            task.spawn(FirstPersonToggleEvent.StopEvent)
            return
        end

        if a1 == u64.MoveToGoalEvent then
            task.spawn(MoveToGoalEvent.StopEvent)
            return
        end

        if a1 == u64.JumpEvent then
            task.spawn(JumpEvent.StopEvent)
            return
        end

        if a1 == u64.PerspectiveTooltipEvent then
            task.spawn(PerspectiveTooltipEvent.StopEvent)
            return
        end

        if a1 == u64.MovementTooltipEvent then
            task.spawn(MovementTooltipEvent.StopEvent)
            return
        end

        if a1 == u64.LeaveGameIconHighlightEvent then
            task.spawn(LeaveGameIconHighlightEvent.StopEvent)
            return
        end

        if a1 == u64.HapticFeedbackTwiceEvent
            or a1 == u64.HapticFeedbackEvent
            or a1 == u64.SoundFeedbackEvent then
            return
        end

        warn("Unmapped VRFTUX event type: " .. tostring(a1))
    end,
}