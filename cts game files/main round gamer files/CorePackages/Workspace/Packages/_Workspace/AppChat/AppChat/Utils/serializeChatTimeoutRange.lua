-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.serializeChatTimeoutRange
-- Decompile time: 1.47 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
require(Parent.AppChatNetworking)

local FFlagAppChatReactiveFeatureRestrictions = require(Parent.SharedFlags).FFlagAppChatReactiveFeatureRestrictions

return function(a1, a2) -- Line: 18; upvalues: FFlagAppChatReactiveFeatureRestrictions (val); types: a2: number?
    local v1 = DateTime.now()
    local UnixTimestamp = (DateTime.fromIsoDate(a1.start_time) or v1).UnixTimestamp
    local UnixTimestamp_2 = (DateTime.fromIsoDate(a1.end_time) or v1).UnixTimestamp
    local v2 = {
        endTimestamp = math.clamp((a2 or v1.UnixTimestamp) + a1.time_remaining, -17987443200, 253402300799),
        decisionEventId = a1.decision_event_id,
    }
    v2.duration = math.clamp(UnixTimestamp_2 - UnixTimestamp, 0, 253402300799)
    v2.requiresAcknowledgement = if not FFlagAppChatReactiveFeatureRestrictions then
        nil
    else
        a1.requires_acknowledgement == true

    return v2
end