-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Utils.getUserSendEligibilityStatus
-- Decompile time: 2.21 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local DataHydration = require(Parent.DataHydration)

require(Parent.Signals)

local GetChatModerationStatusDataHydration = require(AppChat.Stores.GetChatModerationStatusDataHydration)
local getEffectiveChatTimeoutDetails = require(AppChat.Utils.getEffectiveChatTimeoutDetails)
local toTimeoutEntry = require(AppChat.Utils.toTimeoutEntry)

return function(a1)
    -- Line: 20
    -- upvalues: GetChatModerationStatusDataHydration (val), DataHydration (val), getEffectiveChatTimeoutDetails (val)
    -- upvalues: toTimeoutEntry (val)
    -- types: a1: table
    if not a1.isAvailable then
        return "ineligible"
    end

    local v1 = GetChatModerationStatusDataHydration().getUserStatus()
    local v2 = v1.status(a1.scope)

    if v2 == DataHydration.DataStatus.NotReady then
        return "loading"
    end

    if v2 ~= DataHydration.DataStatus.Failed
        and getEffectiveChatTimeoutDetails(toTimeoutEntry(v1.data(a1.scope)), nil, nil, a1.currentTimestamp).isTimedOut then
        return "ineligible"
    end

    return "eligible"
end