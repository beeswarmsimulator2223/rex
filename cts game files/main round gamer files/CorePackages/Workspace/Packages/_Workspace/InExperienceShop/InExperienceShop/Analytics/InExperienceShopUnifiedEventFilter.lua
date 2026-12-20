-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceShop.InExperienceShop.Analytics.InExperienceShopUnifiedEventFilter
-- Decompile time: 5.18 ms

local Parent = script:FindFirstAncestor("InExperienceShop").Parent
local UnifiedEventLogEnums = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums
local MarketplaceUnifiedAction = UnifiedEventLogEnums.MarketplaceUnifiedAction
local MarketplaceUnifiedItemType = UnifiedEventLogEnums.MarketplaceUnifiedItemType
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local u17 = {}
local u18 = {
    [UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_HOME] = true,
    [UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_DETAILS] = true,
    [UnifiedLoggingSurface.IN_EXPERIENCE_SHOP_SEARCH] = true,
}
local u25 = {
    [MarketplaceUnifiedItemType.GAME_PASS] = true,
    [MarketplaceUnifiedItemType.DEVELOPER_PRODUCT] = true,
    [MarketplaceUnifiedItemType.ROBUX] = true,
    [MarketplaceUnifiedItemType.ROBUX_WITH_BONUS] = true,
}

function u17.hasItemId(a1) -- Line: 30
    local itemId = a1.itemId
    local v1 = false

    if itemId ~= nil then
        v1 = itemId ~= ""
    end

    return v1
end

function u17.hasValidItemType(a1) -- Line: 35; upvalues: u25 (val)
    local itemType = a1.itemType
    local v1 = false

    if itemType ~= nil then
        v1 = u25[itemType] == true
    end

    return v1
end

function u17.hasValidAction(a1) -- Line: 40; upvalues: MarketplaceUnifiedAction (val)
    local action = a1.action
    local v1 = false

    if action ~= nil then
        v1 = action ~= MarketplaceUnifiedAction.UNDEFINED_ACTION
    end

    return v1
end

function u17.hasValidSurface(a1) -- Line: 45; upvalues: u18 (val)
    local surface = a1.surface
    local v1 = false

    if surface ~= nil then
        v1 = u18[surface] == true
    end

    return v1
end

function u17.hasValidSizeAndPosition(a1) -- Line: 50; upvalues: MarketplaceUnifiedAction (val)
    local action = a1.action

    if action ~= MarketplaceUnifiedAction.ITEM_IMPRESSION
        and action ~= MarketplaceUnifiedAction.ITEM_SELECTED
        and action ~= MarketplaceUnifiedAction.ITEM_DESELECTED
        and action ~= MarketplaceUnifiedAction.PURCHASE_SUCCESS then
        return true
    end

    local v1 = a1.screenSizeWidth or 0
    local v2 = a1.screenSizeHeight or 0
    local v3 = a1.elementSizeWidth or 0
    local v4 = a1.elementSizeHeight or 0
    local v5 = a1.gridPositionRow or 0
    local v6 = a1.gridPositionColumn or 0
    local v7 = false

    if v1 > 0 then
        v7 = false

        if v2 > 0 then
            v7 = false

            if v3 > 0 then
                v7 = false

                if v4 > 0 then
                    v7 = false

                    if v5 > 0 then
                        v7 = v6 > 0
                    end
                end
            end
        end
    end

    return v7
end

function u17.hasUniverseId(a1) -- Line: 76
    local universeId = a1.universeId

    if typeof(universeId) == "number" then
        return universeId > 0
    end

    if typeof(universeId) == "string" then
        return universeId ~= ""
    end

    return false
end

function u17.filter(a1) -- Line: 87; upvalues: u17 (val)
    local v1 = u17.hasItemId(a1)
    local v2 = u17.hasValidItemType(a1)
    local v3 = u17.hasValidAction(a1)
    local v4 = u17.hasValidSurface(a1)
    local v5 = u17.hasValidSizeAndPosition(a1)
    local v6 = u17.hasUniverseId(a1)
    local v7 = v1 and v2 and v3 and v4 and v5 and v6

    if not v7 then
        local v8 = ""

        if not v1 then
            v8 = v8 .. "hasItemId "
        end

        if not v2 then
            v8 = v8 .. "hasValidItemType "
        end

        if not v3 then
            v8 = v8 .. "hasValidAction "
        end

        if not v4 then
            v8 = v8 .. "hasValidSurface "
        end

        if not v5 then
            v8 = v8 .. "hasValidSizeAndPosition "
        end

        if not v6 then
            v8 = v8 .. "hasUniverseId "
        end

        warn("Failed to send in-experience shop unified event. Failing Check(s): " .. v8)
    end

    return v7
end

return u17