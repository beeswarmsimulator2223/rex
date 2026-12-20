-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.ChatDetails.Logger
-- Decompile time: 0.52 ms

local AppChat = script:FindFirstAncestor("AppChat")
local v1 = require(AppChat.Logger):new("RoactChat.ChatDetails")

v1:setContext({screen = "ChatDetails"})

return v1