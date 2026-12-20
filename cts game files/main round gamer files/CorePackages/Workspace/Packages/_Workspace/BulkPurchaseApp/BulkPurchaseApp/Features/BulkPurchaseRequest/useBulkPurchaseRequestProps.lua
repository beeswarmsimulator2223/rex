-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Features.BulkPurchaseRequest.useBulkPurchaseRequestProps
-- Decompile time: 22.56 ms

local MarketplaceService = game:GetService("MarketplaceService")
local RunService = game:GetService("RunService")
local StarterGui = game:GetService("StarterGui")
local BulkPurchaseApp = script:FindFirstAncestor("BulkPurchaseApp")
local Parent = BulkPurchaseApp.Parent
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local SharedFlags = require(Parent.SharedFlags)

local function isInExperienceBuyRobuxRoutingEnabled() -- Line: 11; upvalues: SharedFlags (val)
    return SharedFlags.FFlagEnableBuyRobuxNewRouting
        and SharedFlags.FFlagEnableBuyRobuxNewRoutingInExperience
end

local isErrorReasonContainsEconomicRestrictions = require(Parent.IAPExperience).Utility.isErrorReasonContainsEconomicRestrictions
local mutedError = require(Parent.Loggers).mutedError
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local RobloxSubscriptionPurchaseApp = require(Parent.RobloxSubscriptionPurchaseApp)
local getRobloxSubscriptionProducts = RobloxSubscriptionPurchaseApp.Network.getRobloxSubscriptionProducts
local RobloxSubscriptionSignals = RobloxSubscriptionPurchaseApp.RobloxSubscriptionSignals
local RobloxSubscriptionFlowCompleteReason = RobloxSubscriptionPurchaseApp.RobloxSubscriptionFlowCompleteReason
local SurfaceName = RobloxSubscriptionPurchaseApp.SurfaceName
local SurfaceContext = RobloxSubscriptionPurchaseApp.SurfaceContext
local PurchasePrompt = require(Parent.PurchasePrompt)
local WebViewUtils = require(Parent.WebViewUtils)
local selectPurchaseResults = require(BulkPurchaseApp.Store.Selectors.selectPurchaseResults)
local selectOrderRequest = require(BulkPurchaseApp.Store.Selectors.selectOrderRequest)
local selectItemData = require(BulkPurchaseApp.Store.Selectors.selectItemData)
local BulkPurchaseEnded = require(BulkPurchaseApp.Store.Actions.BulkPurchaseEnded)
local BulkPurchaseFailed = require(BulkPurchaseApp.Store.Actions.BulkPurchaseFailed)
local BulkPurchaseDisablePurchase = require(BulkPurchaseApp.Store.Actions.BulkPurchaseDisablePurchase)
local BulkPurchaseSucceeded = require(BulkPurchaseApp.Store.Actions.BulkPurchaseSucceeded)
local BulkPurchaseCountersEnum = require(BulkPurchaseApp.Enums.BulkPurchaseCountersEnum)
local BulkPurchasePromptStateEnum = require(BulkPurchaseApp.Enums.BulkPurchasePromptStateEnum)
local ErrorCodeEnum = require(BulkPurchaseApp.Enums.ErrorCodeEnum)
local ItemStatusToErrorCodeMap = require(BulkPurchaseApp.Enums.ItemStatusToErrorCodeMap)
local PaymentPlatformEnum = require(BulkPurchaseApp.Enums.PaymentPlatformEnum)
local getPaymentPlatform = require(BulkPurchaseApp.Utils.getPaymentPlatform)
local getRobuxStoreUrl = require(BulkPurchaseApp.Utils.getRobuxStoreUrl)
local getGuiObjectIsObscured = require(BulkPurchaseApp.Utils.getGuiObjectIsObscured)
local reportBulkPurchaseRequestCounters = require(BulkPurchaseApp.Utils.reportBulkPurchaseRequestCounters)
local FFlagFixVP8143 = require(BulkPurchaseApp.Flags.FFlagFixVP8143)
local getItemResultsFromResponse = require(script.Parent.Utils.getItemResultsFromResponse)
local getCommonItemStatus = require(script.Parent.Utils.getCommonItemStatus)
local handleEconomicRestrictionError = require(script.Parent.Utils.handleEconomicRestrictionError)
local selectBulkPurchaseRequestState = require(script.Parent.Utils.selectBulkPurchaseRequestState)
local selectOptions = require(script.Parent.Utils.selectOptions)
local FFlagAXAddPlusUpsellToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddPlusUpsellToBulkPurchase)
local FFlagAXAddOffersToBulkPurchase = require(BulkPurchaseApp.Flags.FFlagAXAddOffersToBulkPurchase)
local FFlagAXMoreBulkPurchaseCounters = require(BulkPurchaseApp.Flags.FFlagAXMoreBulkPurchaseCounters)
local FFlagBulkPurchaseTestPurchaseHint = require(BulkPurchaseApp.Flags.FFlagBulkPurchaseTestPurchaseHint)
local FIntBlackbirdUpsellMinPriceForDiscountInclusive = SharedFlags.FIntBlackbirdUpsellMinPriceForDiscountInclusive
local FIntBlackbirdUpsellMaxPriceForDiscountInclusive = SharedFlags.FIntBlackbirdUpsellMaxPriceForDiscountInclusive

require(script.Parent.BulkPurchaseRequest)

return function()
    -- Line: 64
    -- upvalues: useDispatch (val), useSelector (val), selectBulkPurchaseRequestState (val), selectPurchaseResults (val)
    -- upvalues: selectOrderRequest (val), selectOptions (val), selectItemData (val)
    -- upvalues: FFlagAXAddPlusUpsellToBulkPurchase (val), React (val), RobloxSubscriptionSignals (val)
    -- upvalues: SignalsReact (val), MarketplaceService (val), BulkPurchaseEnded (val)
    -- upvalues: BulkPurchaseDisablePurchase (val), isErrorReasonContainsEconomicRestrictions (val)
    -- upvalues: handleEconomicRestrictionError (val), getItemResultsFromResponse (val), getCommonItemStatus (val)
    -- upvalues: FFlagAXMoreBulkPurchaseCounters (val), reportBulkPurchaseRequestCounters (val)
    -- upvalues: BulkPurchaseCountersEnum (val), BulkPurchaseSucceeded (val), BulkPurchasePromptStateEnum (val)
    -- upvalues: ItemStatusToErrorCodeMap (val), BulkPurchaseFailed (val), ErrorCodeEnum (val), getPaymentPlatform (val)
    -- upvalues: PaymentPlatformEnum (val), SharedFlags (val), Parent (val), WebViewUtils (val), getRobuxStoreUrl (val)
    -- upvalues: useAppPolicy (val), getRobloxSubscriptionProducts (val), mutedError (val)
    -- upvalues: FIntBlackbirdUpsellMinPriceForDiscountInclusive (val)
    -- upvalues: FIntBlackbirdUpsellMaxPriceForDiscountInclusive (val), RobloxSubscriptionPurchaseApp (val)
    -- upvalues: RobloxSubscriptionFlowCompleteReason (val), SurfaceName (val), SurfaceContext (val)
    -- upvalues: PurchasePrompt (val), FFlagAXAddOffersToBulkPurchase (val), FFlagFixVP8143 (val), RunService (val)
    -- upvalues: getGuiObjectIsObscured (val), StarterGui (val), FFlagBulkPurchaseTestPurchaseHint (val)
    local v1, v2, v3
    local u1 = useDispatch()
    local u4 = useSelector(selectBulkPurchaseRequestState)
    local u7 = useSelector(selectPurchaseResults)
    local u10 = useSelector(selectOrderRequest)
    local u13 = useSelector(selectOptions)
    local u16 = useSelector(selectItemData)
    local totalCost = u4.totalCost
    local balance = u4.balance
    local u24 = nil

    if FFlagAXAddPlusUpsellToBulkPurchase then
        u24 = u10 and u10.batchPurchaseAuthToken
    end

    local v4 = nil
    local u34 = nil

    if FFlagAXAddPlusUpsellToBulkPurchase then
        local v5, v6 = React.useState({})
        v4 = v5
        u34 = v6
    end

    local u44 = nil

    if FFlagAXAddPlusUpsellToBulkPurchase then
        u44 = SignalsReact.useSignalState((RobloxSubscriptionSignals.get()).getHasRobloxSubscription)
    end

    local v7 = nil
    local v8 = nil
    local v9 = nil

    if FFlagAXAddPlusUpsellToBulkPurchase then
        local u74 = useAppPolicy(function(a1) -- Line: 173
            return a1.getDisableBlackbirdEntrypoints()
        end)
        React.useEffect(
            function() -- Line: 177; upvalues: getRobloxSubscriptionProducts (upval), u34 (ref), mutedError (upval)
                ((getRobloxSubscriptionProducts()):andThen(function(a1) -- Line: 179; upvalues: u34 (upval)
                    u34(a1)
                end)):catch(function(a1) -- Line: 182; upvalues: mutedError (upval)
                    mutedError("BulkPurchasePrompt", "Failed to fetch Roblox subscription products: " .. tostring(a1))
                end)
            end,
            {}
        )

        local useMemo = React.useMemo
        v1 = {u74, u44, u4.items}
        v7 = useMemo(
            function()
                -- Line: 188
                -- upvalues: u44 (ref), u74 (val), u4 (val), FIntBlackbirdUpsellMinPriceForDiscountInclusive (upval)
                -- upvalues: FIntBlackbirdUpsellMaxPriceForDiscountInclusive (upval)
                local cost

                if u44 or u74 then
                    return false
                end

                for i, j in u4.items do
                    cost = j.cost

                    if FIntBlackbirdUpsellMinPriceForDiscountInclusive <= cost
                        and j.cost <= FIntBlackbirdUpsellMaxPriceForDiscountInclusive then
                        return true
                    end
                end

                return false
            end,
            v1
        )
        v1 = {u1, u24}
        v9 = React.useCallback(
            function()
                -- Line: 215
                -- upvalues: reportBulkPurchaseRequestCounters (upval), BulkPurchaseCountersEnum (upval)
                -- upvalues: RobloxSubscriptionPurchaseApp (upval), RobloxSubscriptionFlowCompleteReason (upval)
                -- upvalues: u24 (ref), u1 (val), BulkPurchaseDisablePurchase (upval), MarketplaceService (upval)
                -- upvalues: BulkPurchaseFailed (upval), ErrorCodeEnum (upval), SurfaceName (upval)
                -- upvalues: SurfaceContext (upval)
                reportBulkPurchaseRequestCounters(BulkPurchaseCountersEnum.BulkPurchasePlusUpsellInitatedCounter)

                RobloxSubscriptionPurchaseApp.initiateRobloxSubscriptionPurchase(
                    {showBackButton = false},
                    {
                        onFlowComplete = function(a1)
                            -- Line: 220
                            -- upvalues: RobloxSubscriptionFlowCompleteReason (upval), u24 (upval), u1 (upval)
                            -- upvalues: BulkPurchaseDisablePurchase (upval), reportBulkPurchaseRequestCounters (upval)
                            -- upvalues: BulkPurchaseCountersEnum (upval), MarketplaceService (upval)
                            -- upvalues: BulkPurchaseFailed (upval), ErrorCodeEnum (upval)
                            if a1 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseSucceeded and u24 then
                                u1(BulkPurchaseDisablePurchase())
                                reportBulkPurchaseRequestCounters(BulkPurchaseCountersEnum.BulkPurchasePlusUpsellSucceededCounter)

                                if not pcall(function() -- Line: 230; upvalues: MarketplaceService (upval), u24 (upval)
                                    MarketplaceService:RefreshBulkPurchase(u24)
                                end) then
                                    u1(BulkPurchaseFailed(ErrorCodeEnum.Generic))
                                end
                            end

                            if a1 == RobloxSubscriptionFlowCompleteReason.UpsellPurchaseFailed then
                                reportBulkPurchaseRequestCounters(BulkPurchaseCountersEnum.BulkPurchasePlusUpsellFailedCounter)
                            end
                        end,
                    },
                    nil,
                    SurfaceName.BulkPurchasePrompt,
                    SurfaceContext.InGame,
                    nil,
                    nil
                )
            end,
            v1
        )
        v8 = PurchasePrompt.Utils.getBlackbirdUpsellBannerProductInfo(v4)
    end

    local v10 = nil

    if FFlagAXAddOffersToBulkPurchase then
        local useCallback_2 = React.useCallback
        v1 = {u4.offerData, u24}
        v10 = useCallback_2(
            function(a1) -- Line: 258; upvalues: u4 (val), MarketplaceService (upval), u24 (ref); types: a1: string
                local u34 = {}

                if u4.offerData and u4.offerData.offersAvailable then
                    local offersAvailable = u4.offerData.offersAvailable
                    local v1 = nil
                    local v2 = nil
                    local v3 = a1

                    for i, j in offersAvailable, v1, v2 do
                        if i ~= v3 and not offersAvailable[i].selected then
                            table.insert(u34, i)
                        end

                        if i == v3 and offersAvailable[i].selected then
                            table.insert(u34, i)
                        end
                    end
                end

                pcall(function() -- Line: 274; upvalues: MarketplaceService (upval), u24 (upval), u34 (val)
                    MarketplaceService:RefreshBulkPurchase(
                        u24,
                        {unselectedOffers = u34}
                    )
                end)
            end,
            v1
        )
    end

    local u135 = nil
    local v11 = nil

    if FFlagFixVP8143 then
        u135 = React.useRef(nil)
        v2, v3 = React.useState(true)
        v11 = v2
        local u142 = v3

        React.useEffect(
            function()
                -- Line: 287
                -- upvalues: RunService (upval), u135 (ref), getGuiObjectIsObscured (upval), StarterGui (upval)
                -- upvalues: u142 (ref)
                local u5 = RunService.Heartbeat:Connect(function()
                    -- Line: 288
                    -- upvalues: u135 (upval), getGuiObjectIsObscured (upval), StarterGui (upval), u142 (upval)
                    if u135.current
                        and typeof(u135.current) == "Instance"
                        and u135.current:IsA("GuiObject") then
                        local v1 = getGuiObjectIsObscured(u135.current)
                        local Core = StarterGui:GetCore("DevConsoleVisible")

                        u142(v1 or Core)
                    end
                end)
                return function() -- Line: 299; upvalues: u5 (val)
                    u5:Disconnect()
                end
            end,
            {}
        )
    end

    v2 = {}
    v2.currentBalance = u4.balance
    v2.items = u4.items
    v2.ownedItems = u4.ownedItems
    v2.unpurchasableItems = u4.unpurchasableItems

    function v2.onClose()
        -- Line: 88
        -- upvalues: MarketplaceService (upval), u7 (val), u1 (val), BulkPurchaseEnded (upval)
        MarketplaceService:signalPromptBulkPurchaseFinished(2, u7)
        u1(BulkPurchaseEnded())
    end

    v2.onAccept = if not (balance < totalCost) then
        function()
            -- Line: 95
            -- upvalues: FFlagAXAddPlusUpsellToBulkPurchase (upval), u1 (val), BulkPurchaseDisablePurchase (upval)
            -- upvalues: MarketplaceService (upval), u10 (val), u13 (val)
            -- upvalues: isErrorReasonContainsEconomicRestrictions (upval), handleEconomicRestrictionError (upval)
            -- upvalues: getItemResultsFromResponse (upval), u16 (val), getCommonItemStatus (upval)
            -- upvalues: FFlagAXMoreBulkPurchaseCounters (upval), reportBulkPurchaseRequestCounters (upval)
            -- upvalues: BulkPurchaseCountersEnum (upval), BulkPurchaseSucceeded (upval)
            -- upvalues: BulkPurchasePromptStateEnum (upval), ItemStatusToErrorCodeMap (upval)
            -- upvalues: BulkPurchaseFailed (upval), ErrorCodeEnum (upval)
            if FFlagAXAddPlusUpsellToBulkPurchase then
                u1(BulkPurchaseDisablePurchase())
            end

            local success, err = pcall(function()
                -- Line: 99
                -- upvalues: MarketplaceService (upval), u10 (upval), u13 (upval)
                return MarketplaceService:PerformBulkPurchase(u10, u13)
            end)

            if success and err then
                if err.message and isErrorReasonContainsEconomicRestrictions(err.message) then
                    handleEconomicRestrictionError(err.message, u1)
                    return
                end

                local v1 = getItemResultsFromResponse(err, u16)
                local v2 = getCommonItemStatus(v1)

                if not v2 then
                    if FFlagAXMoreBulkPurchaseCounters then
                        reportBulkPurchaseRequestCounters(BulkPurchaseCountersEnum.BulkPurchasePartialSuccessCounter)
                    end

                    u1(BulkPurchaseSucceeded(BulkPurchasePromptStateEnum.PartialSuccess, v1))

                    return
                end

                if v2 == Enum.MarketplaceItemPurchaseStatus.Success then
                    reportBulkPurchaseRequestCounters(BulkPurchaseCountersEnum.BulkPurchaseSucceededCounter)
                    u1(BulkPurchaseSucceeded(BulkPurchasePromptStateEnum.Success, v1))

                    return
                end

                if not FFlagAXMoreBulkPurchaseCounters then
                    reportBulkPurchaseRequestCounters(BulkPurchaseCountersEnum.BulkPurchaseFailedCounter)
                else
                    reportBulkPurchaseRequestCounters(
                        BulkPurchaseCountersEnum.BulkPurchaseFailedCounter,
                        {errorCode = tostring(ItemStatusToErrorCodeMap[v2])}
                    )
                end

                u1(BulkPurchaseFailed(ItemStatusToErrorCodeMap[v2]))

                return
            end

            if string.find(err, "403") then
                u1(BulkPurchaseFailed(ErrorCodeEnum.TwoStepVerificationRequired))
                return
            end

            u1(BulkPurchaseFailed(ErrorCodeEnum.Generic))
        end
    else
        function()
            -- Line: 147
            -- upvalues: getPaymentPlatform (upval), PaymentPlatformEnum (upval), SharedFlags (upval), Parent (upval)
            -- upvalues: WebViewUtils (upval), getRobuxStoreUrl (upval), u1 (val), BulkPurchaseEnded (upval)
            -- upvalues: BulkPurchaseFailed (upval), ErrorCodeEnum (upval)
            local v1 = getPaymentPlatform()

            if v1 ~= PaymentPlatformEnum.Desktop and v1 ~= PaymentPlatformEnum.Mobile then
                u1(BulkPurchaseFailed(ErrorCodeEnum.InsufficientRobux))
                return
            end

            local FFlagEnableBuyRobuxNewRouting = SharedFlags.FFlagEnableBuyRobuxNewRouting
                and SharedFlags.FFlagEnableBuyRobuxNewRoutingInExperience

            if not FFlagEnableBuyRobuxNewRouting then
                WebViewUtils.openWebViewSession(getRobuxStoreUrl(), "")
            else
                (require(Parent.BuyRobuxInExperience)).openBuyRobux(
                    {},
                    function(a1) -- Line: 152; upvalues: WebViewUtils (upval); types: a1: string
                        WebViewUtils.openWebViewSession(a1, "")
                    end,
                    "BulkPurchase.onRobuxUpsell"
                )
            end

            u1(BulkPurchaseEnded())
        end
    v2.totalCost = u4.totalCost

    if not FFlagFixVP8143 then
        v3 = true

        if #u4.items ~= 0 then
            v3 = FFlagAXAddPlusUpsellToBulkPurchase and u4.disablePurchase == true
        end
    else
        v3 = v11

        if not v3 then
            v3 = true

            if #u4.items ~= 0 then
                v3 = FFlagAXAddPlusUpsellToBulkPurchase and u4.disablePurchase == true
            end
        end
    end

    v2.isDisabled = v3
    v2.purchaseButtonRef = if not FFlagFixVP8143 then nil else u135
    v2.discountInformation = u4.discountInformation
    v2.shouldShowBlackbirdUpsellBanner = if not FFlagAXAddPlusUpsellToBulkPurchase then nil else v7
    v2.blackbirdUpsellBannerProductInfo = if not FFlagAXAddPlusUpsellToBulkPurchase then nil else v8
    v2.onBlackbirdUpsellActivated = if not FFlagAXAddPlusUpsellToBulkPurchase then nil else v9
    v2.offerData = if not FFlagAXAddOffersToBulkPurchase then nil else u4.offerData
    v2.toggleOfferSelected = if not FFlagAXAddOffersToBulkPurchase then nil else v10
    v2.isTestPurchase = if not FFlagBulkPurchaseTestPurchaseHint then nil else RunService:IsStudio()

    return v2
end