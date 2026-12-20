-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.PurchaseConfirmationModal
-- Decompile time: 30.28 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local LocalizationService = game:GetService("LocalizationService")
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Navigation = require(Parent.Navigation)
local RoactUtils = require(Parent.RoactUtils)
local useNavigation = Navigation.useNavigation
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local NumberLocalization = require(Parent.Localization).NumberLocalization
local AvatarSaveContext = require(Parent.AvatarExperienceSave).Context.AvatarSaveContext
local getIsInsufficientRobuxError = require(Parent.AvatarExperienceCommon).Utils.getIsInsufficientRobuxError
local SetCurrentToastMessage = require(Parent.ToastRodux).Actions.SetCurrentToastMessage
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local MarketplaceUnifiedAction = require(Parent.AvatarExperienceAnalytics).UnifiedEventLogEnums.MarketplaceUnifiedAction
local Enums = require(ProfilePlatform.Common.Enums)
local PurchaseBulkItems = require(ProfilePlatform.Networking.PurchaseBulkItems)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local HandlePurchaseItemsSuccess = require(script.Parent.HandlePurchaseItemsSuccess)
local sendProfilePurchaseEvents = require(ProfilePlatform.Analytics.sendProfilePurchaseEvents)
local FFlagProfileUnifiedPurchaseLogging = require(ProfilePlatform.Flags.FFlagProfileUnifiedPurchaseLogging)
local FFlagSocialEnableProfileInspectAndBuyAnalytics = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyAnalytics
local FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav = require(Parent.SharedFlags).FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav
local FFlagProfileInspectAndBuyAutoFocus = require(ProfilePlatform.Flags.FFlagProfileInspectAndBuyAutoFocus)
local FFlagProfileInspectAvatarSpin = require(Parent.SharedFlags).FFlagProfileInspectAvatarSpin
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local AppFocusRoot = FocusNavigationUtils.AppFocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local InputHandlers = require(Parent.InputHandlers)
local View = Foundation.View
local Text = Foundation.Text
local Checkbox = Foundation.Checkbox
local Dialog = Foundation.Dialog
local InputSize = Foundation.Enums.InputSize
local DialogSize = Foundation.Enums.DialogSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local Orientation = Foundation.Enums.Orientation
local IconName = Foundation.Enums.IconName
local getIconRichText = Foundation.Utility.getIconRichText

return function(a1)
    -- Line: 66
    -- upvalues: useNavigation (val), useProfileAnalyticsContext (val), useDispatch (val)
    -- upvalues: useProfileWrapperContext (val), React (val), AvatarSaveContext (val)
    -- upvalues: FFlagProfileUnifiedPurchaseLogging (val), FFlagProfileInspectAvatarSpin (val), RobloxAppHooks (val)
    -- upvalues: Enums (val), useLocalization (val), FFlagSocialEnableProfileInspectAndBuyAnalytics (val)
    -- upvalues: EventNames (val), sendProfilePurchaseEvents (val), MarketplaceUnifiedAction (val)
    -- upvalues: PurchaseBulkItems (val), HandlePurchaseItemsSuccess (val), getIsInsufficientRobuxError (val)
    -- upvalues: SetCurrentToastMessage (val), NumberLocalization (val), LocalizationService (val)
    -- upvalues: getIconRichText (val), IconName (val), View (val), Text (val)
    -- upvalues: FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav (val), InputHandlers (val)
    -- upvalues: FFlagProfileInspectAndBuyAutoFocus (val), ReactFocusNavigation (val), Dialog (val), DialogSize (val)
    -- upvalues: Checkbox (val), InputSize (val), Orientation (val), ButtonVariant (val), AppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), FocusNavigationEventNameEnum (val)
    -- types: a1: table
    local v1
    local u2 = useNavigation()
    local u4 = useProfileAnalyticsContext()
    local u6 = useDispatch()
    local u8 = useProfileWrapperContext()
    local u12 = React.useContext(AvatarSaveContext)
    local params = a1.navigation.state.params or {}
    local u19 = params.totalPrice or 0
    local purchasableLineItems = params.purchasableLineItems

    if not purchasableLineItems then
        purchasableLineItems = {}
    end

    local purchasedItems = if not FFlagProfileUnifiedPurchaseLogging then nil else params.purchasedItems
    local u28 = params.userId or ""
    local purchasedWearIds = params.purchasedWearIds

    if not purchasedWearIds then
        purchasedWearIds = {}
    end

    local ownedAssetIds = params.ownedAssetIds

    if not ownedAssetIds then
        ownedAssetIds = {}
    end

    local wearTypeMap = params.wearTypeMap

    if not wearTypeMap then
        wearTypeMap = {}
    end

    local source = if not FFlagProfileInspectAvatarSpin then nil else params.source
    local v2 = RobloxAppHooks.useLocalRobuxBalance()
    local u47 = if v2 == nil then params.robuxBalance or 0 else v2
    local v3 = {u2, u19, u47}
    local u71 = React.useCallback(
        function() -- Line: 85; upvalues: u2 (val), Enums (upval), u19 (val), u47 (val)
            u2.navigate(
                Enums.Screens.InsufficientRobuxDialog,
                {totalPrice = u19, robuxBalance = u47}
            )
        end,
        v3
    )
    local u87 = useLocalization({
        buyTitle = "IAPExperience.PurchasePrompt.Header.BuyAvatar",
        buyAction = "IAPExperience.PurchasePrompt.Action.Buy",
        totalPrice = "IAPExperience.PurchasePrompt.Label.TotalPriceV2",
        wearAfterPurchase = "Feature.Catalog.Label.WearAvatarAfterPurchase",
        purchasePartialFailure = "Feature.Avatar.Heading.LooksPurchasePartialSuccess",
        purchaseFailed = "CoreScripts.PurchasePrompt.PurchaseFailed.UnknownFailureNoItemName",
        purchaseSuccessSingular = {"Feature.Avatar.Message.LooksPurchaseSuccessSingular", numItems = 1},
        purchaseSuccessPlural = {"Feature.Avatar.Message.LooksPurchaseSuccessPlural", numItems = #purchasableLineItems},
    })
    local useMemo = React.useMemo
    local v4 = {
        u87.purchaseSuccessSingular,
        u87.purchaseSuccessPlural,
        u87.purchasePartialFailure,
    }
    local u95 = useMemo(
        function() -- Line: 106; upvalues: u87 (val)
            return {
                purchaseSuccessSingular = u87.purchaseSuccessSingular,
                purchaseSuccessPlural = u87.purchaseSuccessPlural,
                purchasePartialFailure = u87.purchasePartialFailure,
            }
        end,
        v4
    )
    local u99, u100 = React.useState(false)
    local u104, u105 = React.useState(true)
    local v5 = {u99, u2}
    local u112 = React.useCallback(
        function() -- Line: 121; upvalues: u99 (val), u2 (val)
            if u99 then
                return
            end

            u2.goBack()
        end,
        v5
    )
    local useCallback_3 = React.useCallback
    local v6 = {}
    local purchaseFailed = u87.purchaseFailed
    v6[1] = u99
    v6[2] = purchasableLineItems
    v6[3] = u28
    v6[4] = purchasedWearIds
    v6[5] = ownedAssetIds
    v6[6] = wearTypeMap
    v6[7] = u104
    v6[8] = u4
    v6[9] = u2
    v6[10] = u6
    v6[11] = u95
    v6[12] = u8
    v6[13] = u12
    v6[14] = u71
    v6[15] = purchaseFailed
    v6[16] = FFlagProfileInspectAvatarSpin and source or false
    v6[17] = if not FFlagProfileUnifiedPurchaseLogging then nil else purchasedItems
    local v7 = useCallback_3(
        function()
            -- Line: 129
            -- upvalues: u99 (val), purchasableLineItems (val), u100 (val)
            -- upvalues: FFlagSocialEnableProfileInspectAndBuyAnalytics (upval), u4 (val), EventNames (upval), u8 (val)
            -- upvalues: source (val), FFlagProfileUnifiedPurchaseLogging (upval), sendProfilePurchaseEvents (upval)
            -- upvalues: MarketplaceUnifiedAction (upval), purchasedItems (val), PurchaseBulkItems (upval), u28 (val)
            -- upvalues: HandlePurchaseItemsSuccess (upval), u104 (val), purchasedWearIds (val), ownedAssetIds (val)
            -- upvalues: wearTypeMap (val), u12 (val), u6 (val), u95 (val), u2 (val)
            -- upvalues: getIsInsufficientRobuxError (upval), u71 (val), SetCurrentToastMessage (upval), u87 (val)
            if not u99 and #purchasableLineItems ~= 0 then
                u100(true)

                if not FFlagSocialEnableProfileInspectAndBuyAnalytics then
                    u4.fireAnalyticsEvent(
                        EventNames.CatalogItemOpened,
                        {btnContext = "InspectAvatarBuyAll"}
                    )
                else
                    u4.fireAnalyticsEvent(
                        EventNames.InspectAvatarPurchaseConfirmed,
                        {profileSessionId = u8.profileSessionId, source = source}
                    )
                end

                if FFlagProfileUnifiedPurchaseLogging then
                    local v1 = purchasedItems or {}
                    sendProfilePurchaseEvents(MarketplaceUnifiedAction.PURCHASE_ATTEMPT, v1, u8.profileType)
                end

                ;(((PurchaseBulkItems({userId = u28, lineItems = purchasableLineItems})):andThen(function(a1)
                    -- Line: 159
                    -- upvalues: HandlePurchaseItemsSuccess (upval), u104 (upval), purchasedWearIds (upval)
                    -- upvalues: ownedAssetIds (upval), wearTypeMap (upval), FFlagProfileUnifiedPurchaseLogging (upval)
                    -- upvalues: purchasedItems (upval), u8 (upval), u12 (upval), u6 (upval), u95 (upval), u2 (upval)
                    HandlePurchaseItemsSuccess({
                        result = a1,
                        isWearAfterPurchaseChecked = u104,
                        purchasedWearIds = purchasedWearIds,
                        ownedAssetIds = ownedAssetIds,
                        wearTypeMap = wearTypeMap,
                        purchasedItems = if not FFlagProfileUnifiedPurchaseLogging then nil else purchasedItems,
                        profileWrapperContext = u8,
                        avatarSaveContext = u12,
                        dispatch = u6,
                        localized = u95,
                    })

                    u2.goBack()
                end)):catch(function(a1)
                    -- Line: 174
                    -- upvalues: getIsInsufficientRobuxError (upval), u71 (upval), u6 (upval)
                    -- upvalues: SetCurrentToastMessage (upval), u87 (upval), u2 (upval)
                    if getIsInsufficientRobuxError(a1) then
                        u71()
                        return
                    end

                    u6(
                        SetCurrentToastMessage({
                            isLocalized = true,
                            toastType = "PurchaseMessage",
                            toastMessage = u87.purchaseFailed,
                        })
                    )

                    u2.goBack()
                end)):finally(function() -- Line: 186; upvalues: u100 (upval)
                    u100(false)
                end)
            end
        end,
        v6
    )
    local useMemo_2 = React.useMemo
    local v8 = {u19, LocalizationService.RobloxLocaleId}
    v5 = useMemo_2(
        function()
            -- Line: 214
            -- upvalues: NumberLocalization (upval), u19 (val), LocalizationService (upval), getIconRichText (upval)
            -- upvalues: IconName (upval)
            local v1 = NumberLocalization.localize(u19, LocalizationService.RobloxLocaleId)
            return (("%* %*"):format(getIconRichText(IconName.Robux), v1))
        end,
        v8
    )
    local createElement = React.createElement
    local v9 = {
        BorderContainer = React.createElement(
            View,
            {
                tag = "auto-xy align-y-center align-x-center radius-medium padding-x-large row stroke-default padding-y-xsmall",
            },
            {
                LeftSide = React.createElement(
                    View,
                    {
                        LayoutOrder = 1,
                        tag = "row align-y-center gap-small padding-y-xsmall",
                        Size = UDim2.new(0.5, 0, 1, 0),
                    },
                    {
                        Label = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "auto-xy text-title-medium content-default text-align-x-left padding-y-xsmall",
                                Text = u87.totalPrice,
                            }
                        ),
                    }
                ),
                RightSide = React.createElement(
                    View,
                    {
                        LayoutOrder = 2,
                        tag = "row align-y-center align-x-right gap-large padding-y-xsmall",
                        Size = UDim2.new(0.5, 0, 1, 0),
                    },
                    {
                        Price = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "auto-xy text-title-medium content-emphasis text-align-x-right padding-y-xsmall",
                                RichText = true,
                                Text = v5,
                            }
                        ),
                    }
                ),
            }
        ),
    }
    v6 = createElement(
        View,
        {
            LayoutOrder = 1,
            tag = "size-full-1300 padding-left-xxsmall padding-right-xxsmall padding-top-small padding-bottom-large",
        },
        v9
    )

    if not FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then
        v8 = nil
    else
        v9 = {u112}
        v8 = React.useMemo(
            function() -- Line: 253; upvalues: InputHandlers (upval), u112 (val)
                return InputHandlers.onRelease(function(a1) -- Line: 254; upvalues: u112 (upval)
                    a1:cancel()
                    u112()
                end)
            end,
            v9
        )
    end

    local v10 = nil
    v9 = nil

    if FFlagProfileInspectAndBuyAutoFocus then
        local v11
        v1, v11 = ReactFocusNavigation.useDefaultFocusBehavior()
        v10 = v1
        v9 = v11
    end

    v1 = React.createElement(
        Dialog.Root,
        {
            size = DialogSize.Small,
            onClose = u112,
            ref = if not FFlagProfileInspectAndBuyAutoFocus then nil else v9,
            hasBackdrop = if not FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then nil else true,
        },
        {
            DialogTitle = React.createElement(
                Dialog.Title,
                {LayoutOrder = 1, text = u87.buyTitle}
            ),
            DialogContent = React.createElement(
                Dialog.Content,
                {LayoutOrder = 2},
                {
                    Body = React.createElement(
                        View,
                        {tag = "col gap-medium auto-y size-full-0 align-x-left"},
                        {
                            PriceTotal = v6,
                            WearCheckbox = React.createElement(
                                Checkbox,
                                {
                                    LayoutOrder = 2,
                                    label = u87.wearAfterPurchase,
                                    size = InputSize.XSmall,
                                    isChecked = u104,
                                    onActivated = function() -- Line: 288; upvalues: u105 (val), u104 (val)
                                        u105(not u104)
                                    end,
                                    isDisabled = u99,
                                }
                            ),
                        }
                    ),
                }
            ),
            DialogActions = React.createElement(
                Dialog.Actions,
                {
                    LayoutOrder = 3,
                    orientation = Orientation.Horizontal,
                    actions = {
                        {
                            text = u87.buyAction,
                            variant = ButtonVariant.Emphasis,
                            onActivated = v7,
                            ref = if not FFlagProfileInspectAndBuyAutoFocus then nil else v10,
                        },
                    },
                }
            ),
        }
    )

    if FFlagSocialEnableProfileInspectAndBuyConsoleFocusNav then
        return React.createElement(
            AppFocusRoot,
            {
                isAutoFocusRoot = true,
                isIsolated = true,
                surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                customEventHandlers = {[FocusNavigationEventNameEnum.NavigateBack] = {handler = v8}},
            },
            {Dialog = v1}
        )
    end

    return v1
end