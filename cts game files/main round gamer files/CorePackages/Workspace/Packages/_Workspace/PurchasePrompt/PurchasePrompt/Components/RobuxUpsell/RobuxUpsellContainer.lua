-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Components.RobuxUpsell.RobuxUpsellContainer
-- Decompile time: 39.15 ms

local GuiService = game:GetService("GuiService")
local PurchasePrompt = script:FindFirstAncestor("PurchasePrompt")
local Parent = PurchasePrompt.Parent
local PurchasePromptDeps = require(Parent.PurchasePromptDeps)
local IAPExperience = require(Parent.IAPExperience)
local Roact = PurchasePromptDeps.Roact
local React = require(Parent.React)
local CoreScriptsRootProvider = require(Parent.CoreScriptsRoactCommon).CoreScriptsRootProvider
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local FocusRoot = FocusNavigationUtils.FocusRoot
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local Navigation = require(Parent.Navigation)
local Cryo = require(Parent.Cryo)
local selectPrice = require(PurchasePrompt.Selectors.selectPrice)
local PromptNativeUpsellSuggestions = require(PurchasePrompt.Actions.PromptNativeUpsellSuggestions)
local SetPostPurchaseActions = require(PurchasePrompt.Actions.SetPostPurchaseActions)
local SetPromptState = require(PurchasePrompt.Actions.SetPromptState)
local SetWindowState = require(PurchasePrompt.Actions.SetWindowState)
local PurchaseFlow = require(PurchasePrompt.Enums.PurchaseFlow)
local PromptState = require(PurchasePrompt.Enums.PromptState)

require(PurchasePrompt.Models.RobuxUpsell)

local GetUpsellSuggestionsTypes = IAPExperience.Api.PaymentsGateway.GetUpsellSuggestionsTypes
local completeRequest = require(PurchasePrompt.Thunks.completeRequest)
local purchaseItem = require(PurchasePrompt.Thunks.purchaseItem)
local launchRobuxUpsell = require(PurchasePrompt.Thunks.launchRobuxUpsell)
local openRobuxStore = require(PurchasePrompt.Thunks.openRobuxStore)
local openSecuritySettings = require(PurchasePrompt.Thunks.openSecuritySettings)
local openTermsOfUse = require(PurchasePrompt.Thunks.openTermsOfUse)
local initiateUserPurchaseSettingsPrecheck = require(PurchasePrompt.Thunks.initiateUserPurchaseSettingsPrecheck)
local retryPurchaseAfterUpsell = require(PurchasePrompt.Thunks.retryPurchaseAfterUpsell)
local fetchCartPricing = require(PurchasePrompt.Thunks.fetchCartPricing)
local fetchInGameItemCartPricing = require(PurchasePrompt.Thunks.fetchInGameItemCartPricing)
local RequestType = require(PurchasePrompt.Enums.RequestType)
local selectCartPricingResponse = require(PurchasePrompt.Selectors.selectCartPricingResponse)
local selectIsCartPricingFetching = require(PurchasePrompt.Selectors.selectIsCartPricingFetching)
local sendEvent = require(PurchasePrompt.Thunks.sendEvent)
local isMockingPurchases = require(PurchasePrompt.Utils.isMockingPurchases)
local getPlayerPrice = require(PurchasePrompt.Utils.getPlayerPrice)
local isLinksAllowed = require(PurchasePrompt.Utils.isLinksAllowed)
local SelectedRobuxPackage = require(PurchasePrompt.Utils.SelectedRobuxPackage)
local connectToStore = require(PurchasePrompt.connectToStore)
local ExternalEventConnection = require(PurchasePrompt.Components.Connection.ExternalEventConnection)
local GetFFLagUseCoreScriptsRootProviderForUpsellModal = require(PurchasePrompt.Flags.GetFFLagUseCoreScriptsRootProviderForUpsellModal)
local FFlagSetMenuOnPurchasePrompt = require(PurchasePrompt.Flags.FFlagSetMenuOnPurchasePrompt)
local UpsellSuggestionsAPIMaxPackages = require(Parent.SharedFlags).UpsellSuggestionsAPIMaxPackages
local RobuxUpsellOverlay = require(script.Parent.RobuxUpsellOverlay)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppsEnablePromptVIPServerPurchase = SharedFlags.FFlagLuaAppsEnablePromptVIPServerPurchase
local FFlagEnableRobuxUpsellPlusButtonExperiment = IAPExperience.Flags.FFlagEnableRobuxUpsellPlusButtonExperiment
local FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal = SharedFlags.FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal
local FFlagSkipBuyDelayForExperienceShop = require(PurchasePrompt.Flags.FFlagSkipBuyDelayForExperienceShop)
local getBlackbirdUpsellBannerProductInfo = require(PurchasePrompt.Utils.getBlackbirdUpsellBannerProductInfo)
local startRobuxUpsellPlusPurchase = require(PurchasePrompt.Utils.startRobuxUpsellPlusPurchase)
local v1 = Roact.Component:extend(script.Name)

function v1.init(a1) -- Line: 70; upvalues: RequestType (val), AppPage (val), startRobuxUpsellPlusPurchase (val)
    a1.state = {screenSize = Vector2.new(0, 0)}
    a1.isRobloxPlusUpsellStarting = false

    function a1.changeScreenSize(a1_2) -- Line: 79; upvalues: a1 (val)
        if a1.state.screenSize ~= a1_2.AbsoluteSize then
            a1:setState({screenSize = a1_2.AbsoluteSize})
        end
    end

    function a1.fetchCartPricingForPurchasePrompt(a1_2, a2)
        -- Line: 86
        -- upvalues: a1 (val), RequestType (upval)
        -- types: a1_2: boolean, a2: table?
        if a2 == nil then
            return nil
        end

        local requestType = a1.props.requestType

        if requestType ~= RequestType.GamePass and requestType ~= RequestType.Product then
            return a1.props.fetchCartPricing(a2)
        end

        return a1.props.fetchInGameItemCartPricing(a2)
    end

    function a1.navigateToBuyRobux() -- Line: 101; upvalues: a1 (val), AppPage (upval)
        a1.props.navigation.navigate(AppPage.PurchaseRobux)
    end

    function a1.navigateToTermsOfUse() -- Line: 105; upvalues: a1 (val)
        a1.props.openTermsOfUse(a1.props.navigation)
    end

    function a1.openRobloxPlusUpsell() -- Line: 109; upvalues: a1 (val), startRobuxUpsellPlusPurchase (upval)
        if a1.isRobloxPlusUpsellStarting then
            return
        end

        a1.isRobloxPlusUpsellStarting = true
        startRobuxUpsellPlusPurchase({
            purchaseFlowUUID = a1.props.purchaseFlowUUID,
            setPromptState = a1.props.setPromptState,
            setWindowState = a1.props.setWindowState,
            onRobloxSubscriptionUpsellSuccess = a1.props.onRobloxSubscriptionUpsellSuccess,
            retryPurchaseAfterUpsell = a1.props.retryPurchaseAfterUpsell,
            completeRequest = a1.props.completeRequest,
            onFlowEnded = function() -- Line: 122; upvalues: a1 (upval)
                a1.isRobloxPlusUpsellStarting = false
            end,
        })
    end
end

function v1:getRobloxPlusPromptKey() -- Line: 129
    local purchaseFlowUUID = self.props.purchaseFlowUUID

    if type(purchaseFlowUUID) == "string" and purchaseFlowUUID ~= "" then
        return purchaseFlowUUID
    end

    local productPayload = self.props.productPayload
    local id = if type(productPayload) ~= "table" then nil else productPayload.id

    if id ~= nil then
        return (tostring(id))
    end

    return nil
end

function v1:isRobuxUpsellModalVisible() -- Line: 142; upvalues: PurchaseFlow (val), PromptState (val)
    local v1
    local purchaseFlow = self.props.purchaseFlow

    if purchaseFlow == PurchaseFlow.RobuxUpsellV2 then
        v1 = self.props.promptState == PromptState.RobuxUpsell
    else
        v1 = false

        if purchaseFlow == PurchaseFlow.LargeRobuxUpsell then
            v1 = self.props.promptState == PromptState.RobuxUpsell
        end
    end

    return v1
end

function v1:createElement()
    -- Line: 148
    -- upvalues: GetUpsellSuggestionsTypes (val), getBlackbirdUpsellBannerProductInfo (val), PurchaseFlow (val)
    -- upvalues: FFlagEnableRobuxUpsellPlusButtonExperiment (val), PromptState (val), isLinksAllowed (val), Roact (val)
    -- upvalues: RobuxUpsellOverlay (val), UpsellSuggestionsAPIMaxPackages (val)
    -- upvalues: FFlagLuaAppsEnablePromptVIPServerPurchase (val), getPlayerPrice (val)
    -- upvalues: FFlagSkipBuyDelayForExperienceShop (val), ExternalEventConnection (val), GuiService (val)
    -- upvalues: FFlagSetMenuOnPurchasePrompt (val)
    local props = self.props
    local state = self.state
    local v1 = if not self:isRobuxUpsellModalVisible() then nil else self:getRobloxPlusPromptKey()
    local isUserEligibleForUnifiedPurchaseFlow = false

    if v1 ~= nil then
        isUserEligibleForUnifiedPurchaseFlow = props.isUserEligibleForUnifiedPurchaseFlow
            and props.experimentVariant
                == GetUpsellSuggestionsTypes.ExperimentVariant.PlusPromotion
    end

    local v2 = getBlackbirdUpsellBannerProductInfo(props.robloxSubscriptionProducts)
    local initialDiscountPercentage = if not v2 then nil else v2.initialDiscountPercentage
    local v3 = nil

    if type(initialDiscountPercentage) == "number" then
        v3 = initialDiscountPercentage
    end

    if props.purchaseFlow ~= PurchaseFlow.RobuxUpsellV2
        and props.purchaseFlow ~= PurchaseFlow.LargeRobuxUpsell then
        return nil
    end

    if FFlagEnableRobuxUpsellPlusButtonExperiment
        and props.promptState == PromptState.BlackbirdUpsellInProgress then
        return nil
    end

    local v4 = isLinksAllowed()
    local imageUrl = props.productInfo.imageUrl

    if string.find(props.productInfo.imageUrl, "assetid=0") then
        imageUrl = nil
    end

    local createElement = Roact.createElement
    local v5 = {Size = UDim2.new(1, 0, 1, 0)}
    v5[Roact.Change.AbsoluteSize] = self.changeScreenSize
    v5.BackgroundTransparency = 1
    local v6 = {}
    local createElement_2 = Roact.createElement
    local v7 = {
        screenSize = state.screenSize,
        virtualItemPrice = props.virtualItemPrice,
        requestType = props.requestType,
        promptState = props.promptState,
        purchaseFlow = props.purchaseFlow,
        purchaseError = props.purchaseError,
        economicRestrictionError = props.economicRestrictionError,
    }
    v7.useUpsellSuggestions = UpsellSuggestionsAPIMaxPackages > 1
    v7.upsellSuggestions = props.robuxSuggestions
    v7.selectedUpsellIndex = props.robuxPackageSelection
    v7.virtualItemBadgeType = props.virtualItemBadgeType

    function v7.onUpsellSuggestionsSelected(a1) -- Line: 199; upvalues: props (val); types: a1: number
        props.onUpsellSuggestionsSelected(props.robuxSuggestions, a1, props.virtualItemBadgeType, props.experimentVariant)
    end

    v7.useUnifiedProductPurchaseModal = self.props.isUserEligibleForUnifiedPurchaseFlow
    v7.purchaseAnalyticsMetadata = self.props.purchaseAnalyticsMetadata
    v7.cartPricingResponse = props.cartPricingResponse
    v7.collectibleItemId = props.collectibleItemId
    v7.isCartPricingLoading = props.isCartPricingLoading
    v7.onCartOfferAppliedChanged = self.fetchCartPricingForPurchasePrompt
    v7.postPurchaseActions = props.postPurchaseActions
    v7.setPostPurchaseActions = props.setPostPurchaseActions
    v7.onRobloxPlusButtonActivated = if not isUserEligibleForUnifiedPurchaseFlow then
        nil
    else
        self.openRobloxPlusUpsell
    v7.robloxPlusDiscountPercentage = v3
    v7.isMonthlyPrice = if not FFlagLuaAppsEnablePromptVIPServerPurchase then
        nil
    else
        props.productInfo.isMonthlyPrice
    v7.robuxProviderId = props.robuxProductId
    v7.robuxProductId = props.productId
    v7.itemIcon = imageUrl
    v7.itemProductId = props.productInfo.productId
    v7.itemName = props.productInfo.name
    v7.itemRobuxCost = getPlayerPrice(props.productInfo, props.accountInfo.membershipType == 4, props.expectedPrice)
    v7.iapRobuxAmount = props.robuxPurchaseAmount or 0
    v7.iapCostStr = props.price
    v7.beforeRobuxBalance = props.accountInfo.balance
    v7.isTestPurchase = props.isTestPurchase
    v7.isGamepadEnabled = props.isGamepadEnabled
    v7.isFromInExperienceShop = if not FFlagSkipBuyDelayForExperienceShop then
        nil
    else
        props.isFromInExperienceShop
    v7.purchaseItem = props.purchaseItem
    v7.promptRobuxPurchase = props.promptRobuxPurchase
    local navigateToBuyRobux = if not self.props.isUserEligibleForUnifiedPurchaseFlow then
        props.openRobuxStore
    else
        self.navigateToBuyRobux
    v7.openRobuxStore = navigateToBuyRobux
    v7.openTermsOfUse = v4 and self.navigateToTermsOfUse or nil
    v7.openSecuritySettings = v4 and props.openSecuritySettings or nil
    v7.dispatchFetchPurchaseWarning = props.dispatchFetchPurchaseWarning
    v7.endPurchase = props.completeRequest
    v7.onAnalyticEvent = props.onAnalyticEvent
    v7.humanoidModel = props.humanoidModel
    v6.Prompt = createElement_2(RobuxUpsellOverlay, v7)
    v6.ModalFix = Roact.createElement(
        "ImageButton",
        {BackgroundTransparency = 0, Modal = true, Size = UDim2.new(0, 0, 0, 0)}
    )
    v6.OnCoreGuiMenuOpened = Roact.createElement(
        ExternalEventConnection,
        {
            event = GuiService.MenuOpened,
            callback = function() -- Line: 264; upvalues: FFlagSetMenuOnPurchasePrompt (upval), self (val), props (val)
                if FFlagSetMenuOnPurchasePrompt and self.menuOpenedBySelf then
                    self.menuOpenedBySelf = false
                    return
                end

                props.completeRequest()
            end,
        }
    )

    return createElement("Frame", v5, v6)
end

function v1.render(a1)
    -- Line: 275
    -- upvalues: FFlagSetMenuOnPurchasePrompt (val), GuiService (val)
    -- upvalues: GetFFLagUseCoreScriptsRootProviderForUpsellModal (val), Roact (val), CoreScriptsRootProvider (val)
    -- upvalues: React (val), FocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    local v1 = a1:createElement()

    if FFlagSetMenuOnPurchasePrompt then
        if v1 ~= nil then
            a1.menuOpenedBySelf = true
        end

        GuiService:SetMenuIsOpen(v1 ~= nil, "RobuxUpsellContainer")
    end

    if GetFFLagUseCoreScriptsRootProviderForUpsellModal() then
        return Roact.createElement(
            CoreScriptsRootProvider,
            {},
            {
                FocusNavigationCoreScriptsWrapper = React.createElement(
                    FocusRoot,
                    {
                        isIsolated = true,
                        isAutoFocusRoot = true,
                        surfaceIdentifier = FocusNavigableSurfaceIdentifierEnum.CentralOverlay,
                    },
                    {RobuxUpsellContainer = v1}
                ),
            }
        )
    end

    return v1
end

local u202 = v1

return (connectToStore(
    function(a1)
        -- Line: 311
        -- upvalues: isMockingPurchases (val), SelectedRobuxPackage (val), FFlagSkipBuyDelayForExperienceShop (val)
        -- upvalues: selectPrice (val), selectCartPricingResponse (val), selectIsCartPricingFetching (val)
        -- upvalues: FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal (val)
        local v1 = isMockingPurchases(a1.promptRequest.requestType)
        local collectibleItemId = a1.productInfo.collectibleItemId

        if type(collectibleItemId) ~= "string" or collectibleItemId == "" then
            local collectibleItemId_2 = a1.promptRequest.collectibleItemId
            collectibleItemId = if type(collectibleItemId_2) ~= "string" then
                nil
            else
                if collectibleItemId_2 == "" then nil else collectibleItemId_2
        end

        local v2 = {
            purchaseFlow = a1.purchaseFlow,
            requestType = a1.promptRequest.requestType,
            expectedPrice = a1.promptRequest.expectedPrice,
            promptState = a1.promptState,
            purchaseError = a1.purchaseError,
            economicRestrictionError = a1.economicRestrictionError,
            productInfo = a1.productInfo,
            accountInfo = a1.accountInfo,
            robuxSuggestions = a1.robuxUpsellSuggestions.products,
            robuxPackageSelection = a1.robuxUpsellSuggestions.selection,
            virtualItemBadgeType = a1.robuxUpsellSuggestions.virtualItemBadgeType,
            experimentVariant = a1.robuxUpsellSuggestions.experimentVariant,
            robuxProductId = SelectedRobuxPackage.getRobuxProductId(a1),
            productId = SelectedRobuxPackage.getProductId(a1),
            robuxPurchaseAmount = SelectedRobuxPackage.getRobuxPurchaseAmount(a1),
            robuxAmountBeforeBonus = SelectedRobuxPackage.getRobuxAmountBeforeBonus(a1),
            price = SelectedRobuxPackage.getPrice(a1),
            isTestPurchase = v1,
            isGamepadEnabled = a1.gamepadEnabled,
        }
        v2.isFromInExperienceShop = if not FFlagSkipBuyDelayForExperienceShop then
            nil
        else
            a1.productPayload and a1.productPayload.isFromInExperienceShop
        v2.humanoidModel = a1.promptRequest.humanoidModel
        v2.isUserEligibleForUnifiedPurchaseFlow = a1.isUserEligibleForUnifiedPurchaseFlow
        v2.purchaseAnalyticsMetadata = a1.purchaseAnalyticsMetadata
        v2.purchaseFlowUUID = a1.purchaseFlowUUID
        v2.virtualItemPrice = selectPrice(a1)
        v2.collectibleItemId = collectibleItemId
        v2.cartPricingResponse = selectCartPricingResponse(a1)
        v2.isCartPricingLoading = selectIsCartPricingFetching(a1)
        v2.postPurchaseActions = a1.postPurchaseActions
        v2.productPayload = a1.productPayload
        v2.robloxSubscriptionProducts = a1.robloxSubscriptionProducts
        v2.onRobloxSubscriptionUpsellSuccess = if not FFlagAddOnRobloxSubscriptionUpsellSuccessCallbackToUnifiedPurchaseModal then
            nil
        else
            if not a1.purchaseCallbacks then
                nil
            else
                a1.purchaseCallbacks.onRobloxSubscriptionUpsellSuccess

        return v2
    end,
    function(a1)
        -- Line: 367
        -- upvalues: purchaseItem (val), fetchCartPricing (val), fetchInGameItemCartPricing (val)
        -- upvalues: launchRobuxUpsell (val), openRobuxStore (val), openSecuritySettings (val), openTermsOfUse (val)
        -- upvalues: initiateUserPurchaseSettingsPrecheck (val), GuiService (val), completeRequest (val)
        -- upvalues: retryPurchaseAfterUpsell (val), SetPromptState (val), SetWindowState (val)
        -- upvalues: PromptNativeUpsellSuggestions (val), sendEvent (val), SetPostPurchaseActions (val)
        return {
            purchaseItem = function() -- Line: 369; upvalues: a1 (val), purchaseItem (upval)
                return a1(purchaseItem())
            end,
            fetchCartPricing = function(a1_2) -- Line: 372; upvalues: a1 (val), fetchCartPricing (upval); types: a1_2: table?
                return a1(fetchCartPricing(a1_2))
            end,
            fetchInGameItemCartPricing = function(a1_2) -- Line: 375; upvalues: a1 (val), fetchInGameItemCartPricing (upval); types: a1_2: table?
                return a1(fetchInGameItemCartPricing(a1_2))
            end,
            promptRobuxPurchase = function() -- Line: 378; upvalues: a1 (val), launchRobuxUpsell (upval)
                return a1(launchRobuxUpsell())
            end,
            openRobuxStore = function() -- Line: 381; upvalues: a1 (val), openRobuxStore (upval)
                return a1(openRobuxStore())
            end,
            openSecuritySettings = function() -- Line: 384; upvalues: a1 (val), openSecuritySettings (upval)
                return a1(openSecuritySettings())
            end,
            openTermsOfUse = function(a1_2) -- Line: 387; upvalues: a1 (val), openTermsOfUse (upval)
                return a1(openTermsOfUse(a1_2))
            end,
            dispatchFetchPurchaseWarning = function() -- Line: 390; upvalues: a1 (val), initiateUserPurchaseSettingsPrecheck (upval)
                return a1(initiateUserPurchaseSettingsPrecheck())
            end,
            completeRequest = function() -- Line: 393; upvalues: GuiService (upval), a1 (val), completeRequest (upval)
                GuiService.SelectedCoreObject = nil
                return a1(completeRequest())
            end,
            retryPurchaseAfterUpsell = function() -- Line: 397; upvalues: a1 (val), retryPurchaseAfterUpsell (upval)
                return a1(retryPurchaseAfterUpsell())
            end,
            setPromptState = function(a1_2) -- Line: 400; upvalues: a1 (val), SetPromptState (upval)
                return a1(SetPromptState(a1_2))
            end,
            setWindowState = function(a1_2) -- Line: 403; upvalues: a1 (val), SetWindowState (upval)
                return a1(SetWindowState(a1_2))
            end,
            onUpsellSuggestionsSelected = function(a1_2, a2, a3, a4)
                -- Line: 406
                -- upvalues: a1 (val), PromptNativeUpsellSuggestions (upval)
                -- types: a1_2: table, a2: number, a3: string, a4: string?
                return a1(PromptNativeUpsellSuggestions(a1_2, a2, a3, a4))
            end,
            onAnalyticEvent = function(a1_2, a2) -- Line: 414; upvalues: a1 (val), sendEvent (upval)
                return a1(sendEvent(a1_2, a2))
            end,
            setPostPurchaseActions = function(a1_2) -- Line: 417; upvalues: a1 (val), SetPostPurchaseActions (upval)
                a1(SetPostPurchaseActions(a1_2))
            end,
        }
    end
)(function(a1) -- Line: 299; upvalues: Navigation (val), Roact (val), u202 (val), Cryo (val)
    return Roact.createElement(
        u202,
        Cryo.Dictionary.join(
            a1,
            {navigation = Navigation.useNavigation()}
        )
    )
end))