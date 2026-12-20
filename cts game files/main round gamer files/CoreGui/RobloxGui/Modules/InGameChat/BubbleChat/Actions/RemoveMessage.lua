-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Actions.RemoveMessage
-- Decompile time: 0.95 ms

local CorePackages = game:GetService("CorePackages")
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator
local maybeAssert = require(script.Parent.Parent.Helpers.maybeAssert)
local Types = require(script.Parent.Parent.Types)

return makeActionCreator(
    script.Name,
    function(a1) -- Line: 7; upvalues: maybeAssert (val), Types (val)
        maybeAssert(Types.IMessage(a1))
        return {message = a1}
    end
)