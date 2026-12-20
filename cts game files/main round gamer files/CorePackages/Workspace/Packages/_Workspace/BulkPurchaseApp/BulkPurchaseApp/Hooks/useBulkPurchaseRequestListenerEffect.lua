-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Hooks.useBulkPurchaseRequestListenerEffect
-- Decompile time: 15.99 ms

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local React = require(Parent.React)
local IXPServiceWrapper = require(Parent.IXPServiceWrapper).IXPServiceWrapper
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local InitiateBulkPurchaseFlow = require(BulkPurchaseApp.Store.Thunks.InitiateBulkPurchaseFlow)
local useNetwork = require(Parent.EconomyCommonCoreScriptHooks).useNetwork

require(BulkPurchaseApp.Store.Types)

local PurchasableStateEnum = require(BulkPurchaseApp.Enums.PurchasableStateEnum)
local BulkPurchasePromptStateEnum = require(BulkPurchaseApp.Enums.BulkPurchasePromptStateEnum)
local selectPromptState = require(BulkPurchaseApp.Store.Selectors.selectPromptState)
local BulkPurchaseRefreshed = require(BulkPurchaseApp.Store.Actions.BulkPurchaseRefreshed)
local BulkPurchaseFailed = require(BulkPurchaseApp.Store.Actions.BulkPurchaseFailed)
local ErrorCodeEnum = require(BulkPurchaseApp.Enums.ErrorCodeEnum)
local BulkPurchaseCountersEnum = require(BulkPurchaseApp.Enums.BulkPurchaseCountersEnum)
local reportBulkPurchaseRequestCounters = require(BulkPurchaseApp.Utils.reportBulkPurchaseRequestCounters)
local FFlagBulkPurchaseEnablePurchaseOptions = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseEnablePurchaseOptions)
local FFlagAXAddPlusUpsellToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddPlusUpsellToBulkPurchase)
local FFlagAXAddOffersToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)
local convertToDiscountInformationOrNil = require(BulkPurchaseApp.Utils.convertToDiscountInformationOrNil)
local u104 = game:DefineFastFlag("AXAddPlusUpsellToBulkPurchaseExposure", false)
local u110 = game:DefineFastString("AXAddPlusUpsellToBulkPurchaseLayerName", "AvatarExperience.UA.MarketplaceView")

require(BulkPurchaseApp.Store.Types)

local function decodeLuauUnicodeEscapes(a1) -- Line: 51; types: a1: string
    return (a1:gsub(
        "\\u{(%x+)}",
        function(a1) -- Line: 53; types: a1: string
            local v1 = tonumber(a1, 16)

            if v1 ~= nil and not (v1 < 0) and not (v1 > 1114111) then
                return utf8.char(v1)
            end

            return ""
        end
    ))
end

local function getOffersAvailableMap(a1) -- Line: 63; types: a1: table?
    local v1 = {}

    if a1 ~= nil then
        for i, j in a1 do
            v1[j.offerId] = j

            if j.localizedDescription then
                j.localizedDescription = j.localizedDescription:gsub(
                    "\\u{(%x+)}",
                    function(a1) -- Line: 53; types: a1: string
                        local v1 = tonumber(a1, 16)

                        if v1 ~= nil and not (v1 < 0) and not (v1 > 1114111) then
                            return utf8.char(v1)
                        end

                        return ""
                    end
                )
            end
        end
    end

    return v1
end

local function transformItemDataToBulkPurchaseItemData(a1)
    -- Line: 78
    -- upvalues: PurchasableStateEnum (val), FFlagBulkPurchaseEnablePurchaseOptions (val)
    -- types: a1: table
    local Purchasable, v1
    local v2 = {}
    local v3 = nil
    local v4 = nil

    for i, j in a1, v3, v4 do
        v1 = {
            id = j.id,
            name = j.name,
            description = j.description,
            priceRobux = j.priceRobux,
            type = j.type,
            ownedCount = j.ownedCount,
            quantityLimitPerUser = j.quantityLimitPerUser,
            isLimited = j.isLimited,
        }
        Purchasable = if j.purchaseableState ~= "Purchaseable" then
            j.purchaseableState
        else
            PurchasableStateEnum.Purchasable
        v1.purchasableState = Purchasable
        v1.discountInformation = j.discountInformation
        v1.purchaseOptions = if not FFlagBulkPurchaseEnablePurchaseOptions then nil else j.purchaseOptions

        table.insert(v2, v1)
    end

    return v2
end

return function()
    -- Line: 101
    -- upvalues: useDispatch (val), useNetwork (val), FFlagAXAddPlusUpsellToBulkPurchase (val), useSelector (val)
    -- upvalues: selectPromptState (val), BulkPurchasePromptStateEnum (val), FFlagAXAddOffersToBulkPurchase (val)
    -- upvalues: React (val), MarketplaceService (val), Players (val), FFlagBulkPurchaseEnablePurchaseOptions (val)
    -- upvalues: BulkPurchaseApp (val), u104 (val), IXPServiceWrapper (val), u110 (val), getOffersAvailableMap (val)
    -- upvalues: InitiateBulkPurchaseFlow (val), transformItemDataToBulkPurchaseItemData (val)
    -- upvalues: convertToDiscountInformationOrNil (val), BulkPurchaseRefreshed (val)
    -- upvalues: reportBulkPurchaseRequestCounters (val), BulkPurchaseCountersEnum (val), BulkPurchaseFailed (val)
    -- upvalues: ErrorCodeEnum (val)
    local v1
    local u1 = useDispatch()
    local u3 = useNetwork()
    local u12 = nil

    if FFlagAXAddPlusUpsellToBulkPurchase then
        u12 = (useSelector(selectPromptState)) == BulkPurchasePromptStateEnum.Request
    end

    if not FFlagAXAddOffersToBulkPurchase then
        v1 = {u1, u3}
        React.useEffect(
            function()
                -- Line: 177
                -- upvalues: u1 (val), u3 (val), MarketplaceService (upval), Players (upval)
                -- upvalues: FFlagBulkPurchaseEnablePurchaseOptions (upval), BulkPurchaseApp (upval), u104 (upval)
                -- upvalues: IXPServiceWrapper (upval), u110 (upval), InitiateBulkPurchaseFlow (upval)
                -- upvalues: transformItemDataToBulkPurchaseItemData (upval), convertToDiscountInformationOrNil (upval)
                local u9 = nil

                if u1 and u3 then
                    u9 = MarketplaceService.PromptBulkPurchaseRequestedV2:Connect(function(a1, a2, a3, a4, a5, a6, a7)
                        -- Line: 181
                        -- upvalues: Players (upval), FFlagBulkPurchaseEnablePurchaseOptions (upval)
                        -- upvalues: BulkPurchaseApp (upval), u104 (upval), IXPServiceWrapper (upval), u110 (upval)
                        -- upvalues: u1 (upval), InitiateBulkPurchaseFlow (upval), u3 (upval)
                        -- upvalues: transformItemDataToBulkPurchaseItemData (upval)
                        -- upvalues: convertToDiscountInformationOrNil (upval)
                        -- types: a1: userdata, a2: table, a4: number, a5: number
                        if a1 == Players.LocalPlayer then
                            if FFlagBulkPurchaseEnablePurchaseOptions
                                and require(BulkPurchaseApp.Flags.FFlagBulkPurchaseReportsMissingPurchaseOptions) then
                                require(BulkPurchaseApp.Utils.reportBulkPurchaseRequestIssues)(a2)
                            end

                            if u104 then
                                IXPServiceWrapper:LogFlagLinkedUserLayerExposure(u110)
                            end

                            u1(InitiateBulkPurchaseFlow(u3, transformItemDataToBulkPurchaseItemData(a2), a3, a4, a5, a6, convertToDiscountInformationOrNil(a7)))
                        end
                    end)
                end

                return function() -- Line: 222; upvalues: u9 (ref)
                    if u9 then
                        u9:Disconnect()

                        u9 = nil
                    end
                end
            end,
            v1
        )
    else
        v1 = {u1, u3}
        React.useEffect(
            function()
                -- Line: 112
                -- upvalues: u1 (val), u3 (val), MarketplaceService (upval), Players (upval)
                -- upvalues: FFlagBulkPurchaseEnablePurchaseOptions (upval), BulkPurchaseApp (upval), u104 (upval)
                -- upvalues: IXPServiceWrapper (upval), u110 (upval), getOffersAvailableMap (upval)
                -- upvalues: InitiateBulkPurchaseFlow (upval), transformItemDataToBulkPurchaseItemData (upval)
                -- upvalues: convertToDiscountInformationOrNil (upval)
                local u7 = nil

                if u1 and u3 then
                    local success, err = pcall(function()
                        -- Line: 115
                        -- upvalues: MarketplaceService (upval), Players (upval)
                        -- upvalues: FFlagBulkPurchaseEnablePurchaseOptions (upval), BulkPurchaseApp (upval)
                        -- upvalues: u104 (upval), IXPServiceWrapper (upval), u110 (upval)
                        -- upvalues: getOffersAvailableMap (upval), u1 (upval), InitiateBulkPurchaseFlow (upval)
                        -- upvalues: u3 (upval), transformItemDataToBulkPurchaseItemData (upval)
                        -- upvalues: convertToDiscountInformationOrNil (upval)
                        return MarketplaceService.PromptBulkPurchaseRequestedV3:Connect(function(a1, a2, a3)
                            -- Line: 117
                            -- upvalues: Players (upval), FFlagBulkPurchaseEnablePurchaseOptions (upval)
                            -- upvalues: BulkPurchaseApp (upval), u104 (upval), IXPServiceWrapper (upval), u110 (upval)
                            -- upvalues: getOffersAvailableMap (upval), u1 (upval), InitiateBulkPurchaseFlow (upval)
                            -- upvalues: u3 (upval), transformItemDataToBulkPurchaseItemData (upval)
                            -- upvalues: convertToDiscountInformationOrNil (upval)
                            -- types: a1: userdata, a2: string, a3: table
                            local orderRequest = a3.orderRequest
                            local purchaserRobuxBalance = a3.purchaserRobuxBalance
                            local orderTotalRobux = a3.orderTotalRobux
                            local options = a3.options
                            local discountInformation = a3.discountInformation

                            if a1 == Players.LocalPlayer then
                                if FFlagBulkPurchaseEnablePurchaseOptions
                                    and require(BulkPurchaseApp.Flags.FFlagBulkPurchaseReportsMissingPurchaseOptions) then
                                    require(BulkPurchaseApp.Utils.reportBulkPurchaseRequestIssues)(a3.displayData)
                                end

                                if u104 then
                                    IXPServiceWrapper:LogFlagLinkedUserLayerExposure(u110)
                                end

                                local v1 = {
                                    offersAvailable = getOffersAvailableMap(a3.availableOffers),
                                    savingsSummary = if not a3.savingsSummary then
                                        nil
                                    else
                                        a3.savingsSummary:gsub(
                                            "\\u{(%x+)}",
                                            function(a1) -- Line: 53; types: a1: string
                                                local v1 = tonumber(a1, 16)

                                                if v1 ~= nil and not (v1 < 0) and not (v1 > 1114111) then
                                                    return utf8.char(v1)
                                                end

                                                return ""
                                            end
                                        ),
                                }
                                u1(InitiateBulkPurchaseFlow(u3, transformItemDataToBulkPurchaseItemData(a3.displayData), orderRequest, purchaserRobuxBalance, orderTotalRobux, options, convertToDiscountInformationOrNil(discountInformation), v1))
                            end
                        end)
                    end)

                    if success then
                        u7 = err
                    end
                end

                return function() -- Line: 169; upvalues: u7 (ref)
                    if u7 then
                        u7:Disconnect()

                        u7 = nil
                    end
                end
            end,
            v1
        )
    end

    if FFlagAXAddPlusUpsellToBulkPurchase then
        v1 = {u1, u12}
        React.useEffect(
            function()
                -- Line: 232
                -- upvalues: u12 (ref), MarketplaceService (upval), FFlagAXAddOffersToBulkPurchase (upval)
                -- upvalues: getOffersAvailableMap (upval), Players (upval), u1 (val), BulkPurchaseRefreshed (upval)
                -- upvalues: transformItemDataToBulkPurchaseItemData (upval), convertToDiscountInformationOrNil (upval)
                -- upvalues: reportBulkPurchaseRequestCounters (upval), BulkPurchaseCountersEnum (upval)
                -- upvalues: BulkPurchaseFailed (upval), ErrorCodeEnum (upval)
                local u6 = nil

                if u12 then
                    local success, err = pcall(function()
                        -- Line: 236
                        -- upvalues: MarketplaceService (upval), FFlagAXAddOffersToBulkPurchase (upval)
                        -- upvalues: getOffersAvailableMap (upval), Players (upval), u1 (upval)
                        -- upvalues: BulkPurchaseRefreshed (upval), transformItemDataToBulkPurchaseItemData (upval)
                        -- upvalues: convertToDiscountInformationOrNil (upval)
                        -- upvalues: reportBulkPurchaseRequestCounters (upval), BulkPurchaseCountersEnum (upval)
                        -- upvalues: BulkPurchaseFailed (upval), ErrorCodeEnum (upval)
                        return MarketplaceService.PromptBulkPurchaseRefreshed:Connect(function(a1, a2, a3)
                            -- Line: 238
                            -- upvalues: FFlagAXAddOffersToBulkPurchase (upval), getOffersAvailableMap (upval)
                            -- upvalues: Players (upval), u1 (upval), BulkPurchaseRefreshed (upval)
                            -- upvalues: transformItemDataToBulkPurchaseItemData (upval)
                            -- upvalues: convertToDiscountInformationOrNil (upval)
                            -- upvalues: reportBulkPurchaseRequestCounters (upval), BulkPurchaseCountersEnum (upval)
                            -- upvalues: BulkPurchaseFailed (upval), ErrorCodeEnum (upval)
                            -- types: a1: userdata, a3: table
                            local v1 = nil

                            if FFlagAXAddOffersToBulkPurchase then
                                v1 = {
                                    offersAvailable = getOffersAvailableMap(a3.availableOffers),
                                    savingsSummary = if not a3.savingsSummary then
                                        nil
                                    else
                                        a3.savingsSummary:gsub(
                                            "\\u{(%x+)}",
                                            function(a1) -- Line: 53; types: a1: string
                                                local v1 = tonumber(a1, 16)

                                                if v1 ~= nil and not (v1 < 0) and not (v1 > 1114111) then
                                                    return utf8.char(v1)
                                                end

                                                return ""
                                            end
                                        ),
                                }
                            end

                            if a1 == Players.LocalPlayer
                                and a2 == Enum.MarketplaceBulkPurchasePromptStatus.Completed then
                                if FFlagAXAddOffersToBulkPurchase then
                                    u1(BulkPurchaseRefreshed(transformItemDataToBulkPurchaseItemData(a3.displayData), a3.orderRequest, a3.purchaserRobuxBalance, a3.orderTotalRobux, a3.options, convertToDiscountInformationOrNil(a3.discountInformation), v1))
                                    return
                                end

                                u1(BulkPurchaseRefreshed(transformItemDataToBulkPurchaseItemData(a3.displayData), a3.orderRequest, a3.purchaserRobuxBalance, a3.orderTotalRobux, a3.options, convertToDiscountInformationOrNil(a3.discountInformation)))

                                return
                            end

                            reportBulkPurchaseRequestCounters(BulkPurchaseCountersEnum.BulkPurchaseRefreshFailedCounter)
                            u1(BulkPurchaseFailed(ErrorCodeEnum.Generic))
                        end)
                    end)

                    if success then
                        u6 = err
                    end
                end

                return function() -- Line: 296; upvalues: u6 (ref)
                    if u6 then
                        u6:Disconnect()
                    end
                end
            end,
            v1
        )
    end
end