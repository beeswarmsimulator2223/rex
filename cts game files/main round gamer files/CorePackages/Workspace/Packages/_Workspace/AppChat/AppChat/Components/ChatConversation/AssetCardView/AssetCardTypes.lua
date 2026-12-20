-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatConversation.AssetCardView.AssetCardTypes
-- Decompile time: 1.35 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Foundation = require(Parent.Foundation)

require(Parent.React)

local ButtonVariant = Foundation.Enums.ButtonVariant
require(AppChat.Components.ChatConversation.Grouping.MessageGroupShape)

return table.freeze({Status = table.freeze({Loading = "Loading", Ready = "Ready", Error = "Error"})})