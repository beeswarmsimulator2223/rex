-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.InExperienceShop.ShopEntrypoint
-- Decompile time: 21.90 ms

local Available, CoreGuiEnabled, v1
local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local StarterGui = game:GetService("StarterGui")
local React = require(CorePackages.Packages.React)
local Signals = require(CorePackages.Packages.Signals)
local Service = require(Chrome.Service)
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local WindowSizeSignal = require(Chrome.ChromeShared.Service.WindowSizeSignal)
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local initializeShopMenuController = require(Chrome.Integrations.InExperienceShop.initializeShopMenuController)
local ShopChromeWrapper = require(Chrome.Integrations.InExperienceShop.ShopChromeWrapper)
local ShopWindowLayout = require(Chrome.Integrations.InExperienceShop.ShopWindowLayout)
local FFlagLogFreeTrialDotAndMenuItemClick = require(Chrome.Flags.FFlagLogFreeTrialDotAndMenuItemClick)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local MappedSignal = ChromeUtils.MappedSignal
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local FFlagEnableFreeTrialBlueDot = InExperienceShop.FFlagEnableFreeTrialBlueDot
local FFlagEnableShopPrefetch = InExperienceShop.FFlagEnableShopPrefetch
local FFlagHideShopMenuOnFailure = InExperienceShop.FFlagHideShopMenuOnFailure
local FFlagCenterInExperienceShopWindow = InExperienceShop.FFlagCenterInExperienceShopWindow
local FFlagFixInExperienceShopCursorLock = InExperienceShop.FFlagFixInExperienceShopCursorLock
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableMenuTrailingBadge = SharedFlags.FFlagEnableMenuTrailingBadge
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagShowOfferBadge = SharedFlags.FFlagShowOfferBadge
local FFlagExperienceShopNewIconography = InExperienceShop.FFlagExperienceShopNewIconography
local FFlagEnableAnyFreeTrialToolTip = require(CorePackages.Workspace.Packages.InExperienceShop.FFlagEnableAnyFreeTrialToolTip)
local FFlagEnableFreeTrialShopMenuBadge = InExperienceShop.FFlagEnableFreeTrialShopMenuBadge
local FFlagMenuBadgePreferFreeTrialOverOffer = InExperienceShop.FFlagMenuBadgePreferFreeTrialOverOffer
local EngineFeature = game:GetEngineFeature("ShopCoreGuiToggleSupported")
local EngineFeature_2 = game:GetEngineFeature("EnableOpenShopSignal")
local u131 = MappedSignal.new(
    Service:onIntegrationStatusChanged(),
    function() -- Line: 44; upvalues: Service (val), Constants (val)
        return Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)
    end
)
local MAX_WINDOW_WIDTH = ShopWindowLayout.MAX_WINDOW_WIDTH
local MAX_WINDOW_HEIGHT = ShopWindowLayout.MAX_WINDOW_HEIGHT
local u139 = WindowSizeSignal.new(MAX_WINDOW_WIDTH, MAX_WINDOW_HEIGHT, false, true)
local v2 = game:DefineFastString("InExperienceShopNewBadgeStorageKey", "InExperienceShopNewBadgeStorageKey")
local v3 = game:DefineFastInt("NewBadgeDismissalMaxCountInExperienceShop", 5)
local v4 = game:DefineFastFlag("EnableNewBadgeInExperienceShop", false) and FFlagEnableMenuTrailingBadge
local v5 = nil
local dismiss = nil
local u189 = nil
local u190 = nil
local reportActivated = nil

if FFlagShowOfferBadge then
    local InExperienceOffers = require(CorePackages.Workspace.Packages.InExperienceOffers)
    v5 = (InExperienceOffers.Utils.createOfferBadgeTextSignal(InExperienceOffers.FeatureKeys.RobloxShop))
end

if FFlagEnableFreeTrialShopMenuBadge then
    local submitFreeTrialMenuBadge = require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialMenuBadge)
    local u186 = submitFreeTrialMenuBadge()
    local u188 = nil
    u189 = u186
    u190 = u188
    reportActivated = submitFreeTrialMenuBadge.reportActivated
    v5 = if not FFlagMenuBadgePreferFreeTrialOverOffer then
        if u188 == nil then
            u186
        else
            function(a1) -- Line: 94; upvalues: u188 (val), u186 (val)
                local v1 = u188(a1)

                if v1 ~= nil then
                    return v1
                end

                return u186(a1)
            end
    else
        if u188 == nil then
            if u188 == nil then
                u186
            else
                function(a1) -- Line: 94; upvalues: u188 (val), u186 (val)
                    local v1 = u188(a1)

                    if v1 ~= nil then
                        return v1
                    end

                    return u186(a1)
                end
        else
            function(a1) -- Line: 86; upvalues: u186 (val), u188 (val)
                local v1 = u186(a1)

                if v1 ~= nil then
                    return v1
                end

                return u188(a1)
            end
    dismiss = submitFreeTrialMenuBadge.dismiss
    local u201 = false

    local function reportTrialBadgeSeen()
        -- Line: 107
        -- upvalues: u201 (ref), u186 (val), FFlagMenuBadgePreferFreeTrialOverOffer (val), u188 (val), Service (val)
        -- upvalues: Constants (val), submitFreeTrialMenuBadge (val)
        if not u201 and u186(false) ~= nil then
            if not FFlagMenuBadgePreferFreeTrialOverOffer and u188 ~= nil and u188(false) ~= nil then
                return
            end

            if not Service:withinCurrentSubmenu(Constants.IN_EXPERIENCE_SHOP_ID) then
                return
            end

            u201 = true
            submitFreeTrialMenuBadge.reportMounted()
            submitFreeTrialMenuBadge.reportViewed()
        end
    end

    ;(Service:currentSubMenu()):connect(function()
        -- Line: 127
        -- upvalues: Service (val), Constants (val), u201 (ref), reportTrialBadgeSeen (val)
        if not Service:withinCurrentSubmenu(Constants.IN_EXPERIENCE_SHOP_ID) then
            u201 = false
            return
        end

        reportTrialBadgeSeen()
    end)

    Signals.createEffect(function(a1)
        -- Line: 136
        -- upvalues: u186 (val), FFlagMenuBadgePreferFreeTrialOverOffer (val), u188 (val), reportTrialBadgeSeen (val)
        u186(a1)

        if not FFlagMenuBadgePreferFreeTrialOverOffer and u188 ~= nil then
            u188(a1)
        end

        reportTrialBadgeSeen()
    end)
end

if v4 then
    v1 = {localStorageKey = v2}
    v1.maxViewCount = if not v4 then 0 else v3
    v1.customText = v5
elseif v5 == nil then
    v1 = nil
else
    v1 = {localStorageKey = v2}
    v1.maxViewCount = if not v4 then 0 else v3
    v1.customText = v5
end

if not EngineFeature then
    CoreGuiEnabled = false
else
    CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.All)

    if not CoreGuiEnabled then
        CoreGuiEnabled = StarterGui:GetCoreGuiEnabled(Enum.CoreGuiType.ExperienceShop)
    end
end

local u275 = true

local function getInitialAvailability()
    -- Line: 172
    -- upvalues: CoreGuiEnabled (ref), FFlagHideShopMenuOnFailure (val), u275 (ref), Service (val)
    if CoreGuiEnabled and not FFlagHideShopMenuOnFailure then
        return Service.AvailabilitySignal.Available
    end

    u275 = false

    return Service.AvailabilitySignal.Unavailable
end

local function toggleShopWindow()
    -- Line: 180
    -- upvalues: FFlagCenterInExperienceShopWindow (val), ShopWindowLayout (val), Service (val), Constants (val)
    if FFlagCenterInExperienceShopWindow then
        ShopWindowLayout.toggleInExperienceShopWindow()
        return
    end

    Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
end

local function isTrialMenuBadgeVisible()
    -- Line: 190
    -- upvalues: u189 (ref), FFlagMenuBadgePreferFreeTrialOverOffer (val), u190 (ref)
    local v1 = u189

    if v1 ~= nil and v1(false) ~= nil then
        if not FFlagMenuBadgePreferFreeTrialOverOffer then
            local v2 = u190

            if v2 ~= nil and v2(false) ~= nil then
                return false
            end
        end

        return true
    end

    return false
end

local function reportShopOpenedFromMenuRow()
    -- Line: 207
    -- upvalues: u189 (ref), FFlagMenuBadgePreferFreeTrialOverOffer (val), u190 (ref), reportActivated (ref)
    -- upvalues: FFlagEnableFreeTrialBlueDot (val), CorePackages (val)
    local v1
    local v2 = u189

    if v2 == nil or v2(false) == nil then
        v1 = false
    elseif FFlagMenuBadgePreferFreeTrialOverOffer then
        v1 = true
    else
        local v3 = u190
        v1 = if v3 == nil then true else v3(false) == nil
    end

    if v1 then
        v1 = reportActivated

        if v1 ~= nil then
            v1()
        end

        return
    end

    if not FFlagEnableFreeTrialBlueDot then
        return
    end

    local submitFreeTrialBlueDot = require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialBlueDot)

    if submitFreeTrialBlueDot.isHamburgerBlueDotShowing(false) then
        submitFreeTrialBlueDot.reportActivated()
    end
end

local function dismissTrialBadgeIfShopIsClosed() -- Line: 224; upvalues: dismiss (ref), Service (val), Constants (val)
    if dismiss ~= nil and not Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
        dismiss()
    end
end

local v6 = {label = "Feature.Avatar.Action.Shop", cachePosition = true, draggable = true}

if not CoreGuiEnabled then
    u275 = false
    Available = Service.AvailabilitySignal.Unavailable
elseif not FFlagHideShopMenuOnFailure then
    Available = Service.AvailabilitySignal.Available
else
    u275 = false
    Available = Service.AvailabilitySignal.Unavailable
end

v6.initialAvailability = Available
v6.id = Constants.IN_EXPERIENCE_SHOP_ID
v6.sideSheetPlacement = SideSheetPlacement.AboveFold
v6.sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then
    nil
else
    SideSheetOpenBehavior.WindowBesideSheet
v6.windowSize = u139
v6.startingWindowPosition = ShopWindowLayout.getStartingWindowPosition()

function v6.activated(a1)
    -- Line: 241
    -- upvalues: FFlagLogFreeTrialDotAndMenuItemClick (val), Chrome (val), Service (val), Constants (val)
    -- upvalues: reportShopOpenedFromMenuRow (val), dismiss (ref), FFlagCenterInExperienceShopWindow (val)
    -- upvalues: ShopWindowLayout (val)
    if FFlagLogFreeTrialDotAndMenuItemClick then
        local trialIndicatorShopOpen = require(Chrome.Integrations.InExperienceShop.trialIndicatorShopOpen)

        if not Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID)
            and not trialIndicatorShopOpen.isOutsideTrialIndicator()
            and Service:withinCurrentSubmenu(Constants.IN_EXPERIENCE_SHOP_ID) then
            reportShopOpenedFromMenuRow()
        end
    end

    if dismiss ~= nil and not Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
        dismiss()
    end

    if FFlagCenterInExperienceShopWindow then
        ShopWindowLayout.toggleInExperienceShopWindow()
        return
    end

    Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
end

v6.menuTrailingBadgeConfig = v1
v6.isActivated = u131
v6.components = {
    Icon = function() -- Line: 259; upvalues: CommonIcon (val), FFlagExperienceShopNewIconography (val), u131 (val)
        return CommonIcon(if not FFlagExperienceShopNewIconography then "BuildingStore" else "ShoppingBasket", nil, u131)
    end,
    Window = function()
        -- Line: 266
        -- upvalues: React (val), ShopChromeWrapper (val), u139 (val), MAX_WINDOW_WIDTH (val), MAX_WINDOW_HEIGHT (val)
        return React.createElement(
            ShopChromeWrapper,
            {
                windowSize = u139,
                maxWindowWidth = MAX_WINDOW_WIDTH,
                maxWindowHeight = MAX_WINDOW_HEIGHT,
            }
        )
    end,
}
local u552 = Service:register(v6)

if FFlagFixInExperienceShopCursorLock then
    initializeShopMenuController(GuiService, u131)
end

if FFlagEnableShopPrefetch then
    local prefetchShopDataOnGameJoin = require(CorePackages.Workspace.Packages.InExperienceShop.prefetchShopDataOnGameJoin)

    if not FFlagHideShopMenuOnFailure then
        task.spawn(prefetchShopDataOnGameJoin)
    else
        task.spawn(
            prefetchShopDataOnGameJoin,
            function(a1) -- Line: 288; upvalues: u275 (ref), CoreGuiEnabled (ref), u552 (val); types: a1: boolean
                if not a1 then
                    return
                end

                u275 = true

                if CoreGuiEnabled then
                    u552.availability:available()
                end
            end
        )
    end
end

if FFlagEnableAnyFreeTrialToolTip then
    require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialTooltips)()
end

if FFlagEnableFreeTrialBlueDot then
    require(CorePackages.Workspace.Packages.InExperienceShop.submitFreeTrialBlueDot)()
end

if EngineFeature_2 then
    MarketplaceService.OpenShopRequested:Connect(function(a1)
        -- Line: 325
        -- upvalues: Players (val), FFlagHideShopMenuOnFailure (val), u275 (ref), Service (val), Constants (val)
        -- upvalues: dismiss (ref), FFlagCenterInExperienceShopWindow (val), ShopWindowLayout (val)
        if a1 == Players.LocalPlayer then
            if FFlagHideShopMenuOnFailure and not u275 then
                return
            end

            if not Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
                if dismiss ~= nil and not Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
                    dismiss()
                end

                if FFlagCenterInExperienceShopWindow then
                    ShopWindowLayout.toggleInExperienceShopWindow()
                    return
                end

                Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
            end
        end
    end)
end

if EngineFeature then
    local function updateShopAvailability()
        -- Line: 344
        -- upvalues: CoreGuiEnabled (ref), FFlagHideShopMenuOnFailure (val), u275 (ref), u552 (val), Service (val)
        -- upvalues: Constants (val)
        if not CoreGuiEnabled then
            if Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
                Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
            end

            u552.availability:unavailable()

            return
        end

        if FFlagHideShopMenuOnFailure and not u275 then
            if Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
                Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
            end

            u552.availability:unavailable()

            return
        end

        u552.availability:available()
    end

    ChromeUtils.setCoreGuiAvailability(
        u552,
        Enum.CoreGuiType.ExperienceShop,
        function(a1)
            -- Line: 356
            -- upvalues: CoreGuiEnabled (ref), FFlagHideShopMenuOnFailure (val), u275 (ref), u552 (val), Service (val)
            -- upvalues: Constants (val)
            if not a1 then
                if Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
                    Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
                end

                u552.availability:unavailable()

                return
            end

            if FFlagHideShopMenuOnFailure and not u275 then
                if Service:isWindowOpen(Constants.IN_EXPERIENCE_SHOP_ID) then
                    Service:toggleWindow(Constants.IN_EXPERIENCE_SHOP_ID)
                end

                u552.availability:unavailable()

                return
            end

            u552.availability:available()
        end
    )
end

return u552