-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useIsGroupChatEnabled
-- Decompile time: 2.36 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local getDeepValue = require(AppChat.Utils.getDeepValue)
local GetFriendsChatSettingsStore = require(AppChat.Stores.GetFriendsChatSettingsStore)
local FFlagAppChatUseSignalsForChatSettings = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)

return function()
    -- Line: 11
    -- upvalues: FFlagAppChatUseSignalsForChatSettings (val), useSignalState (val), GetFriendsChatSettingsStore (val)
    -- upvalues: useSelector (val), getDeepValue (val)
    if FFlagAppChatUseSignalsForChatSettings then
        return useSignalState(GetFriendsChatSettingsStore(false).getGroupChatEnabled)
    end

    return useSelector(function(a1) -- Line: 16; upvalues: getDeepValue (upval)
        return getDeepValue(a1, "ChatAppReducer.ChatSettings.groupChatEnabled") or false
    end)
end