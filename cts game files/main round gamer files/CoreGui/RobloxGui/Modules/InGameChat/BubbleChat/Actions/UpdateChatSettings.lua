-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Actions.UpdateChatSettings
-- Decompile time: 1.02 ms

local CorePackages = game:GetService("CorePackages")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator
local t = require(CorePackages.Packages.t)
local maybeAssert = require(script.Parent.Parent.Helpers.maybeAssert)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 10; upvalues: maybeAssert (val), t (val)
        maybeAssert(t.table(a1))
        return {settings = a1}
    end
)