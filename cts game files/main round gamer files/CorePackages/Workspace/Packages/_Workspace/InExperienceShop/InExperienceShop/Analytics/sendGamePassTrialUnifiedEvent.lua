-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.sendGamePassTrialUnifiedEvent
-- Decompile time: 2.01 ms

local HttpService = game:GetService("HttpService")
local Parent = (script:FindFirstAncestor("InExperienceShop")).Parent
local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local UnifiedEventLogEnums = AvatarExperienceAnalytics.UnifiedEventLogEnums
local MarketplaceUnifiedActionNumbers = UnifiedEventLogEnums.MarketplaceUnifiedActionNumbers
local MarketplaceUnifiedItemType = UnifiedEventLogEnums.MarketplaceUnifiedItemType
local sendPassthroughUnifiedEventLog = AvatarExperienceAnalytics.sendPassthroughUnifiedEventLog
local sendUnifiedEventLog = AvatarExperienceAnalytics.sendUnifiedEventLog
local getShopUnifiedLoggingSurface = require(script.Parent.getShopUnifiedLoggingSurface)

return {
    trialElement = "GAME_PASS_TRIAL",
    send = function(a1)
        -- Line: 32
        -- upvalues: getShopUnifiedLoggingSurface (val), MarketplaceUnifiedItemType (val), HttpService (val)
        -- upvalues: AvatarExperienceAnalytics (val), sendPassthroughUnifiedEventLog (val), sendUnifiedEventLog (val)
        -- types: a1: table
        local v1 = {
            action = a1.action,
            surface = getShopUnifiedLoggingSurface(a1.shopPageType),
            itemId = a1.itemId,
            itemType = MarketplaceUnifiedItemType.GAME_PASS,
            elementName = a1.elementName,
        }
        local universeId = if a1.universeId == nil then game.GameId else a1.universeId
        v1.universeId = universeId

        if a1.trialStatus ~= nil then
            v1.trialStatus = a1.trialStatus
        end

        if a1.metadata ~= nil then
            v1.elementMetadata = HttpService:JSONEncode(a1.metadata)
        end

        if AvatarExperienceAnalytics.Flags.FFlagAXUnifiedEventStrictPayloads then
            sendPassthroughUnifiedEventLog(v1)
            return
        end

        sendUnifiedEventLog(v1)
    end,
    clickAction = MarketplaceUnifiedActionNumbers.UI_ELEMENT_CLICK,
    impressionAction = MarketplaceUnifiedActionNumbers.UI_ELEMENT_IMPRESSION,
    successAction = MarketplaceUnifiedActionNumbers.SUCCESS,
    failureAction = MarketplaceUnifiedActionNumbers.FAILURE,
}