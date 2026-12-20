-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Impressions.registerDiscoveryImpressions
-- Decompile time: 3.64 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local SduiImpressionEventType = SduiCoreSystem.SduiImpressionEventType
local getSduiImpressionHandlerRegistry = SduiCoreSystem.getSduiImpressionHandlerRegistry
local FFlagSduiDevStoreSeeAllImpressionsLogging = require(Parent.SharedFlags).FFlagSduiDevStoreSeeAllImpressionsLogging
local FFlagSduiQueryImpressionsLogging = require(Parent.SharedFlags).FFlagSduiQueryImpressionsLogging
local FFlagSafetyResourceBannerTelemetry = (require(Parent.SharedFlags)).FFlagSafetyResourceBannerTelemetry

return function()
    -- Line: 15
    -- upvalues: SduiImpressionEventType (val), ServerDrivenUi (val), Parent (val)
    -- upvalues: FFlagSduiDevStoreSeeAllImpressionsLogging (val), FFlagSduiQueryImpressionsLogging (val)
    -- upvalues: FFlagSafetyResourceBannerTelemetry (val), getSduiImpressionHandlerRegistry (val)
    local v1 = {}
    v1[SduiImpressionEventType.filterImpressions] = {
        skipItemImpressionsLog = true,
        lazyHandler = function() -- Line: 18; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Impressions.SduiFilterImpressionsHandler)
        end,
    }
    v1[SduiImpressionEventType.gameImpressions] = {
        skipItemImpressionsLog = false,
        lazyHandler = function() -- Line: 24; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Impressions.SduiGameImpressionsHandler)
        end,
    }
    v1[SduiImpressionEventType.socialLinksImpressions] = {
        skipItemImpressionsLog = false,
        lazyHandler = function() -- Line: 30; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Impressions.SduiSocialLinksImpressionsHandler)
        end,
    }
    v1[SduiImpressionEventType.virtualEventImpressions] = {
        skipItemImpressionsLog = false,
        lazyHandler = function() -- Line: 36; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Impressions.SduiVirtualEventImpressionsHandler)
        end,
    }
    v1[SduiImpressionEventType.experienceStoreImpressions] = {
        skipItemImpressionsLog = false,
        lazyHandler = function() -- Line: 42; upvalues: ServerDrivenUi (upval)
            return require(ServerDrivenUi.Impressions.SduiEdpStoreImpressionsHandler)
        end,
    }
    v1[SduiImpressionEventType.marketplaceItemImpressions] = {
        skipItemImpressionsLog = false,
        lazyHandler = function() -- Line: 48; upvalues: Parent (upval)
            return require(Parent.AvatarExperienceAnalytics).getSduiMarketplaceItemImpressionsHandler()
        end,
    }
    local devStoreSeeAllImpressions = SduiImpressionEventType.devStoreSeeAllImpressions
    v1[devStoreSeeAllImpressions] = if not FFlagSduiDevStoreSeeAllImpressionsLogging then
        nil
    else
        {
            skipItemImpressionsLog = false,
            lazyHandler = function() -- Line: 55; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Impressions.SduiDevStoreSeeAllImpressionsHandler)
            end,
        }
    local queryImpressions = SduiImpressionEventType.queryImpressions
    v1[queryImpressions] = if not FFlagSduiQueryImpressionsLogging then
        nil
    else
        {
            skipItemImpressionsLog = true,
            lazyHandler = function() -- Line: 63; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Impressions.SduiQueryImpressionsHandler)
            end,
        }
    local safetyResourceBannerImpressions = SduiImpressionEventType.safetyResourceBannerImpressions
    v1[safetyResourceBannerImpressions] = if not FFlagSafetyResourceBannerTelemetry then
        nil
    else
        {
            skipItemImpressionsLog = true,
            lazyHandler = function() -- Line: 71; upvalues: ServerDrivenUi (upval)
                return require(ServerDrivenUi.Impressions.SduiSafetyResourceBannerImpressionsHandler)
            end,
        }

    getSduiImpressionHandlerRegistry().registerImpressionHandlerConfigs(v1)
end