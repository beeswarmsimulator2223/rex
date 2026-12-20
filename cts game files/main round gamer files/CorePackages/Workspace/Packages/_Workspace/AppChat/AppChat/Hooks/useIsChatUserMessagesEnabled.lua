-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useIsChatUserMessagesEnabled
-- Decompile time: 1.25 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local getDeepValue2 = require(AppChat.Utils.getDeepValue2)
local GetFriendsChatSettingsStore = require(AppChat.Stores.GetFriendsChatSettingsStore)
local FFlagAppChatUseSignalsForChatSettings = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)

return function()
    -- Line: 11
    -- upvalues: FFlagAppChatUseSignalsForChatSettings (val), useSignalState (val), GetFriendsChatSettingsStore (val)
    -- upvalues: useSelector (val), getDeepValue2 (val)
    local v1 = if not FFlagAppChatUseSignalsForChatSettings then
        useSelector(function(a1) -- Line: 14; upvalues: getDeepValue2 (upval)
            return getDeepValue2(a1, "ChatAppReducer.ChatSettings.chatUserMessagesEnabled")
        end)
    else
        useSignalState(GetFriendsChatSettingsStore(false).getChatUserMessagesEnabled)

    if v1 == nil then
        return true
    end

    return v1
end