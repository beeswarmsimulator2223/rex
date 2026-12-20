-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.EventReceivers.openConversationRequestSignal
-- Decompile time: 0.46 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local AppCommonLib = require(Parent.AppCommonLib)

require(Parent.SocialCommon)

return (AppCommonLib.Signal.new())