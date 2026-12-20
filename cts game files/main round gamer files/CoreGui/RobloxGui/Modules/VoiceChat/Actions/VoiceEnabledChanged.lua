-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VoiceChat.Actions.VoiceEnabledChanged
-- Decompile time: 0.90 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator
local t = require(CorePackages.Packages.t)
local maybeAssert = require(RobloxGui.Modules.VoiceChat.Helpers.maybeAssert)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 9; upvalues: maybeAssert (val), t (val)
        maybeAssert(t.boolean(a1))
        return {enabled = a1}
    end
)