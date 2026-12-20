-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.sendUnifiedClickItemDetailsEvent
-- Decompile time: 2.92 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local SharedFlags = require(Parent.SharedFlags)

require(Parent.AvatarExperienceNavigation)
require(Parent.AvatarExperienceModel)

local sendUnifiedEventForDeferredAction = require(script.Parent.sendUnifiedEventForDeferredAction)
local getMarketplaceUnifiedItemType = require(script.Parent.Utils.getMarketplaceUnifiedItemType)
local getUnifiedLoggingSurface = require(script.Parent.Utils.getUnifiedLoggingSurface)
local UnifiedEventLogEnums = require(script.Parent.UnifiedEventLogEnums)
local FFlagAXFixClickItemDetailsSurfaceLogging = SharedFlags.FFlagAXFixClickItemDetailsSurfaceLogging

return function(a1)
    -- Line: 28
    -- upvalues: sendUnifiedEventForDeferredAction (val), UnifiedEventLogEnums (val)
    -- upvalues: getMarketplaceUnifiedItemType (val), FFlagAXFixClickItemDetailsSurfaceLogging (val)
    -- upvalues: getUnifiedLoggingSurface (val)
    -- types: a1: table
    sendUnifiedEventForDeferredAction({
        elementName = "CLICK_ITEM_DETAILS",
        action = UnifiedEventLogEnums.MarketplaceUnifiedAction.UI_ELEMENT_CLICK,
        itemId = a1.itemId,
        itemType = getMarketplaceUnifiedItemType(a1.itemType),
        surface = if not FFlagAXFixClickItemDetailsSurfaceLogging then
            nil
        else
            getUnifiedLoggingSurface(a1.avatarRoute),
    })
end