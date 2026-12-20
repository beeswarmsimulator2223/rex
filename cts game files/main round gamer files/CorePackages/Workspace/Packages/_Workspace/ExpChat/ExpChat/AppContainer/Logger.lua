-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.AppContainer.Logger
-- Decompile time: 0.44 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Logger = require(ExpChat.Parent.ExpChatShared).Logger

return Logger:new(Logger.name .. "/AppContainer")