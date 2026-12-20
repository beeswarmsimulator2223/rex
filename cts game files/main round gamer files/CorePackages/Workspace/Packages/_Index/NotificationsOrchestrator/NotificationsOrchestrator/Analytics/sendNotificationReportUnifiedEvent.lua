-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationsOrchestrator.NotificationsOrchestrator.Analytics.sendNotificationReportUnifiedEvent
-- Decompile time: 3.62 ms

local HttpService = game:GetService("HttpService")
local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
local Parent = NotificationsOrchestrator.Parent
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local MarketplaceUnifiedAction = AvatarExperienceAnalytics.UnifiedEventLogEnums.MarketplaceUnifiedAction
local sendPassthroughUnifiedEventLog = AvatarExperienceAnalytics.sendPassthroughUnifiedEventLog
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface

require(NotificationsOrchestrator.Types)

local u26 = {
    suppressed = true,
    submitDropped = true,
    capReached = true,
    promoteDropped = true,
    revoked = true,
}

local function metadataString(a1) -- Line: 59; types: a1: string?
    if a1 == nil then
        return nil
    end

    return (tostring(a1))
end

local function actionFor(a1) -- Line: 66; upvalues: MarketplaceUnifiedAction (val), u26 (val); types: a1: table
    if a1.eventType == "mounted" then
        return nil
    end

    if a1.eventType == "viewed" then
        return MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION
    end

    if a1.eventType ~= "activated" and a1.eventType ~= "dismissed" then
        if a1.eventType == "queued" then
            return 12
        end

        if u26[a1.eventType] then
            return 13
        end

        return nil
    end

    return MarketplaceUnifiedAction.UI_ELEMENT_CLICK
end

local function metadataFor(a1) -- Line: 88; upvalues: HttpService (val); types: a1: table
    local v1 = {eventType = tostring(a1.eventType)}
    local reason = a1.reason
    v1.reason = if reason ~= nil then tostring(reason) else nil
    local actionId = a1.actionId
    v1.actionId = if actionId ~= nil then tostring(actionId) else nil
    local handle = a1.handle
    v1.handle = if handle ~= nil then tostring(handle) else nil
    local lifecycleKey = a1.lifecycleKey
    v1.lifecycleKey = if lifecycleKey ~= nil then tostring(lifecycleKey) else nil
    local source = a1.source
    v1.source = if source ~= nil then tostring(source) else nil

    return HttpService:JSONEncode(v1)
end

return {
    send = function(a1)
        -- Line: 100
        -- upvalues: MarketplaceUnifiedAction (val), u26 (val), UnifiedLoggingSurface (val), metadataFor (val)
        -- upvalues: AvatarExperienceAnalytics (val), sendPassthroughUnifiedEventLog (val), sendUnifiedEventLog (val)
        -- types: a1: table
        local UI_ELEMENT_IMPRESSION

        if (if a1.eventType ~= "mounted" then
            if a1.eventType ~= "viewed" then
                if a1.eventType == "activated" then
                    MarketplaceUnifiedAction.UI_ELEMENT_CLICK
                else
                    if a1.eventType ~= "dismissed" then
                        if a1.eventType ~= "queued" then
                            if not u26[a1.eventType] then nil else 13
                        else
                            12
                    else
                        MarketplaceUnifiedAction.UI_ELEMENT_CLICK
            else
                MarketplaceUnifiedAction.UI_ELEMENT_IMPRESSION
        else
            nil)
            == nil then
            return
        end

        local v1 = {
            action = UI_ELEMENT_IMPRESSION,
            surface = UnifiedLoggingSurface.IN_EXPERIENCE_NOTIFICATIONS,
            elementName = a1.slot,
            elementMetadata = metadataFor(a1),
            universeId = game.GameId,
            itemId = a1.itemId,
            itemType = a1.itemType,
        }

        if AvatarExperienceAnalytics.Flags.FFlagAXUnifiedEventStrictPayloads then
            sendPassthroughUnifiedEventLog(v1)
            return
        end

        sendUnifiedEventLog(v1)
    end,
}