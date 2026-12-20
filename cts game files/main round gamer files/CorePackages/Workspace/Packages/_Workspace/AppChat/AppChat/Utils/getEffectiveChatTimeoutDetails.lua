-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getEffectiveChatTimeoutDetails
-- Decompile time: 6.56 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local ConversationChannels = require(AppChat.Models.ConversationChannels)

require(script.Parent.serializeChatTimeoutRange)

local FFlagAppChatEnforceTimeoutsOnUnfilteredChat = require(AppChat.Flags.FFlagAppChatEnforceTimeoutsOnUnfilteredChat)
local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions

return function(a1, a2, a3, a4)
    -- Line: 20
    -- upvalues: FFlagAppChatReactiveFeatureRestrictions (val), FFlagAppChatEnforceTimeoutsOnUnfilteredChat (val)
    -- upvalues: ConversationChannels (val)
    -- types: a4: number?
    local UnixTimestamp = a4 or DateTime.now().UnixTimestamp
    local endTimestamp = if not a1 then 0 else if not a1.endTimestamp then 0 else a1.endTimestamp
    local endTimestamp_2 = if not a2 then
        0
    else
        if not a2.endTimestamp then 0 else a2.endTimestamp
    local v1 = FFlagAppChatReactiveFeatureRestrictions

    if v1 then
        v1 = false

        if a1 ~= nil then
            v1 = a1.requiresAcknowledgement == true
        end
    end

    local v2 = FFlagAppChatReactiveFeatureRestrictions

    if v2 then
        v2 = false

        if a2 ~= nil then
            v2 = a2.requiresAcknowledgement == true
        end
    end

    local v3 = v1 or v2
    local v4 = if not (endTimestamp < endTimestamp_2) then a1 else a2
    local v5 = math.max(endTimestamp, endTimestamp_2)
    local v6 = true

    if not (UnixTimestamp < v5) then
        v6 = v3
    end

    return {
        isTimedOut = if not FFlagAppChatEnforceTimeoutsOnUnfilteredChat then
            v6 and a3 ~= ConversationChannels.ModerationType.TrustedComms
        else
            v6,
        timeoutEndTimestamp = v5,
        decisionEventId = if not v4 then nil else v4.decisionEventId,
        duration = if not v4 then nil else v4.duration,
        requiresAcknowledgement = if not FFlagAppChatReactiveFeatureRestrictions then nil else v3,
    }
end