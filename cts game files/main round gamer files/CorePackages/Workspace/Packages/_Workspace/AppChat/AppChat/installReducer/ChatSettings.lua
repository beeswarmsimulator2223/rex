-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.installReducer.ChatSettings
-- Decompile time: 5.12 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local AppChatNetworking = require(Parent.AppChatNetworking)
local Cryo = require(Parent.Cryo)
local Rodux = require(Parent.Rodux)
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus
local ThirdPartyChatSettingsLoaded = require(AppChat.Actions.ThirdPartyChatSettingsLoaded)
local v1 = {
    accountChatRetrieved = false,
    accountChatEnabled = false,
    chatEnabled = false,
    groupChatEnabled = false,
    privacySettingsEnabled = false,
    globalRulesEnabled = false,
    thirdPartyPrivacySettingsRetrieved = false,
    thirdPartyPrivacySettingsEnabled = false,
    retrievalStatus = RetrievalStatus.NotStarted,
}

local function checkRetrievals(a1) -- Line: 35; upvalues: Cryo (val), RetrievalStatus (val); types: a1: table
    if a1.accountChatRetrieved and a1.thirdPartyPrivacySettingsRetrieved then
        local union = Cryo.Dictionary.union
        local v1 = {}
        local accountChatEnabled = a1.accountChatEnabled and a1.thirdPartyPrivacySettingsEnabled
        v1.chatEnabled = accountChatEnabled
        v1.retrievalStatus = RetrievalStatus.Done

        return union(a1, v1)
    end

    return a1
end

local function handleGetMetadataSucceeded(a1, a2)
    -- Line: 52
    -- upvalues: checkRetrievals (val), Cryo (val)
    -- types: a1: table
    local responseBody = a2.responseBody
    local union = Cryo.Dictionary.union
    local v1 = {
        accountChatRetrieved = true,
        chatUserMessagesEnabled = responseBody.isChatUserMessagesEnabled,
        accountChatEnabled = responseBody.isChatEnabled,
    }
    local isChatEnabled = responseBody.isChatEnabled
        and responseBody.isGroupChatEnabledByPrivacySetting == "enabled"
    v1.groupChatEnabled = isChatEnabled
    v1.privacySettingsEnabled = responseBody.isChatEnabledByPrivacySetting == "enabled"
    v1.globalRulesEnabled = responseBody.isChatEnabledByGlobalRules == "enabled"

    return checkRetrievals(union(a1, v1))
end

local createReducer = Rodux.createReducer
local v2 = {}

v2[ThirdPartyChatSettingsLoaded.name] = function(a1, a2)
    -- Line: 45
    -- upvalues: checkRetrievals (val), Cryo (val)
    -- types: a1: table
    return checkRetrievals(
        Cryo.Dictionary.union(
            a1,
            {
                thirdPartyPrivacySettingsRetrieved = a2.status ~= Enum.ChatRestrictionStatus.Unknown,
                thirdPartyPrivacySettingsEnabled = a2.status == Enum.ChatRestrictionStatus.NotRestricted,
            }
        )
    )
end

v2[AppChatNetworking.rodux.GetMetadata.Succeeded.name] = function(a1, a2)
    -- Line: 66
    -- upvalues: handleGetMetadataSucceeded (val)
    -- types: a1: table
    return handleGetMetadataSucceeded(a1, a2)
end

function v2.Debug_GroupChatEnabledToggled(a1, a2) -- Line: 70; upvalues: Cryo (val); types: a1: table
    return Cryo.Dictionary.union(
        a1,
        {groupChatEnabled = not a1.groupChatEnabled}
    )
end

return createReducer(v1, v2)