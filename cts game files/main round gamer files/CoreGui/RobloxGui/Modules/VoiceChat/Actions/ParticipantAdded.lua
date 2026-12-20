-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Actions.ParticipantAdded
-- Decompile time: 1.14 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator

require(CorePackages.Packages.t)

local maybeAssert = require(RobloxGui.Modules.VoiceChat.Helpers.maybeAssert)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; upvalues: maybeAssert (val)
        maybeAssert(tonumber(a1) ~= nil)
        return {userId = tostring(a1)}
    end
)