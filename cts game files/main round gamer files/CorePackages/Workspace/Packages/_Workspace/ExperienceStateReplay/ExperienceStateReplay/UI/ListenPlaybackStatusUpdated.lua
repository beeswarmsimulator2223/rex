-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.ListenPlaybackStatusUpdated
-- Decompile time: 1.38 ms

local ExperienceStateRecordingService = game:GetService("ExperienceStateRecordingService")
local SecondsToTimeStr = require(script.Parent.SecondsToTimeStr)

return {
    setupListener = function(a1) -- Line: 9; upvalues: ExperienceStateRecordingService (val), SecondsToTimeStr (val)
        ExperienceStateRecordingService.PlaybackStatusUpdated:Connect(function(a1_2, a2)
            -- Line: 10
            -- upvalues: a1 (val), SecondsToTimeStr (upval)
            a1.ScrubberPlayProgress.Size = UDim2.new(a1_2, 0, 1, 0)

            if a1.loadedLengthSeconds and a1.replayToLoadedStartSeconds then
                a1.CurrentTimeLabel.Text = SecondsToTimeStr.convertSecondsToTimeStr(a1_2 * a1.loadedLengthSeconds + a1.replayToLoadedStartSeconds)
            end
        end)
    end,
}