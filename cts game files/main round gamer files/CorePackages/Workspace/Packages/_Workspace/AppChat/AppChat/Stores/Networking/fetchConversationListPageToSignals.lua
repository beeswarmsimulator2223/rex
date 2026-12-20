-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Stores.Networking.fetchConversationListPageToSignals
-- Decompile time: 0.89 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local Promise = require(Parent.Promise)
local GetConversationPageDataHydration = require(AppChat.Stores.GetConversationPageDataHydration)

return function(a1) -- Line: 12; upvalues: GetConversationPageDataHydration (val), Promise (val); types: a1: table?
    GetConversationPageDataHydration.fetchPage(if a1 == nil then nil else a1.cursor)
    return Promise.resolve(nil)
end