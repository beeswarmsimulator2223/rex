-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Actions.VoiceStateChanged
-- Decompile time: 0.83 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator
local t = require(CorePackages.Packages.t)
local maybeAssert = require(RobloxGui.Modules.VoiceChat.Helpers.maybeAssert)

return makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 9; upvalues: maybeAssert (val), t (val)
        maybeAssert(tonumber(a1) ~= nil)
        maybeAssert(t.string(a2))

        return {userId = tostring(a1), newState = a2}
    end
)