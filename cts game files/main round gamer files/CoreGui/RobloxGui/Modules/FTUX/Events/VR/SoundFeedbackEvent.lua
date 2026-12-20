-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FTUX.Events.VR.SoundFeedbackEvent
-- Decompile time: 0.36 ms

require(script.Parent.Parent.EventType)
return {
    Name = "SoundFeedbackEvent",
    StartEvent = function() -- Line: 9
        local Sound = Instance.new("Sound")
        Sound.Parent = game.Workspace
        Sound.SoundId = "rbxassetid://10066947742"
        Sound.Volume = 1

        Sound:Play()
    end,
}