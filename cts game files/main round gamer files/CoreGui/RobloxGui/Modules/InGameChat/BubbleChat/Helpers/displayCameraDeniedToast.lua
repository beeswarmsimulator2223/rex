-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Helpers.displayCameraDeniedToast
-- Decompile time: 0.81 ms

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local Promise = require(CorePackages.Packages.Promise)
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local TrackerMenu = require(RobloxGui.Modules.Tracker.TrackerMenu)
local TrackerPromptType = require(RobloxGui.Modules.Tracker.TrackerPromptType)

return function() -- Line: 10; upvalues: TrackerMenu (val), TrackerPromptType (val), Promise (val)
    TrackerMenu:showPrompt(TrackerPromptType.None)

    ;(Promise.delay(0.016666666666666666)):andThen(function()
        -- Line: 12
        -- upvalues: TrackerMenu (upval), TrackerPromptType (upval)
        TrackerMenu:showPrompt(TrackerPromptType.VideoNoPermission)
    end)
end