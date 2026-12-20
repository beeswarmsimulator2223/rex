-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useIsChatEnabledFromReason
-- Decompile time: 1.75 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useSignalState = require(Parent.SignalsReact).useSignalState
local getDeepValue = require(AppChat.Utils.getDeepValue)
local GetFriendsChatSettingsStore = require(AppChat.Stores.GetFriendsChatSettingsStore)
local FFlagAppChatUseSignalsForChatSettings = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)

return function(a1)
    -- Line: 13
    -- upvalues: FFlagAppChatUseSignalsForChatSettings (val), GetFriendsChatSettingsStore (val), useSignalState (val)
    -- upvalues: useSelector (val), getDeepValue (val)
    -- types: a1: string
    if not FFlagAppChatUseSignalsForChatSettings then
        return useSelector(function(a1_2) -- Line: 24; upvalues: getDeepValue (upval), a1 (val)
            return getDeepValue(a1_2, (("ChatAppReducer.ChatSettings.%*"):format(a1))) or false
        end)
    end

    local v1 = GetFriendsChatSettingsStore(false)

    return useSignalState(if a1 ~= "globalRulesEnabled" then if a1 ~= "privacySettingsEnabled" then v1.getThirdPartyPrivacySettingsEnabled else v1.getPrivacySettingsEnabled else v1.getGlobalRulesEnabled)
end