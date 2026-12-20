-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.RecentActivityInspectAndBuy.useRecentActivityPurchase
-- Decompile time: 16.91 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local getIsInsufficientRobuxError = require(Parent.AvatarExperienceCommon).Utils.getIsInsufficientRobuxError
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local MarketplaceUnifiedAction = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums.MarketplaceUnifiedAction

require(ProfilePlatform.Common.Types)

local PurchaseBulkItems = require(ProfilePlatform.Networking.PurchaseBulkItems)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local HandlePurchaseItemsSuccess = require(ProfilePlatform.Components.InspectAvatar.HandlePurchaseItemsSuccess)
local sendProfilePurchaseEvents = require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)
local FFlagProfileUnifiedPurchaseLogging = require(ProfilePlatform.Flags.FFlagProfileUnifiedPurchaseLogging)
local useRecentActivityPurchaseSelection = require(script.Parent.useRecentActivityPurchaseSelection)

return function(a1)
    -- Line: 56
    -- upvalues: useDispatch (val), RobloxAppHooks (val), useProfileWrapperContext (val)
    -- upvalues: useRecentActivityPurchaseSelection (val), React (val), useLocalization (val)
    -- upvalues: FFlagProfileUnifiedPurchaseLogging (val), sendProfilePurchaseEvents (val)
    -- upvalues: MarketplaceUnifiedAction (val), PurchaseBulkItems (val), HandlePurchaseItemsSuccess (val)
    -- upvalues: getIsInsufficientRobuxError (val), SetCurrentToastMessage (val)
    -- types: a1: table
    local u2 = useDispatch()
    local u5 = RobloxAppHooks.useLocalRobuxBalance()
    local u7 = useProfileWrapperContext()
    local localUserId = a1.localUserId
    local v1 = useRecentActivityPurchaseSelection(a1.displayItems)
    local purchaseData = v1.purchaseData
    local u16, u17 = React.useState(false)
    local v2, u22 = React.useState(false)
    local v3, u27 = React.useState(false)
    local u36 = useLocalization({
        purchasePartialFailure = "Feature.Avatar.Heading.LooksPurchasePartialSuccess",
        purchaseFailed = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailureNoItemName",
        purchaseSuccessSingular = {"Feature.Avatar.Message.LooksPurchaseSuccessSingular", numItems = 1},
        purchaseSuccessPlural = {"Feature.Avatar.Message.LooksPurchaseSuccessPlural", numItems = purchaseData.count},
    })
    local useMemo = React.useMemo
    local v4 = {
        u36.purchaseSuccessSingular,
        u36.purchaseSuccessPlural,
        u36.purchasePartialFailure,
    }
    local u44 = useMemo(
        function() -- Line: 82; upvalues: u36 (val)
            return {
                purchaseSuccessSingular = u36.purchaseSuccessSingular,
                purchaseSuccessPlural = u36.purchaseSuccessPlural,
                purchasePartialFailure = u36.purchasePartialFailure,
            }
        end,
        v4
    )
    local v5 = {purchaseData, localUserId, u5}
    local v6 = React.useCallback(
        function() -- Line: 94; upvalues: purchaseData (val), localUserId (val), u5 (val), u27 (val), u22 (val)
            if #purchaseData.lineItems ~= 0 and localUserId then
                if u5 ~= nil and u5 < purchaseData.totalPrice then
                    u27(true)
                    return
                end

                u22(true)
            end
        end,
        v5
    )
    v4 = React.useCallback(
        function() -- Line: 105; upvalues: u22 (val)
            u22(false)
        end,
        {}
    )
    v5 = React.useCallback(
        function() -- Line: 109; upvalues: u27 (val)
            u27(false)
        end,
        {}
    )
    local useCallback_4 = React.useCallback
    local v7 = {
        u16,
        purchaseData,
        localUserId,
        u7,
        u2,
        u44,
        u36.purchaseFailed,
        a1.onClose,
    }
    local v8 = useCallback_4(
        function()
            -- Line: 114
            -- upvalues: u16 (val), purchaseData (val), localUserId (val), u17 (val)
            -- upvalues: FFlagProfileUnifiedPurchaseLogging (upval), sendProfilePurchaseEvents (upval)
            -- upvalues: MarketplaceUnifiedAction (upval), u7 (val), PurchaseBulkItems (upval)
            -- upvalues: HandlePurchaseItemsSuccess (upval), u2 (val), u44 (val), u22 (val), a1 (val)
            -- upvalues: getIsInsufficientRobuxError (upval), u27 (val), SetCurrentToastMessage (upval), u36 (val)
            if not u16 and #purchaseData.lineItems ~= 0 and localUserId then
                u17(true)

                if FFlagProfileUnifiedPurchaseLogging then
                    sendProfilePurchaseEvents(
                        MarketplaceUnifiedAction.PURCHASE_ATTEMPT,
                        purchaseData.purchasedItems or {},
                        u7.profileType
                    )
                end

                ;(((PurchaseBulkItems({userId = localUserId, lineItems = purchaseData.lineItems})):andThen(function(a1_2)
                    -- Line: 133
                    -- upvalues: HandlePurchaseItemsSuccess (upval), FFlagProfileUnifiedPurchaseLogging (upval)
                    -- upvalues: purchaseData (upval), u7 (upval), u2 (upval), u44 (upval), u22 (upval), a1 (upval)
                    HandlePurchaseItemsSuccess({
                        result = a1_2,
                        purchasedItems = if not FFlagProfileUnifiedPurchaseLogging then nil else purchaseData.purchasedItems,
                        profileWrapperContext = u7,
                        dispatch = u2,
                        localized = u44,
                    })

                    u22(false)
                    a1.onClose()
                end)):catch(function(a1_2)
                    -- Line: 148
                    -- upvalues: u22 (upval), getIsInsufficientRobuxError (upval), u27 (upval), u2 (upval)
                    -- upvalues: SetCurrentToastMessage (upval), u36 (upval), a1 (upval)
                    u22(false)

                    if getIsInsufficientRobuxError(a1_2) then
                        u27(true)
                        return
                    end

                    u2(
                        SetCurrentToastMessage({
                            isLocalized = true,
                            toastType = "PurchaseMessage",
                            toastMessage = u36.purchaseFailed,
                        })
                    )

                    a1.onClose()
                end)):finally(function() -- Line: 161; upvalues: u17 (upval)
                    u17(false)
                end)
            end
        end,
        v7
    )

    return {
        selectedItems = v1.selectedItems,
        purchaseSummary = {totalPrice = purchaseData.totalPrice, count = purchaseData.count},
        isPurchasing = u16,
        isConfirmingPurchase = v2,
        isShowingInsufficientRobux = v3,
        robuxBalance = if u5 == nil then 0 else u5,
        onToggleItem = v1.onToggleItem,
        onBuyAll = v6,
        onConfirmPurchase = v8,
        onCancelPurchase = v4,
        onDismissInsufficientRobux = v5,
    }
end