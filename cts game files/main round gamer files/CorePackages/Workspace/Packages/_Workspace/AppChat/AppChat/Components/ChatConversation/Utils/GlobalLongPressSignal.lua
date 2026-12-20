-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.Utils.GlobalLongPressSignal
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local u11 = require(Parent.AppCommonLib).Signal.new()

return {
    dismissed = u11,
    dismiss = function() -- Line: 14; upvalues: u11 (val)
        u11:fire()
    end,
}