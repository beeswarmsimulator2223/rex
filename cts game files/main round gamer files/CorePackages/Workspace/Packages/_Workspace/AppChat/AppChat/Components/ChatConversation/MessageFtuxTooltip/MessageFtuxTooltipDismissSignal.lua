-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.MessageFtuxTooltip.MessageFtuxTooltipDismissSignal
-- Decompile time: 1.46 ms

local Parent = (script:FindFirstAncestor("AppChat")).Parent
local Signal = (require(Parent.AppCommonLib)).Signal

require(script.Parent.MessageFtuxTooltipVariant)

local u15 = {}
u15.dismissed = Signal.new()

function u15.dismiss(a1) -- Line: 17; upvalues: u15 (val)
    u15.dismissed:fire(a1)
end

return u15