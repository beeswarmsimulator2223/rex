-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.useIsARButtonVisible
-- Decompile time: 1.13 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local SignalsReact = require(Parent.SignalsReact)
local GetChatStatusStore = require(ExpChat.Stores.GetChatStatusStore)
local GetPresetChatStore = require(ExpChat.Stores.GetPresetChatStore)
local getIsARButtonVisible = require(ExpChat.getIsARButtonVisible)

return function()
    -- Line: 21
    -- upvalues: GetChatStatusStore (val), SignalsReact (val), GetPresetChatStore (val), getIsARButtonVisible (val)
    local v1 = SignalsReact.useSignalState((GetChatStatusStore(false)).getChatStatus)
    local v2 = GetPresetChatStore(false)

    return getIsARButtonVisible(v1, SignalsReact.useSignalState(v2.getIsEnabled), (SignalsReact.useSignalState(v2.getAccessLevel)))
end