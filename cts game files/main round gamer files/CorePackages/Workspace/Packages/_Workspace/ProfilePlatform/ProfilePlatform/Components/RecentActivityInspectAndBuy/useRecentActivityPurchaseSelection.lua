-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.RecentActivityInspectAndBuy.useRecentActivityPurchaseSelection
-- Decompile time: 6.61 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)

require(ProfilePlatform.Common.Types)

local InspectAvatarUtils = require(ProfilePlatform.Components.InspectAvatar.InspectAvatarUtils)
require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)

local FFlagProfileUnifiedPurchaseLogging = require(ProfilePlatform.Flags.FFlagProfileUnifiedPurchaseLogging)
local isItemPurchasable = InspectAvatarUtils.isItemPurchasable
local getPriceStatus = InspectAvatarUtils.getPriceStatus
local PriceStatusEnum = InspectAvatarUtils.PriceStatusEnum

return function(a1)
    -- Line: 40
    -- upvalues: React (val), isItemPurchasable (val), Dash (val), FFlagProfileUnifiedPurchaseLogging (val)
    -- upvalues: InspectAvatarUtils (val), getPriceStatus (val), PriceStatusEnum (val)
    -- types: a1: table
    local u4, u5 = React.useState({})
    local u9 = React.useRef({})
    local v1 = {a1}

    React.useEffect(
        function() -- Line: 46; upvalues: a1 (val), isItemPurchasable (upval), u9 (val), u5 (val), Dash (upval)
            local id

            if #a1 == 0 then
                return
            end

            local u2 = {}
            local v1 = false

            for i, j in a1 do
                id = j.id

                if isItemPurchasable(j) and not u9.current[id] then
                    u9.current[id] = true
                    u2[id] = true
                    v1 = true
                end
            end

            if not v1 then
                return
            end

            u5(function(a1) -- Line: 63; upvalues: Dash (upval), u2 (val)
                return Dash.join(a1, u2)
            end)
        end,
        v1
    )

    local v2 = {a1, u4}

    return {
        selectedItems = u4,
        onToggleItem = React.useCallback(
            function(a1) -- Line: 68; upvalues: u5 (val), Dash (upval); types: a1: string
                u5(function(a1_2) -- Line: 69; upvalues: Dash (upval), a1 (val)
                    local join = Dash.join
                    local v1 = {}
                    v1[a1] = not a1_2[a1]

                    return join(a1_2, v1)
                end)
            end,
            {}
        ),
        purchaseData = React.useMemo(
            function()
                -- Line: 74
                -- upvalues: FFlagProfileUnifiedPurchaseLogging (upval), a1 (val), u4 (val), isItemPurchasable (upval)
                -- upvalues: InspectAvatarUtils (upval), getPriceStatus (upval), PriceStatusEnum (upval)
                local id, v1
                local v2 = {}
                local v3 = if not FFlagProfileUnifiedPurchaseLogging then nil else {}
                local v4 = 0
                local v5 = 0
                local v6 = nil
                local v7 = nil

                for i, j in a1, v6, v7 do
                    if j.id then
                        id = j.id

                        if u4[id] and isItemPurchasable(j) then
                            v1 = InspectAvatarUtils.getEffectivePrice(j)
                            table.insert(
                                v2,
                                {
                                    collectibleProductId = getPriceStatus(j) == PriceStatusEnum.PurchaseFromResale
                                        and j.collectibleItemDetails
                                            and j.collectibleItemDetails.collectibleLowestAvailableResaleProductId
                                        or j.collectibleProductId,
                                    agreedPriceRobux = v1,
                                }
                            )

                            if FFlagProfileUnifiedPurchaseLogging and v3 then
                                table.insert(
                                    v3,
                                    {
                                        itemId = id,
                                        itemType = j.itemType,
                                        itemSubType = tonumber(j.itemSubType),
                                        priceInRobux = v1,
                                    }
                                )
                            end

                            v4 = v4 + v1
                            v5 = v5 + 1
                        end
                    end
                end

                return {lineItems = v2, totalPrice = v4, count = v5, purchasedItems = v3}
            end,
            v2
        ),
    }
end