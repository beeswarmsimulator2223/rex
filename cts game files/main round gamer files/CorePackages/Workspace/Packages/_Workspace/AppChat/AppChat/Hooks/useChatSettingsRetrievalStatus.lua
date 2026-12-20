-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useChatSettingsRetrievalStatus
-- Decompile time: 1.77 ms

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
    if FFlagAppChatUseSignalsForChatSettings then
        return useSignalState(GetFriendsChatSettingsStore(false).getRetrievalStatus)
    end

    return useSelector(function(a1) -- Line: 16; upvalues: getDeepValue2 (upval)
        return getDeepValue2(a1, "ChatAppReducer.ChatSettings.retrievalStatus")
    end)
end