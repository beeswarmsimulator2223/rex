-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Actions.BubbleChatEnabledChanged
-- Decompile time: 0.55 ms

local CorePackages = game:GetService("CorePackages")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator
local t = require(CorePackages.Packages.t)
local maybeAssert = require(script.Parent.Parent.Helpers.maybeAssert)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 7; upvalues: maybeAssert (val), t (val)
        maybeAssert(t.boolean(a1))
        return {enabled = a1}
    end
)