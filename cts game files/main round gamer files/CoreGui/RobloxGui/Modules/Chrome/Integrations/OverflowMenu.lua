-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.Integrations.OverflowMenu
-- Decompile time: 30.52 ms

local v1
local Chrome = script:FindFirstAncestor("Chrome")
local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local Service = require(Chrome.Service)
local ChromeUtils = require(Chrome.ChromeShared.Service.ChromeUtils)
local ChromeIntegrationUtils = require(Chrome.Integrations.ChromeIntegrationUtils)
local RespawnUtils = require(Chrome.Integrations.RespawnUtils)
local MappedSignal = ChromeUtils.MappedSignal
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle
local Chrome_2 = require(CorePackages.Workspace.Packages.Chrome)
local SideSheetOpenBehavior = Chrome_2.Enums.SideSheetOpenBehavior
local SideSheetPlacement = Chrome_2.Enums.SideSheetPlacement
local CommonIcon = require(Chrome.Integrations.CommonIcon)
local CommonFtuxTooltip = require(Chrome.Integrations.CommonFtuxTooltip)
local AvatarSwitcherFtuxTooltip = require(Chrome.Integrations.AvatarSwitcher.AvatarSwitcherFtuxTooltip)
local RunService = game:GetService("RunService")
local VRService = game:GetService("VRService")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local PlayerListManager = require(RobloxGui.Modules.PlayerList.PlayerListManager)
local EmotesMenuMaster = require(RobloxGui.Modules.EmotesMenu.EmotesMenuMaster)
local FFlagEnableNewBackpack = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableNewBackpack
local Signal = require(CorePackages.Workspace.Packages.AppCommonLib).Signal
local Features = if not FFlagEnableNewBackpack then
    nil
else
    require(CorePackages.Workspace.Packages.System).Features
local BackpackScript = if FFlagEnableNewBackpack then
    nil
else
    require(RobloxGui.Modules.BackpackScript)
local useMappedSignal = Chrome_2.Hooks.useMappedSignal
local GetFFlagIsSquadEnabled = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagIsSquadEnabled
local useAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy).useAppPolicy
local MenuIcon = require(RobloxGui.Modules.TopBar.ComponentsV2.MenuIcon)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local Constants = require(Chrome.ChromeShared.Unibar.Constants)
local TooltipContext = require(Chrome.ChromeShared.Unibar.Tooltips.TooltipContext)
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local SelfieView = require(RobloxGui.Modules.SelfieView)
local GetFStringConnectTooltipLocalStorageKey = require(Chrome.Flags.GetFStringConnectTooltipLocalStorageKey)
local GetFIntRobloxConnectFtuxShowDelayMs = require(Chrome.Flags.GetFIntRobloxConnectFtuxShowDelayMs)
local GetFIntRobloxConnectFtuxDismissDelayMs = require(Chrome.Flags.GetFIntRobloxConnectFtuxDismissDelayMs)
local GetFFlagEnableAppChatInExperience = require(CorePackages.Workspace.Packages.SharedFlags).GetFFlagEnableAppChatInExperience
local GetShouldShowPlatformChatBasedOnPolicy = require(Chrome.Flags.GetShouldShowPlatformChatBasedOnPolicy)
local Flags = require(Chrome.ChromeShared.Flags)
local FFlagTokenizeUnibarConstantsWithStyleProvider = Flags.FFlagTokenizeUnibarConstantsWithStyleProvider
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagKeepSideSheetOpenBesideMenu = SharedFlags.FFlagKeepSideSheetOpenBesideMenu
local FFlagExperienceAgeRatingBadge = require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagExperienceAgeRatingBadge
local MenuIconContext = require(script.Parent.Parent.Parent.TopBar.Components.MenuIconContext)
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local v2 = game:DefineFastFlag("AppChatEnabledChromeDropdownFtuxTooltip", false)
local u245 = game:DefineFastFlag("AvatarSwitcherFtuxTooltip", false)
local FFlagEnableInExperienceShop = game:DefineFastFlag("InExperienceShopFtuxTooltip", false)

if FFlagEnableInExperienceShop then
    FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop
end

local FFlagEnableAnyFreeTrialToolTip = require(CorePackages.Workspace.Packages.InExperienceShop.FFlagEnableAnyFreeTrialToolTip)
local FFlagOfferNineDotActivityIndicator = SharedFlags.FFlagOfferNineDotActivityIndicator

if FFlagOfferNineDotActivityIndicator then
    FFlagOfferNineDotActivityIndicator = Flags.FFlagChromeNineDotActivityIndicator
end

local FFlagChromeNineDotActivityIndicator = require(CorePackages.Workspace.Packages.InExperienceShop.FFlagEnableFreeTrialBlueDot)

if FFlagChromeNineDotActivityIndicator then
    FFlagChromeNineDotActivityIndicator = Flags.FFlagChromeNineDotActivityIndicator
end

local useInExperienceOfferExposure = require(Chrome.Integrations.InExperienceShop.useInExperienceOfferExposure)
local u290 = nil

if FFlagOfferNineDotActivityIndicator then
    u290 = require(Chrome.Integrations.InExperienceShop.useOfferNineDotActivityIndicator)
end

local u300 = nil

if FFlagChromeNineDotActivityIndicator then
    u300 = require(Chrome.Integrations.InExperienceShop.useFreeTrialNineDotActivityIndicator)
end

local u313 = nil

if FFlagEnableInExperienceShop then
    u313 = require(Chrome.Integrations.InExperienceShop.InExperienceShopFtuxTooltip)
end

local MenuOfferTooltip = require(Chrome.Integrations.InExperienceShop.MenuOfferTooltip)
local usePublishShopAvailability = require(Chrome.Integrations.InExperienceShop.usePublishShopAvailability)
local u342 = nil
local openInExperienceShopWindow = nil

if FFlagEnableAnyFreeTrialToolTip then
    u342 = require(CorePackages.Workspace.Packages.InExperienceShop.FreeTrialToolTip)
    openInExperienceShopWindow = require(Chrome.Integrations.InExperienceShop.ShopWindowLayout).openInExperienceShopWindow
end

local u354 = game:DefineFastInt("UnibarConnectTooltipPriority", 2000)
local u360 = game:DefineFastInt("TrialAvailableTooltipPriority", 1400)
local FreeTrialToolTipChrome = nil

if FFlagEnableAnyFreeTrialToolTip then
    function FreeTrialToolTipChrome(a1)
        -- Line: 121
        -- upvalues: React (val), TooltipContext (val), u342 (ref), u360 (val)
        return React.createElement(
            u342,
            {
                anchorRef = a1.anchorRef,
                visible = a1.visible,
                onOpenShop = a1.onOpenShop,
                tooltipQueue = React.useContext(TooltipContext),
                priority = u360,
            }
        )
    end
end

local u409 = GetFFlagEnableAppChatInExperience()

if u409 then
    u409 = v2

    if u409 then
        u409 = GetShouldShowPlatformChatBasedOnPolicy()
    end
end

local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local InExperienceUIVRIXP = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).InExperienceUIVRIXP
local SELFIE_VIEW_ID = Constants.SELFIE_VIEW_ID
local u463 = MappedSignal.new(
    (PlayerListManager:GetSetVisibleChangedEvent()).Event,
    function() -- Line: 143; upvalues: PlayerListManager (val)
        return PlayerListManager:GetSetVisible()
    end
)

ChromeUtils.setCoreGuiAvailability(
    Service:register({
        id = "leaderboard",
        label = "CoreScripts.TopBar.Leaderboard",
        sideSheetPlacement = SideSheetPlacement.BelowFold,
        sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
        activated = function(a1)
            -- Line: 152
            -- upvalues: isInExperienceUIVREnabled (val), VRService (val), RobloxGui (val), PlayerListManager (val)
            -- upvalues: isSpatial (val), InExperienceUIVRIXP (val), ChromeIntegrationUtils (val)
            if not isInExperienceUIVREnabled and VRService.VREnabled then
                require(RobloxGui.Modules.InGameMenu).openPlayersPage()
                return
            end

            if PlayerListManager:GetSetVisible() then
                PlayerListManager:SetVisibility(not (PlayerListManager:GetSetVisible()))
                return
            end

            if isInExperienceUIVREnabled and isSpatial() and not InExperienceUIVRIXP:isMovePanelToCenter() then
                PlayerListManager:SetVisibility(not (PlayerListManager:GetSetVisible()))
                return
            end

            ChromeIntegrationUtils.dismissRobloxMenuAndRun(function()
                -- Line: 163
                -- upvalues: PlayerListManager (upval)
                PlayerListManager:SetVisibility(not (PlayerListManager:GetSetVisible()))
            end)
        end,
        isActivated = u463,
        components = {
            Icon = function(a1) -- Line: 172; upvalues: CommonIcon (val), u463 (val)
                return CommonIcon("icons/controls/leaderboardOff", "icons/controls/leaderboardOn", u463)
            end,
        },
    }),
    Enum.CoreGuiType.PlayerList
)

local u612 = MappedSignal.new(
    EmotesMenuMaster.EmotesMenuToggled.Event,
    function() -- Line: 179; upvalues: EmotesMenuMaster (val)
        return EmotesMenuMaster:isOpen()
    end
)
local u635 = Service:register({
    id = "emotes",
    label = "CoreScripts.TopBar.Emotes",
    sideSheetPlacement = SideSheetPlacement.BelowFold,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
    activated = function(a1)
        -- Line: 187
        -- upvalues: EmotesMenuMaster (val), isInExperienceUIVREnabled (val), isSpatial (val), InExperienceUIVRIXP (val)
        -- upvalues: ChromeIntegrationUtils (val)
        if EmotesMenuMaster:isOpen() then
            EmotesMenuMaster:close()
            return
        end

        if isInExperienceUIVREnabled and isSpatial() and not InExperienceUIVRIXP:isMovePanelToCenter() then
            EmotesMenuMaster:open()
            return
        end

        ChromeIntegrationUtils.dismissRobloxMenuAndRun(function() -- Line: 194; upvalues: EmotesMenuMaster (upval)
            EmotesMenuMaster:open()
        end)
    end,
    isActivated = u612,
    components = {
        Icon = function(a1) -- Line: 202; upvalues: CommonIcon (val), u612 (val)
            return CommonIcon("icons/controls/emoteOff", "icons/controls/emoteOn", u612)
        end,
    },
})
local u636 = false
local MenuIsVisible = EmotesMenuMaster.MenuIsVisible

function updateEmoteAvailability() -- Line: 211; upvalues: u636 (ref), MenuIsVisible (ref), u635 (val)
    if u636 and MenuIsVisible then
        u635.availability:available()
        return
    end

    u635.availability:unavailable()
end

ChromeUtils.setCoreGuiAvailability(
    u635,
    Enum.CoreGuiType.EmotesMenu,
    function(a1) -- Line: 219; upvalues: u636 (ref)
        u636 = a1
        updateEmoteAvailability()
    end
)

EmotesMenuMaster.MenuVisibilityChanged.Event:Connect(function()
    -- Line: 224
    -- upvalues: MenuIsVisible (ref), EmotesMenuMaster (val)
    MenuIsVisible = EmotesMenuMaster.MenuIsVisible
    updateEmoteAvailability()
end)

local u681 = if FFlagEnableNewBackpack then
    nil
else
    MappedSignal.new(
        BackpackScript.StateChanged.Event,
        function() -- Line: 230; upvalues: BackpackScript (val)
            return BackpackScript.IsOpen
        end
    )

if not FFlagEnableNewBackpack then
    v1 = u681
else
    local u699 = Signal.new()
    Features.onVisibilityChanged(
        Features.FeatureName.Backpack,
        function() -- Line: 238; upvalues: u699 (val)
            u699:fire()
            return nil
        end
    )

    v1 = MappedSignal.new(
        u699,
        function() -- Line: 242; upvalues: Features (val)
            return Features.getVisibility(Features.FeatureName.Backpack)
        end
    )
end

if isSideSheetEnabled and FFlagEnableConsoleExpControls then
    v1:connect(function(a1) -- Line: 251; upvalues: Service (val)
        Service:setHideShortcutBar("Backpack", a1)
    end)
end

ChromeUtils.setCoreGuiAvailability(
    Service:register({
        id = "backpack",
        label = "CoreScripts.TopBar.Inventory",
        sideSheetPlacement = SideSheetPlacement.BelowFold,
        sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
        activated = function(a1)
            -- Line: 261
            -- upvalues: FFlagEnableNewBackpack (val), Features (val), isInExperienceUIVREnabled (val), isSpatial (val)
            -- upvalues: InExperienceUIVRIXP (val), ChromeIntegrationUtils (val), BackpackScript (val)
            if FFlagEnableNewBackpack then
                if Features.getVisibility(Features.FeatureName.Backpack) then
                    Features.toggleVisibility(Features.FeatureName.Backpack)
                    return
                end

                if isInExperienceUIVREnabled
                    and isSpatial()
                    and not InExperienceUIVRIXP:isMovePanelToCenter() then
                    Features.toggleVisibility(Features.FeatureName.Backpack)
                    return
                end

                ChromeIntegrationUtils.dismissRobloxMenuAndRun(function() -- Line: 269; upvalues: Features (upval)
                    Features.toggleVisibility(Features.FeatureName.Backpack)
                end)

                return
            end

            if BackpackScript.IsOpen then
                BackpackScript:OpenClose()
                return
            end

            if isInExperienceUIVREnabled and isSpatial() and not InExperienceUIVRIXP:isMovePanelToCenter() then
                BackpackScript:OpenClose()
                return
            end

            ChromeIntegrationUtils.dismissRobloxMenuAndRun(function() -- Line: 281; upvalues: BackpackScript (upval)
                BackpackScript:OpenClose()
            end)
        end,
        isActivated = v1,
        components = {
            Icon = function(a1) -- Line: 290; upvalues: CommonIcon (val), u681 (val)
                return CommonIcon("icons/menu/inventoryOff", "icons/menu/inventoryOn", u681)
            end,
        },
    }),
    Enum.CoreGuiType.Backpack
)

local u864 = Service:register({
    id = "respawn",
    label = "CoreScripts.InGameMenu.QuickActions.Respawn",
    sideSheetPlacement = SideSheetPlacement.BelowFold,
    sideSheetOpenBehavior = if not FFlagKeepSideSheetOpenBesideMenu then nil else SideSheetOpenBehavior.CloseSheet,
    activated = function(a1) -- Line: 302; upvalues: RespawnUtils (val)
        RespawnUtils.respawnPage()
    end,
    isActivated = RespawnUtils.respawnPageOpenSignal,
    components = {
        Icon = function(a1) -- Line: 307; upvalues: CommonIcon (val)
            return CommonIcon("icons/actions/respawn")
        end,
    },
})

function updateRespawn(a1) -- Line: 313; upvalues: u864 (val)
    if a1 then
        u864.availability:available()
        return
    end

    u864.availability:unavailable()
end

task.defer(function() -- Line: 321; upvalues: RobloxGui (val)
    local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)
    SettingsHub.RespawnBehaviourChangedEvent.Event:connect(updateRespawn)
    updateRespawn(SettingsHub:GetRespawnBehaviour())
end)

local u877 = Service:currentSubMenu()
local u887 = MappedSignal.new(
    u877:signal(),
    function() -- Line: 328; upvalues: u877 (val)
        return u877:get() == "nine_dot"
    end
)

if (Service:orderAlignment():get()) == Enum.HorizontalAlignment.Right then
    u887:connect(function(a1) -- Line: 333; upvalues: PlayerListManager (val)
        PlayerListManager:SetMinimized(a1)
    end)
end

function HamburgerButton(a1)
    -- Line: 338
    -- upvalues: useStyle (val), React (val), RunService (val), FFlagOfferNineDotActivityIndicator (val)
    -- upvalues: FFlagChromeNineDotActivityIndicator (val), FFlagEnableAnyFreeTrialToolTip (val)
    -- upvalues: usePublishShopAvailability (val), useInExperienceOfferExposure (val), u290 (ref), u300 (ref)
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val), u887 (val)
    -- upvalues: useMappedSignal (val), u409 (val), CommonFtuxTooltip (val), u354 (val), GetFFlagIsSquadEnabled (val)
    -- upvalues: GetFStringConnectTooltipLocalStorageKey (val), GetFIntRobloxConnectFtuxShowDelayMs (val)
    -- upvalues: GetFIntRobloxConnectFtuxDismissDelayMs (val), useAppPolicy (val), FFlagExperienceAgeRatingBadge (val)
    -- upvalues: MenuIconContext (val), isSideSheetEnabled (val), SelectionCursorProvider (val), MenuIcon (val)
    -- upvalues: ImageSetLabel (val), Images (val), SelfieView (val), Service (val), SELFIE_VIEW_ID (val), u245 (val)
    -- upvalues: AvatarSwitcherFtuxTooltip (val), FFlagEnableInExperienceShop (val), u313 (ref), MenuOfferTooltip (val)
    -- upvalues: FreeTrialToolTipChrome (ref), openInExperienceShopWindow (ref)
    local ICON_SIZE, MEDIUM_ICON_SIZE
    local toggleTransition = a1.toggleTransition
    local u3 = useStyle()
    local v1 = React.useRef(nil)

    if not RunService:IsStudio()
        or FFlagOfferNineDotActivityIndicator
        or FFlagChromeNineDotActivityIndicator
        or FFlagEnableAnyFreeTrialToolTip then
        usePublishShopAvailability()
    end

    if not RunService:IsStudio() or FFlagOfferNineDotActivityIndicator then
        useInExperienceOfferExposure()
    end

    if FFlagOfferNineDotActivityIndicator then
        u290()
    end

    if FFlagChromeNineDotActivityIndicator then
        u300()
    end

    if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        ICON_SIZE = Constants.ICON_SIZE
        MEDIUM_ICON_SIZE = Constants.MEDIUM_ICON_SIZE
    else
        local v2 = UnibarStyle.use()
        ICON_SIZE = v2.ICON_SIZE
        MEDIUM_ICON_SIZE = v2.MEDIUM_ICON_SIZE
    end

    local v3 = u887 and useMappedSignal(u887) or false
    local v4 = if not u409 then
        nil
    else
        CommonFtuxTooltip({
            id = "CONNECT_TOOLTIP",
            priority = u354,
            isIconVisible = a1.visible,
            headerKey = if not GetFFlagIsSquadEnabled() then
                "CoreScripts.FTUX.Heading.CheckOutRobloxConnect"
            else
                "CoreScripts.FTUX.Heading.CheckOutRobloxParty",
            bodyKey = if not GetFFlagIsSquadEnabled() then
                "CoreScripts.FTUX.Label.ChatWithYourFriendsAnytime"
            else
                "CoreScripts.FTUX.Label.PartyWithYourFriendsAnytime",
            localStorageKey = GetFStringConnectTooltipLocalStorageKey(),
            showDelay = GetFIntRobloxConnectFtuxShowDelayMs(),
            dismissDelay = GetFIntRobloxConnectFtuxDismissDelayMs(),
        })
    local v5 = useAppPolicy(function(a1) -- Line: 413
        return a1.getShowGameAgeRating()
    end)
    local replacesAgeRating = false

    if FFlagExperienceAgeRatingBadge then
        replacesAgeRating = React.useContext(MenuIconContext).replacesAgeRating
    end

    local createElement = React.createElement
    local v6 = {BorderSizePixel = 0, Size = UDim2.new(0, ICON_SIZE, 0, ICON_SIZE)}
    v6.ref = if not RunService:IsStudio() then
        v1
    else
        if not FFlagEnableAnyFreeTrialToolTip then nil else v1
    v6.BackgroundColor3 = u3.Theme.BackgroundOnHover.Color
    v6.BackgroundTransparency = toggleTransition:map(function(a1) -- Line: 426; upvalues: u3 (val)
        return 1 - (1 - u3.Theme.BackgroundOnHover.Transparency) * a1
    end)
    local v7 = {}
    local v8 = React.createElement(
        "UICorner",
        {Name = "Corner", CornerRadius = UDim.new(1, 0)}
    )
    local v9 = if not isSideSheetEnabled then
        nil
    else
        React.createElement(
            SelectionCursorProvider,
            {},
            {
                Icon = React.createElement(
                    MenuIcon,
                    {showBadgeOver12 = v5 and not replacesAgeRating}
                ),
            }
        )
    local v10 = if isSideSheetEnabled then
        nil
    else
        React.createElement(
            ImageSetLabel,
            {
                Name = "Overflow",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Image = Images["icons/common/hamburgermenu"],
                Size = toggleTransition:map(function(a1) -- Line: 448; upvalues: ICON_SIZE (ref)
                    local v1 = 1 - a1
                    return UDim2.new(0, ICON_SIZE * v1, 0, ICON_SIZE * v1)
                end),
                ImageColor3 = u3.Theme.IconEmphasis.Color,
                ImageTransparency = toggleTransition:map(function(a1) -- Line: 454; upvalues: u3 (val)
                    return a1 * u3.Theme.IconEmphasis.Transparency
                end),
            }
        )
    local v11 = if isSideSheetEnabled then
        nil
    else
        React.createElement(
            ImageSetLabel,
            {
                Name = "Close",
                BackgroundTransparency = 1,
                AnchorPoint = Vector2.new(0.5, 0.5),
                Position = UDim2.new(0.5, 0, 0.5, 0),
                Image = Images["icons/navigation/close"],
                Size = toggleTransition:map(function(a1) -- Line: 466; upvalues: MEDIUM_ICON_SIZE (ref)
                    return UDim2.new(0, MEDIUM_ICON_SIZE * a1, 0, MEDIUM_ICON_SIZE * a1)
                end),
                ImageColor3 = u3.Theme.IconEmphasis.Color,
                ImageTransparency = toggleTransition:map(function(a1) -- Line: 471; upvalues: u3 (val)
                    return (1 - a1) * u3.Theme.IconEmphasis.Transparency
                end),
            }
        )
    local v12 = if not SelfieView.useCameraOn()
        or Service:isWindowOpen(SELFIE_VIEW_ID) or v3 then
        nil
    else
        React.createElement(
            SelfieView.CameraStatusDot,
            {Name = "CameraStatusDot", ZIndex = 2, Position = UDim2.new(1, -4, 1, -7)}
        )
    local v13 = if not u245 then
        nil
    else
        React.createElement(
            AvatarSwitcherFtuxTooltip,
            {visible = a1.visible}
        )
    local v14 = if not FFlagEnableInExperienceShop then
        nil
    else
        React.createElement(
            u313,
            {visible = a1.visible}
        )
    local v15 = if RunService:IsStudio() then
        nil
    else
        React.createElement(
            MenuOfferTooltip,
            {anchorRef = v1, visible = a1.visible}
        )
    local v16 = if not FFlagEnableAnyFreeTrialToolTip then
        nil
    else
        React.createElement(
            FreeTrialToolTipChrome,
            {anchorRef = v1, visible = a1.visible, onOpenShop = openInExperienceShopWindow}
        )
    v7[1] = v8
    v7[2] = v9
    v7[3] = v10
    v7[4] = v11
    v7[5] = v12
    v7[6] = v4
    v7[7] = v13
    v7[8] = v14
    v7[9] = v15
    v7[10] = v16

    return (createElement("Frame", v6, v7))
end

return (Service:register({
    id = "nine_dot",
    initialAvailability = Service.AvailabilitySignal.Pinned,
    label = if not isSideSheetEnabled then "CoreScripts.TopBar.MoreMenu" else "CoreScripts.TopBar.RobloxMenu",
    sideSheetPlacement = SideSheetPlacement.None,
    hotkeyCodes = if not isSideSheetEnabled then nil else {Enum.KeyCode.Escape},
    isActivated = u887,
    components = {
        Icon = function(a1) -- Line: 520; upvalues: React (val)
            return React.createElement(HamburgerButton, a1)
        end,
    },
}))