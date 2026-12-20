-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.MenuOfferTooltip
-- Decompile time: 14.11 ms

local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local React = require(CorePackages.Packages.React)
local Foundation = require(CorePackages.Packages.Foundation)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local InExperienceOffers = require(CorePackages.Workspace.Packages.InExperienceOffers)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local useMappedSignal = require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
local FFlagOfferNotifyOnGlobalIcon = SharedFlags.FFlagOfferNotifyOnGlobalIcon
local FFlagHideOfferNotificationsWhenShopEmpty = SharedFlags.FFlagHideOfferNotificationsWhenShopEmpty
local u53 = nil
local toggleInExperienceShopWindow = nil

if FFlagOfferNotifyOnGlobalIcon then
    u53 = require(CorePackages.Workspace.Packages.InExperienceShop)
    toggleInExperienceShopWindow = require(Chrome.Integrations.InExperienceShop.ShopWindowLayout).toggleInExperienceShopWindow
end

local Service = require(Chrome.Service)
local FFlagLogFreeTrialDotAndMenuItemClick = require(Chrome.Flags.FFlagLogFreeTrialDotAndMenuItemClick)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local TooltipContext = require(Chrome.ChromeShared.Unibar.Tooltips.TooltipContext)
local useIsTooltipTurn = require(Chrome.ChromeShared.Unibar.Tooltips.useIsTooltipTurn)
local EducationalTooltip = Foundation.EducationalTooltip
local OverlayProvider = Foundation.OverlayProvider
local ButtonVariant = Foundation.Enums.ButtonVariant
local PopoverSide = Foundation.Enums.PopoverSide
local PopoverAlign = Foundation.Enums.PopoverAlign
local FeatureKeys = InExperienceOffers.FeatureKeys
local getOffersStore = InExperienceOffers.getOffersStore
local isNotificationEligible = InExperienceOffers.Utils.isNotificationEligible
local selectActiveOffer = InExperienceOffers.Utils.selectActiveOffer
local useOffersForKey = InExperienceOffers.Hooks.useOffersForKey
local useShopHasItems = InExperienceOffers.Hooks.useShopHasItems
local useSignalState = SignalsReact.useSignalState
local u112 = game:DefineFastInt("MenuOfferTooltipPriority", 1500)
local u118 = game:DefineFastInt("MenuOfferTooltipShowDelayMs", 1500)
local u124 = game:DefineFastInt("MenuOfferTooltipDismissDelayMs", 7000)

local function MenuOfferTooltipContent(a1)
    -- Line: 61
    -- upvalues: useOffersForKey (val), FeatureKeys (val), useSignalState (val), getOffersStore (val), React (val)
    -- upvalues: isNotificationEligible (val), selectActiveOffer (val), Constants (val), Service (val)
    -- upvalues: FFlagLogFreeTrialDotAndMenuItemClick (val), Chrome (val), toggleInExperienceShopWindow (ref)
    -- upvalues: TooltipContext (val), useIsTooltipTurn (val), useMappedSignal (val), FFlagOfferNotifyOnGlobalIcon (val)
    -- upvalues: FFlagHideOfferNotificationsWhenShopEmpty (val), useShopHasItems (val), u112 (val), u118 (val)
    -- upvalues: u124 (val), GuiService (val), ButtonVariant (val), OverlayProvider (val), EducationalTooltip (val)
    -- upvalues: PopoverSide (val), PopoverAlign (val)
    -- types: a1: table
    local u4 = useOffersForKey(FeatureKeys.RobloxShop)
    local u10 = useSignalState(getOffersStore(false).getOfferExposureSnapshot)
    local v1 = {u4, u10}
    local v2 = React.useMemo(
        function()
            -- Line: 68
            -- upvalues: u4 (val), u10 (val), isNotificationEligible (upval), selectActiveOffer (upval)
            if u4 ~= nil and u10 ~= nil then
                local v1 = {}

                for i, j in u4 do
                    if isNotificationEligible(j, u10) then
                        table.insert(v1, j)
                    end
                end

                return selectActiveOffer(v1, "tooltip")
            end

            return nil
        end,
        v1
    )
    local v3, u22 = React.useState(false)
    local useEffect = React.useEffect
    local v4 = {a1.anchorRef}

    useEffect(
        function() -- Line: 84; upvalues: u22 (val), a1 (val)
            local v1 = false

            if a1.anchorRef ~= nil then
                v1 = a1.anchorRef.current ~= nil
            end

            u22(v1)
        end,
        v4
    )

    local v5, u33 = React.useState(false)
    local u38 = React.useCallback(
        function() -- Line: 90; upvalues: u33 (val)
            u33(true)
        end,
        {}
    )
    local v6 = {u38}
    local v7 = React.useCallback(
        function()
            -- Line: 94
            -- upvalues: u38 (val), Constants (upval), Service (upval), FFlagLogFreeTrialDotAndMenuItemClick (upval)
            -- upvalues: Chrome (upval), toggleInExperienceShopWindow (upval), getOffersStore (upval)
            u38()

            local IN_EXPERIENCE_SHOP_ID = Constants.IN_EXPERIENCE_SHOP_ID

            if Service:isWindowOpen(IN_EXPERIENCE_SHOP_ID) then
                return
            end

            if not Service:isIntegrationValid(IN_EXPERIENCE_SHOP_ID) then
                if toggleInExperienceShopWindow
                    and getOffersStore(false).getIsInExperienceShopGlobalIconAvailable(false) then
                    toggleInExperienceShopWindow()
                end

                return
            end

            if FFlagLogFreeTrialDotAndMenuItemClick then
                require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen).beginOutsideTrialIndicator()
            end

            Service:activate(IN_EXPERIENCE_SHOP_ID)

            if FFlagLogFreeTrialDotAndMenuItemClick then
                require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen).finishOutsideTrialIndicator()
            end
        end,
        v6
    )
    local tooltip = if v2 == nil then nil else v2.presentationData.tooltip
    local offerId = if v2 == nil then nil else v2.offerId
    local u54 = React.useContext(TooltipContext)
    local v8 = useIsTooltipTurn("MENU_OFFER_TOOLTIP") or false
    local u62 = React.useRef(u54)
    local v9 = {u54}

    React.useEffect(
        function() -- Line: 124; upvalues: u62 (val), u54 (val)
            u62.current = u54
        end,
        v9
    )

    local v10 = (Service:integrations())[Constants.IN_EXPERIENCE_SHOP_ID]
    v9 = useMappedSignal(if not v10 then nil else v10.availability)
        == Service.AvailabilitySignal.Available
    local v11 = false

    if FFlagOfferNotifyOnGlobalIcon then
        v11 = useSignalState(getOffersStore(false).getHasInExperienceShopOpened)
    end

    local v12 = FFlagHideOfferNotificationsWhenShopEmpty and not useShopHasItems()
    local u132 = false

    if tooltip ~= nil then
        u132 = false

        if a1.visible == true then
            u132 = v9

            if u132 then
                u132 = v3

                if u132 then
                    u132 = not v5
                end
            end
        end
    end

    if FFlagOfferNotifyOnGlobalIcon then
        local v13 = false

        if tooltip ~= nil then
            v13 = false

            if a1.visible == true then
                v13 = v3 and not v5 and not v11
            end
        end

        u132 = v13
    end

    if v12 then
        u132 = false
    end

    local v14 = {u132, offerId}
    React.useEffect(
        function() -- Line: 151; upvalues: u62 (val), u132 (ref), u112 (upval), u118 (upval), u124 (upval)
            local current = u62.current

            if u132 and current ~= nil then
                current.registerTooltip("MENU_OFFER_TOOLTIP", u112, u118, u124)
                return function() -- Line: 164; upvalues: current (val)
                    current.unregisterTooltip("MENU_OFFER_TOOLTIP")
                end
            end

            return nil
        end,
        v14
    )

    local v15 = {u132, u38}
    React.useEffect(
        function() -- Line: 172; upvalues: u132 (ref), Service (upval), u38 (val), GuiService (upval)
            if not u132 then
                return nil
            end

            local u9 = (Service:onIntegrationActivated()):connect(function() -- Line: 177; upvalues: u38 (upval)
                u38()
            end)
            local u15 = GuiService.MenuOpened:Connect(function() -- Line: 180; upvalues: u38 (upval)
                u38()
            end)

            return function() -- Line: 184; upvalues: u9 (val), u15 (val)
                u9:disconnect()
                u15:Disconnect()
            end
        end,
        v15
    )

    if tooltip ~= nil and u132 and v8 then
        return (React.createElement(
            OverlayProvider,
            nil,
            {
                Tooltip = React.createElement(
                    EducationalTooltip,
                    {
                        isOpen = true,
                        testId = "menu-offer-tooltip",
                        anchorRef = a1.anchorRef,
                        title = tooltip.title .. string.rep(" ", 10),
                        side = PopoverSide.Bottom,
                        align = PopoverAlign.Start,
                        actions = {
                            {
                                text = tooltip.buttonText,
                                variant = ButtonVariant.Emphasis,
                                onActivated = v7,
                            },
                        },
                        onClose = u38,
                        onPressedOutside = u38,
                    }
                ),
            }
        ))
    end

    return nil
end

return (React.memo(function(a1)
    -- Line: 219
    -- upvalues: FFlagOfferNotifyOnGlobalIcon (val), useSignalState (val), getOffersStore (val), Service (val)
    -- upvalues: Constants (val), useMappedSignal (val), u53 (ref), React (val), MenuOfferTooltipContent (val)
    -- types: a1: table
    if FFlagOfferNotifyOnGlobalIcon then
        local v1 = useSignalState(getOffersStore(false).getIsInExperienceShopGlobalIconAvailable)
        local v2 = (Service:integrations())[Constants.IN_EXPERIENCE_SHOP_ID]
        local v3 = useMappedSignal(if not v2 then nil else v2.availability)
            == Service.AvailabilitySignal.Available
        local v4 = useSignalState(function(a1) -- Line: 227; upvalues: u53 (upval)
            local GetShopGlobalIconStore = u53.GetShopGlobalIconStore

            if GetShopGlobalIconStore then
                return (GetShopGlobalIconStore(a1).getIconInstance(a1))
            end

            return nil
        end)
        local v5 = React.useRef(v4)
        v5.current = v4

        if v1 then
            if v5.current ~= nil then
                return React.createElement(
                    MenuOfferTooltipContent,
                    {visible = true, anchorRef = v5}
                )
            end

            return nil
        end

        if not v3 then
            return nil
        end
    end

    return React.createElement(MenuOfferTooltipContent, a1)
end))