-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.ItemStatus
-- Decompile time: 1.43 ms

local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local useDesignTokens = require(Parent.Style).useDesignTokens
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local StyledTextLabel = require(Parent.UIBlox).App.Text.StyledTextLabel
local ItemStatusToItemStatusKey = require(BulkPurchaseApp.Enums.ItemStatusToItemStatusKey)
local ItemStatusKeyToLocalizationKey = require(BulkPurchaseApp.Enums.ItemStatusKeyToLocalizationKey)

local function mapTokens(a1) -- Line: 12
    return {
        successColor = a1.Color.System.Success,
        failureColor = a1.Color.System.Alert,
        fontStyle = a1.Typography.BodySmall,
    }
end

return function(a1)
    -- Line: 24
    -- upvalues: useDesignTokens (val), mapTokens (val), useLocalization (val), ItemStatusKeyToLocalizationKey (val)
    -- upvalues: ItemStatusToItemStatusKey (val), React (val), StyledTextLabel (val)
    local v1 = useDesignTokens(mapTokens)
    return React.createElement(
        StyledTextLabel,
        {
            textWrapped = true,
            fontStyle = v1.fontStyle,
            colorStyle = if a1.status ~= Enum.MarketplaceItemPurchaseStatus.Success then
                v1.failureColor
            else
                v1.successColor,
            text = (useLocalization(ItemStatusKeyToLocalizationKey))[ItemStatusToItemStatusKey[a1.status]],
            size = UDim2.fromScale(1, 1),
            textXAlignment = Enum.TextXAlignment.Right,
            textYAlignment = Enum.TextYAlignment.Top,
            lineHeight = v1.fontStyle.LineHeight,
        }
    )
end