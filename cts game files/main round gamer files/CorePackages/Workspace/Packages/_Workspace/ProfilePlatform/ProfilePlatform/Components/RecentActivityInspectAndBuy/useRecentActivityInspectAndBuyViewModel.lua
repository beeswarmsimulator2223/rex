-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.RecentActivityInspectAndBuy.useRecentActivityInspectAndBuyViewModel
-- Decompile time: 2.31 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Common.Types)

local useInspectAvatarData = require(ProfilePlatform.Components.InspectAvatar.useInspectAvatarData)
local useRecentActivityPurchase = require(script.Parent.useRecentActivityPurchase)

return function(a1)
    -- Line: 37
    -- upvalues: React (val), Enums (val), useInspectAvatarData (val), useRecentActivityPurchase (val)
    -- types: a1: table
    local assetIds = a1.assetIds
    local v1 = {assetIds}
    local v2 = useInspectAvatarData(
        (React.useMemo(
            function() -- Line: 39; upvalues: assetIds (val), Enums (upval)
                local v1 = {}

                for i, j in assetIds do
                    table.insert(
                        v1,
                        {assetId = j, itemType = Enums.ItemTypes.Asset}
                    )
                end

                return v1
            end,
            v1
        ))
    )
    local displayItems = v2.displayItems
    local v3 = useRecentActivityPurchase({displayItems = displayItems, localUserId = v2.localUserId, onClose = a1.onClose})

    return {
        displayItems = displayItems,
        selectedItems = v3.selectedItems,
        isLoading = v2.isLoading,
        purchaseSummary = v3.purchaseSummary,
        isPurchasing = v3.isPurchasing,
        isConfirmingPurchase = v3.isConfirmingPurchase,
        isShowingInsufficientRobux = v3.isShowingInsufficientRobux,
        robuxBalance = v3.robuxBalance,
        onToggleItem = v3.onToggleItem,
        onBuyAll = v3.onBuyAll,
        onConfirmPurchase = v3.onConfirmPurchase,
        onCancelPurchase = v3.onCancelPurchase,
        onDismissInsufficientRobux = v3.onDismissInsufficientRobux,
        onClose = a1.onClose,
        openItemDetails = React.useCallback(
            function(a1, a2, a3) -- Line: 56; types: a1: string, a2: string, a3: number?
            end,
            {}
        ),
    }
end