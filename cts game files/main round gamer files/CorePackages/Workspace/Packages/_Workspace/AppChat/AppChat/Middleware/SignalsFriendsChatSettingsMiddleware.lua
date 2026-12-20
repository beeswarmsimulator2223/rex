-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Middleware.SignalsFriendsChatSettingsMiddleware
-- Decompile time: 1.76 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local FFlagAppChatUseSignalsForChatSettings = require(AppChat.Flags.FFlagAppChatUseSignalsForChatSettings)
local ThirdPartyChatSettingsLoaded = require(AppChat.Actions.ThirdPartyChatSettingsLoaded)
local GetFriendsChatMetadataStore = require(AppChat.Stores.GetFriendsChatMetadataStore)
local GetFriendsChatSettingsStore = require(AppChat.Stores.GetFriendsChatSettingsStore)
local u27 = {}

u27[AppChatNetworking.rodux.GetMetadata.Succeeded.name] = function(a1)
    -- Line: 11
    -- upvalues: GetFriendsChatMetadataStore (val)
    GetFriendsChatMetadataStore(false).updateFriendsChatMetadata(a1.responseBody)
end

u27[ThirdPartyChatSettingsLoaded.name] = function(a1) -- Line: 15; upvalues: GetFriendsChatSettingsStore (val)
    GetFriendsChatSettingsStore(false).setThirdPartyChatRestrictionStatus(a1.status)
end

return function(a1, a2)
    -- Line: 24
    -- upvalues: FFlagAppChatUseSignalsForChatSettings (val), u27 (val)
    -- types: a1: function
    return function(a1_2) -- Line: 25; upvalues: a1 (val), FFlagAppChatUseSignalsForChatSettings (upval), u27 (upval)
        local v1 = a1(a1_2)

        if FFlagAppChatUseSignalsForChatSettings then
            return v1
        end

        local v2 = u27[a1_2.type]

        if v2 then
            v2(a1_2)
        end

        return v1
    end
end