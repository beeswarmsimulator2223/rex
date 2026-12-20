-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Actions.SetMessageText
-- Decompile time: 0.66 ms

local CorePackages = game:GetService("CorePackages")
local ExpChat = require(CorePackages.Workspace.Packages.ExpChat)
local makeActionCreator = (require(CorePackages.Packages.Rodux)).makeActionCreator
local t = require(CorePackages.Packages.t)
local maybeAssert = require(script.Parent.Parent.Helpers.maybeAssert)
local u29 = t.tuple(t.string, t.string)

return makeActionCreator(
    script.Name,
    function(a1, a2) -- Line: 10; upvalues: maybeAssert (val), u29 (val), ExpChat (val)
        maybeAssert(u29(a1, a2))
        ExpChat.Events.LegacyBubbleTextUpdated(a1, a2)

        return {messageId = a1, newText = a2}
    end
)