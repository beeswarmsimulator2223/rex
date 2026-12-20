-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.showChatEnabledUI
-- Decompile time: 0.64 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local isUserChatEnabled = require(ExpChat.isUserChatEnabled)

return function(a1) -- Line: 10; upvalues: isUserChatEnabled (val); types: a1: string
    return isUserChatEnabled(a1) or a1 == "NoOne"
end