-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Toast.Logger
-- Decompile time: 3.17 ms

local AppChat = script:FindFirstAncestor("AppChat")
local v1 = require(AppChat.Logger):new("RoactChat.Toast")

v1:setContext({screen = "Toast"})

return v1