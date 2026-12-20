-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Components.FlyoutSidePanelComponent
-- Decompile time: 22.34 ms

local Parent = script:FindFirstAncestor("FlyoutSidePanel").Parent
local React = require(Parent.React)
local AppEventIngestService = require(Parent.RoactServiceTags).AppEventIngestService
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local useScreenSize = require(Parent.RobloxAppHooks).useScreenSize
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local useLocalRobuxBalance = require(Parent.RobloxAppHooks).useLocalRobuxBalance
local Foundation = require(Parent.Foundation)
local useTokens = Foundation.Hooks.useTokens
local Divider = Foundation.Divider
local FFlagLuaAppAddTestIdsForArrow = require(Parent.SharedFlags).FFlagLuaAppAddTestIdsForArrow
local createNextOrder = require(Parent.ReactUtils).createNextOrder
local Constants = require(script.Parent.Parent.Constants)
local useFlyoutNavigationItems = require(script.Parent.Parent.Hooks.useFlyoutNavigationItems)
local DrawerContainer = require(Parent.Drawer).DrawerContainer
local useDeviceInsets = require(Parent.Responsive).useDeviceInsets
local RobuxPill = require(script.Parent.RobuxPill)
local FlyoutNavigationList = require(script.Parent.FlyoutNavigationList)
local FlyoutQuickSigninButton = require(script.Parent.FlyoutQuickSigninButton)
local FlyoutReportLogs = require(script.Parent.FlyoutReportLogs)
local FlyoutSwitchAccountButton = require(script.Parent.FlyoutSwitchAccountButton)
local FlyoutProfileCard = require(script.Parent.FlyoutProfileCard)
local SwitchAccountTooltip = require(script.Parent.SwitchAccountTooltip)
local useFlyoutSwitchAccount = require(script.Parent.Parent.Hooks.useFlyoutSwitchAccount)
local useDismissFlyoutOnPartyTopBanner = require(script.Parent.Parent.Hooks.useDismissFlyoutOnPartyTopBanner)
local useSetDrawerVisible = require(Parent.Drawer).Hooks.useSetDrawerVisible
local FFlagFlyoutSidePanelUseSharedProfileCard = require(script.Parent.Parent.Flags.FFlagFlyoutSidePanelUseSharedProfileCard)
local ProfileCard = if not FFlagFlyoutSidePanelUseSharedProfileCard then
    nil
else
    require(Parent.ProfileCard).ProfileCard
local useFlyoutSidePanelLogging = require(script.Parent.Parent.Hooks.useFlyoutSidePanelLogging)
local FlyoutAccountSwitcherIXP = require(Parent.SharedExperimentDefinition).FlyoutAccountSwitcherIXP
local FlyoutAnalytics = require(script.Parent.Parent.Analytics.FlyoutAnalytics)
local TermsPrivacyFooter = require(script.Parent.TermsPrivacyFooter)
local SharedFlags = require(Parent.SharedFlags)
local FFlagEnableBlackbird = SharedFlags.FFlagEnableBlackbird
local FFlagEnableBlackbirdOnFlyoutMenu = SharedFlags.FFlagEnableBlackbirdOnFlyoutMenu
local v1 = game:DefineFastFlag("EnableBlackbirdUpsellOnFlyoutMenu", false)
local FFlagEnableFlyoutMenuRobuxCardRefactor = SharedFlags.FFlagEnableFlyoutMenuRobuxCardRefactor
local FFlagEnableBlackbirdCheck = SharedFlags.FFlagEnableBlackbirdCheck
local FFlagEnablePlusReferralFlyoutEntry = SharedFlags.FFlagEnablePlusReferralFlyoutEntry
local FFlagEnablePlusReferralRecipientFlyoutEntry = SharedFlags.FFlagEnablePlusReferralRecipientFlyoutEntry
local FFlagFixOverlayTopInsetForDeviceSafeInsets = SharedFlags.FFlagFixOverlayTopInsetForDeviceSafeInsets
local shouldUseDeviceSafeInsets = require(Parent.Display).shouldUseDeviceSafeInsets
local FFlagFlyoutSidePanelUseProfileFrameThumbnail = SharedFlags.FFlagFlyoutSidePanelUseProfileFrameThumbnail
local useHasRobloxSubscription = if not FFlagEnableBlackbirdCheck then
    nil
else
    require(script.Parent.Parent.Hooks.useHasRobloxSubscription)
local usePlusReferralFlyoutBannerBlindness = if FFlagEnablePlusReferralFlyoutEntry then
    require(script.Parent.Parent.Hooks.usePlusReferralFlyoutBannerBlindness)
else
    if not FFlagEnablePlusReferralRecipientFlyoutEntry then
        nil
    else
        require(script.Parent.Parent.Hooks.usePlusReferralFlyoutBannerBlindness)
local u204 = game:DefineFastInt("PlusReferralRecipientFlyoutBannerMaxImpressions", 10)
local PlusReferralBanner = if not FFlagEnablePlusReferralFlyoutEntry then
    nil
else
    require(script.Parent.PlusReferralBanner)
local PlusReferralRecipientBanner = if not FFlagEnablePlusReferralRecipientFlyoutEntry then
    nil
else
    require(script.Parent.PlusReferralRecipientBanner)
local BlackbirdUpsellBanner = if not FFlagEnableBlackbird then
    nil
else
    if not FFlagEnableBlackbirdOnFlyoutMenu then
        nil
    else
        if not v1 then nil else require(script.Parent.BlackbirdUpsellBanner)

local function selectStatusBarHeight(a1) -- Line: 114
    return a1.TopBar.statusBarHeight or 0
end

local function selectGlobalGuiInset(a1) -- Line: 118
    return a1.GlobalGuiInset or {left = 0, top = 0, right = 0, bottom = 0}
end

local function getFlyoutMenuWidth(a1, a2) -- Line: 122; upvalues: Constants (val); types: a1: number, a2: number
    return (math.min(Constants.FLYOUT_SIDE_PANEL_WIDTH * a2, a1 - Constants.FLYOUT_SIDE_PADDING * a2))
end

return React.memo(function(a1, a2)
    -- Line: 127
    -- upvalues: useTokens (val), useLocalRobuxBalance (val), useSelector (val), selectStatusBarHeight (val)
    -- upvalues: selectGlobalGuiInset (val), FFlagFixOverlayTopInsetForDeviceSafeInsets (val), useDeviceInsets (val)
    -- upvalues: shouldUseDeviceSafeInsets (val), useScreenSize (val), Constants (val), useAppPolicy (val)
    -- upvalues: FFlagEnableBlackbirdCheck (val), useHasRobloxSubscription (val)
    -- upvalues: FFlagEnablePlusReferralRecipientFlyoutEntry (val), usePlusReferralFlyoutBannerBlindness (val)
    -- upvalues: u204 (val), FFlagEnableBlackbird (val), BlackbirdUpsellBanner (val)
    -- upvalues: FFlagEnablePlusReferralFlyoutEntry (val), useFlyoutNavigationItems (val), createNextOrder (val)
    -- upvalues: useSetDrawerVisible (val), FFlagFlyoutSidePanelUseSharedProfileCard (val), useRoactService (val)
    -- upvalues: AppEventIngestService (val), useFlyoutSidePanelLogging (val), React (val)
    -- upvalues: FlyoutAccountSwitcherIXP (val), useFlyoutSwitchAccount (val), FlyoutAnalytics (val), ProfileCard (val)
    -- upvalues: FFlagFlyoutSidePanelUseProfileFrameThumbnail (val), FlyoutProfileCard (val), SwitchAccountTooltip (val)
    -- upvalues: FFlagEnableFlyoutMenuRobuxCardRefactor (val), RobuxPill (val), Foundation (val), Divider (val)
    -- upvalues: PlusReferralBanner (val), PlusReferralRecipientBanner (val), FlyoutNavigationList (val)
    -- upvalues: FFlagLuaAppAddTestIdsForArrow (val), FlyoutSwitchAccountButton (val), FlyoutQuickSigninButton (val)
    -- upvalues: FlyoutReportLogs (val), TermsPrivacyFooter (val), useDismissFlyoutOnPartyTopBanner (val)
    -- upvalues: DrawerContainer (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local v4 = useLocalRobuxBalance()
    local v5 = useSelector(selectStatusBarHeight)
    local v6 = useSelector(selectGlobalGuiInset)
    local v7 = nil

    if FFlagFixOverlayTopInsetForDeviceSafeInsets then
        v2 = useDeviceInsets()
        v7 = if not shouldUseDeviceSafeInsets then nil else v2
    end

    v2 = v6.top + v5
    local bottom = if not v7 then v6.bottom else 0
    local X = (useScreenSize()).X
    local Scale = v3.Config.UI.Scale
    local v8 = X - Constants.FLYOUT_SIDE_PADDING * Scale
    local v9 = math.min(Constants.FLYOUT_SIDE_PANEL_WIDTH * Scale, v8)
    local v10 = useAppPolicy(function(a1) -- Line: 142
        return a1.getDisableBlackbirdEntrypoints() or false
    end)
    local v11 = if not FFlagEnableBlackbirdCheck then false else useHasRobloxSubscription()
    v8 = false
    local v12 = false
    local referrerId = nil

    if FFlagEnablePlusReferralRecipientFlyoutEntry then
        local pendingReferral = a1.pendingReferral
        local recipientEligibility = a1.recipientEligibility
        local hasPending = if not pendingReferral then false else pendingReferral.hasPending
        referrerId = if not pendingReferral then nil else pendingReferral.referrerId
        local eligible = if not recipientEligibility then false else recipientEligibility.eligible
        v1 = usePlusReferralFlyoutBannerBlindness(not v11 and hasPending and eligible, "RobloxPlusUpsellImpressionCount4", u204)
        v8 = not v10 and FFlagEnableBlackbird and not v11 and hasPending and eligible and v1
        local isLoading = if not recipientEligibility then false else recipientEligibility.isLoading
        v12 = if not pendingReferral then
            false
        else
            pendingReferral.isLoading or hasPending and isLoading
    end

    local v13 = not v10

    if v13 then
        v13 = false

        if BlackbirdUpsellBanner ~= nil then
            v13 = not v11 and not v8 and not v12
        end
    end

    local v14 = false

    if FFlagEnablePlusReferralFlyoutEntry then
        local senderEligibility = a1.senderEligibility
        local eligible_2 = if not senderEligibility then false else senderEligibility.eligible
        v1 = usePlusReferralFlyoutBannerBlindness(v11 and eligible_2, "RobloxPlusUpsellImpressionCount2")
        v14 = v11 and eligible_2 and v1
    end

    local v15 = v4 and v4 >= 0
    v1 = useFlyoutNavigationItems()
    local v16 = createNextOrder()
    local u206 = useSetDrawerVisible()
    local u212 = nil

    if FFlagFlyoutSidePanelUseSharedProfileCard then
        u212 = useRoactService(AppEventIngestService)
    end

    useFlyoutSidePanelLogging(v1.myLibraryItems)

    local v17 = {u206}
    local u223 = React.useCallback(
        function() -- Line: 205; upvalues: u206 (val)
            u206(false)
        end,
        v17
    )
    local v18 = if not FlyoutAccountSwitcherIXP.isUsernameAccountSwitcherEnabled() then
        nil
    else
        useFlyoutSwitchAccount(a1.onSwitchAccountActivated, u223)
    v17 = React.useCallback(
        function(a1) -- Line: 214; upvalues: FlyoutAnalytics (upval)
            FlyoutAnalytics.onFlyoutSidePanelClosed(a1)
        end,
        {}
    )
    local v19 = nil

    if FFlagFlyoutSidePanelUseSharedProfileCard then
        local useCallback_3 = React.useCallback
        local v20 = {u223, u212, a1.localUserModel, a1.onProfileActivated}
        v19 = useCallback_3(
            function() -- Line: 220; upvalues: u223 (val), a1 (val), FlyoutAnalytics (upval), u212 (ref)
                u223()

                if a1.onProfileActivated then
                    a1.onProfileActivated()

                    local id = a1.localUserModel and a1.localUserModel.id or ""
                    FlyoutAnalytics.sendMoreLegacyAndFlyoutItemClickEvent(u212, "Profile", id)
                end
            end,
            v20
        )
    end

    local createElement = React.createElement
    local Fragment = React.Fragment
    local v21 = {
        UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, v3.Padding.XLarge),
                PaddingBottom = UDim.new(0, v3.Padding.XLarge),
                PaddingLeft = UDim.new(0, v3.Padding.XLarge),
                PaddingRight = UDim.new(0, v3.Padding.XLarge),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v22 = {
        Padding = UDim.new(0, v3.Gap.Large),
        SortOrder = Enum.SortOrder.LayoutOrder,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Top,
    }
    v21.UIListLayout = createElement_3("UIListLayout", v22)
    local v23 = if not FFlagFlyoutSidePanelUseSharedProfileCard then
        React.createElement(
            FlyoutProfileCard,
            {
                layoutOrder = v16(),
                localUserModel = a1.localUserModel,
                isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else v11,
                onProfileActivated = a1.onProfileActivated,
                closeDrawer = u223,
            }
        )
    else
        React.createElement(
            ProfileCard,
            {
                layoutOrder = v16(),
                localUserModel = a1.localUserModel,
                isRobloxSubscriber = if not FFlagEnableBlackbirdCheck then nil else v11,
                onProfileActivated = v19,
                onSwitchAccountActivated = if not FlyoutAccountSwitcherIXP.isUsernameAccountSwitcherEnabled() then
                    nil
                else
                    v18.onProfileActivated,
                switchAccountAnchorRef = if not FlyoutAccountSwitcherIXP.isUsernameAccountSwitcherEnabled() then
                    nil
                else
                    v18.anchorRef,
                useProfileFrameThumbnail = FFlagFlyoutSidePanelUseProfileFrameThumbnail,
            }
        )
    v21.ProfileCard = v23
    v21.SwitchAccountTooltip = if not FlyoutAccountSwitcherIXP.isSwitchAccountTooltipEnabled() then
        nil
    else
        React.createElement(
            SwitchAccountTooltip,
            {
                anchorRef = v18.anchorRef,
                isEligible = a1.onSwitchAccountActivated ~= nil,
                dismissRef = v18.dismissRef,
            }
        )
    v21.RobuxPill = if FFlagEnableFlyoutMenuRobuxCardRefactor or not v15 then
        nil
    else
        React.createElement(
            RobuxPill,
            {
                layoutOrder = v16(),
                openPurchaseRobuxPage = a1.openPurchaseRobuxPage,
                robuxBalance = v4,
                closeDrawer = u223,
            }
        )

    if not FFlagEnableFlyoutMenuRobuxCardRefactor or not (v15 or v13 or v14 or v8) then
        v23 = nil
    else
        local createElement_8 = React.createElement
        local View = Foundation.View
        v22 = {tag = "col size-full-0 auto-y", LayoutOrder = v16()}
        v22.stroke = {
            Color = v3.Color.Stroke.Default.Color3,
            Transparency = v3.Color.Stroke.Default.Transparency,
            Thickness = v3.Stroke.Standard,
        }
        v22.cornerRadius = UDim.new(0, v3.Radius.Medium)
        local v24 = {
            RobuxPill = if not v15 then
                nil
            else
                React.createElement(
                    RobuxPill,
                    {
                        layoutOrder = 1,
                        openPurchaseRobuxPage = a1.openPurchaseRobuxPage,
                        robuxBalance = v4,
                        closeDrawer = u223,
                    }
                ),
        }
        v24.UpsellDivider = if not v15 or not v13 then
            nil
        else
            React.createElement(
                Divider,
                {LayoutOrder = 2}
            )
        v24.BlackbirdUpsellBanner = if not v13 then
            nil
        else
            React.createElement(
                BlackbirdUpsellBanner,
                {layoutOrder = 3, closeDrawer = u223}
            )
        v24.PlusReferralDivider = if not v14 then
            nil
        else
            if v15 then
                React.createElement(
                    Divider,
                    {LayoutOrder = 4}
                )
            else
                if not v13 then nil else React.createElement(
                    Divider,
                    {LayoutOrder = 4}
                )
        v24.PlusReferralBanner = if not v14 then
            nil
        else
            React.createElement(
                PlusReferralBanner,
                {layoutOrder = 5, closeDrawer = u223}
            )
        v24.PlusReferralRecipientDivider = if not v8 then
            nil
        else
            if v15 or v13 then
                React.createElement(
                    Divider,
                    {LayoutOrder = 6}
                )
            else
                if not v14 then nil else React.createElement(
                    Divider,
                    {LayoutOrder = 6}
                )
        v24.PlusReferralRecipientBanner = if not v8 then
            nil
        else
            React.createElement(
                PlusReferralRecipientBanner,
                {
                    layoutOrder = 7,
                    closeDrawer = u223,
                    referrerId = referrerId,
                    onOpenReferralSheet = a1.onOpenReferralSheet,
                }
            )
        v23 = createElement_8(View, v22, v24)
    end

    v21.RobuxCard = v23
    v21.MyLibrary = React.createElement(
        FlyoutNavigationList,
        {
            layoutOrder = v16(),
            navigationItems = v1.myLibraryItems,
            closeDrawer = u223,
            buildCreatorWebNavUrl = a1.buildCreatorWebNavUrl,
        }
    )
    v21.Divider = React.createElement(
        Divider,
        {
            testId = if not FFlagLuaAppAddTestIdsForArrow then nil else "--core-ui-flyout-divider-library",
            LayoutOrder = v16(),
        }
    )
    local createElement_15 = React.createElement
    v22 = {
        layoutOrder = v16(),
        navigationItems = v1.additionalNavigationItems,
        closeDrawer = u223,
        buildCreatorWebNavUrl = a1.buildCreatorWebNavUrl,
    }
    v21.AdditionalNavigation = createElement_15(FlyoutNavigationList, v22)

    if not a1.onSwitchAccountActivated or not FlyoutAccountSwitcherIXP.isBottomButtonEnabled() then
        v23 = nil
    else
        local createElement_16 = React.createElement
        v22 = {layoutOrder = v16()}
        local onBottomButtonActivated = if not FlyoutAccountSwitcherIXP.isUsernameAccountSwitcherEnabled() then
            a1.onSwitchAccountActivated
        else
            v18.onBottomButtonActivated
        v22.onSwitchAccountActivated = onBottomButtonActivated
        v22.closeDrawer = if not FlyoutAccountSwitcherIXP.isUsernameAccountSwitcherEnabled() then
            u223
        else
            nil
        v23 = createElement_16(FlyoutSwitchAccountButton, v22)
    end

    v21.SwitchAccountButton = v23
    v21.QuickSigninButton = React.createElement(
        FlyoutQuickSigninButton,
        {layoutOrder = v16(), closeDrawer = u223}
    )
    v21.LogOut = a1.renderLogOut(v16())
    v21.ReportLogs = if not a1.openReportLogConfirmation then
        nil
    else
        React.createElement(
            FlyoutReportLogs,
            {
                layoutOrder = v16(),
                openReportLogConfirmation = a1.openReportLogConfirmation,
                closeDrawer = u223,
            }
        )
    v21.TermsPrivacyFooter = React.createElement(
        TermsPrivacyFooter,
        {layoutOrder = v16(), closeDrawer = u223}
    )
    local v25 = createElement(Fragment, nil, v21)

    useDismissFlyoutOnPartyTopBanner()

    return (React.createElement(
        DrawerContainer,
        {
            displayOrder = a1.displayOrder,
            menuWidth = v9,
            children = v25,
            topOffset = v2,
            bottomOffset = bottom,
            deviceSafeInsets = v7,
            backgroundStyle = v3.Color.Surface.Surface_0,
            onDrawerClosedAnalytics = v17,
        }
    ))
end)