-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.ComponentsV2.TopBarApp
-- Decompile time: 24.82 ms

game:GetService("CoreGui")

local CorePackages = game:GetService("CorePackages")
local VRService = game:GetService("VRService")
local Parent = script.Parent.Parent
local Parent_2 = Parent.Parent
local Components = Parent.Components
local Presentation = Components.Presentation
local Chrome = Parent.Parent.Chrome
local Constants = require(Parent.Constants)
local ExperienceAgeRatingPolicy = require(Parent.ExperienceAgeRatingPolicy)
local ExperienceAgeRatingBadge = require(CorePackages.Workspace.Packages.InExperienceTopBar.ExperienceAgeRatingBadge)
local InExperienceCloudPlay = CorePackages.Workspace.Packages.InExperienceCloudPlay
local FFlagEnableRestyleTopBar = require(InExperienceCloudPlay.FFlagEnableRestyleTopBar)
local RestyleTimer = if not FFlagEnableRestyleTopBar then nil else require(Presentation.RestyleTimer)
local FFlagExperienceAgeRatingBadge = require(CorePackages.Workspace.Packages.InExperienceTopBar).Flags.FFlagExperienceAgeRatingBadge
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local Foundation = require(CorePackages.Packages.Foundation)
local Display = require(CorePackages.Workspace.Packages.Display)
local React = require(CorePackages.Packages.React)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local SignalsReact = require(CorePackages.Packages.SignalsReact)

require(CorePackages.Workspace.Packages.Songbird)

local SwitchServer = require(CorePackages.Workspace.Packages.SwitchServer)
local Traversal = CoreScriptsRoactCommon.Traversal
local UIBlox = require(CorePackages.Packages.UIBlox)
local UniversalAppPolicy = require(CorePackages.Workspace.Packages.UniversalAppPolicy)
local FFlagAddMenuNavigationToggleDialog = SharedFlags.FFlagAddMenuNavigationToggleDialog
local FFlagGamepadNavigationDialogABTest = require(Parent.Flags.FFlagGamepadNavigationDialogABTest)
local FFlagEnablePlaytestModeUnibar = SharedFlags.FFlagEnablePlaytestModeUnibar
local FFlagUseUIOverlayForCloudPlay = SharedFlags.FFlagUseUIOverlayForCloudPlay
local FFlagEnableTeamTestLua = SharedFlags.FFlagEnableTeamTestLua
local FFlagAddTraversalBackButton = Traversal.Flags.FFlagAddTraversalBackButton
local GetFFlagEnableCrossExpVoice = SharedFlags.GetFFlagEnableCrossExpVoice
local GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice = SharedFlags.GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local InExperienceShop = require(CorePackages.Workspace.Packages.InExperienceShop)
local FFlagEnableInExperienceShop = SharedFlags.FFlagEnableInExperienceShop
local u144 = InExperienceShop.FFlagEnableExperienceShopGlobalIcon and FFlagEnableInExperienceShop
local FFlagCenterInExperienceShopWindow = InExperienceShop.FFlagCenterInExperienceShopWindow
local FFlagExperienceShopNewIconography = InExperienceShop.FFlagExperienceShopNewIconography
local FFlagShowSwitchServerButton = SharedFlags.FFlagShowSwitchServerButton
local isPioneerLaunch = (require(CorePackages.Workspace.Packages.PioneerUtils)).isPioneerLaunch
local u157 = isSideSheetEnabled

if u157 then
    u157 = FFlagShowSwitchServerButton

    if not u157 then
        u157 = isPioneerLaunch()
    end
end

local ShopGlobalIcon = InExperienceShop.ShopGlobalIcon
local FFlagEnableFreeTrialTopBarChip = InExperienceShop.FFlagEnableFreeTrialTopBarChip
local FreeTrialChipHost = require(Presentation.FreeTrialChipHost)
local FFlagTopBarShopIconV2 = require(Parent.Flags.FFlagTopBarShopIconV2)
local u178 = nil

if FFlagTopBarShopIconV2 then
    u178 = require(Components.Presentation.ShopIcon)
end

local View = Foundation.View
local SelectionCursorProvider = UIBlox.App.SelectionImage.SelectionCursorProvider
local GamepadConnector = require(Components.GamepadConnector)
local GamepadNavigationDialog = require(Presentation.GamepadNavigationDialog)
local HealthBar = CoreGuiCommon.Components.HealthBar
local MenuIcon = require(Parent.ComponentsV2.MenuIcon)
local MenuIconContext = require(Components.MenuIconContext)
local MenuNavigationToggleDialog = require(Presentation.GamepadMenu.MenuNavigationToggleDialog)
local TraversalBackButton = require(Components.TraversalBackButton)
local PlaytestModeTooltip = require(Presentation.PlaytestModeTooltip)
local VRBottomUnibar = if not isInExperienceUIVREnabled then
    require(Parent_2.VR.VRBottomBar.VRBottomBar)
else
    require(Components.VRBottomUnibar)
local BuildExperience = require(CorePackages.Workspace.Packages.BuildExperience)
local BuildModeLaunch = require(CorePackages.Workspace.Packages.BuildExperiencePlaytestLaunch.BuildModeLaunch)
local BuildPillMenuPortalHost = BuildExperience.BuildPillMenuPortalHost
local UnpublishedPlaytestModeTooltip = BuildExperience.UnpublishedPlaytestModeTooltip
local Analytics = if not game:GetEngineFeature("InGameChromeSignalAPI") then
    nil
else
    require(Chrome.ChromeShared.Analytics)
local JoinVoiceBinder = if not game:GetEngineFeature("VoiceChatSupported") then
    nil
else
    if not GetFFlagFixSeamlessVoiceIntegrationWithPrivateVoice() then
        nil
    else
        require(Chrome.Integrations.JoinVoiceBinder)
local PartyMicBinder = require(Chrome.Integrations.Party.PartyMicBinder)
local Unibar = require(Chrome.ChromeShared.Unibar)
local default = require(Parent_2.VoiceChat.VoiceChatServiceManager).default
local VoiceStateContext = require(Parent_2.VoiceChat.VoiceStateContext)
local Service = if not u144 then nil else require(Chrome.Service)
local Constants_2 = if not u144 then nil else require(Chrome.ChromeShared.Unibar.Constants)
local CommonIcon = if not u144 then nil else require(Chrome.Integrations.CommonIcon)
local useMappedSignal = if not u144 then
    nil
else
    require(CorePackages.Workspace.Packages.Chrome).Hooks.useMappedSignal
local u363 = if not u144 or not Service or not Constants_2 then
    nil
else
    require(Chrome.ChromeShared.Service.ChromeUtils).MappedSignal.new(
        Service:onIntegrationStatusChanged(),
        function() -- Line: 111; upvalues: Service (val), Constants_2 (val)
            return Service:isWindowOpen(Constants_2.IN_EXPERIENCE_SHOP_ID)
        end
    )
local toggleInExperienceShopWindow = if not u144 then
    nil
else
    require(Chrome.Integrations.InExperienceShop.ShopWindowLayout).toggleInExperienceShopWindow
local SwitchServerConfirmation = SwitchServer.SwitchServerConfirmation
local GetSwitchServerStore = SwitchServer.GetSwitchServerStore

local function getShopGlobalIconEnabled(a1) -- Line: 124; upvalues: u144 (val), InExperienceShop (val)
    if not u144 then
        return false
    end

    local GetShopGlobalIconStore = InExperienceShop.GetShopGlobalIconStore

    if GetShopGlobalIconStore then
        return (GetShopGlobalIconStore(a1).getEnabled(a1))
    end

    return false
end

local function getShopGlobalStatusIndicatorEnabled(a1) -- Line: 132; upvalues: u144 (val), InExperienceShop (val)
    if not u144 then
        return false
    end

    local GetShopGlobalIconStore = InExperienceShop.GetShopGlobalIconStore

    if GetShopGlobalIconStore then
        return (GetShopGlobalIconStore(a1).getStatusIndicatorEnabled(a1))
    end

    return false
end

local function handleShopGlobalIconActivated()
    -- Line: 140
    -- upvalues: u144 (val), FFlagCenterInExperienceShopWindow (val), toggleInExperienceShopWindow (val), Service (val)
    -- upvalues: Constants_2 (val)
    if not u144 then
        return
    end

    if FFlagCenterInExperienceShopWindow then
        if not toggleInExperienceShopWindow then
            return
        end

        toggleInExperienceShopWindow()

        return
    end

    if Service and Constants_2 then
        Service:toggleWindow(Constants_2.IN_EXPERIENCE_SHOP_ID)
    end
end

local function canShowAssistantBuild() -- Line: 155; upvalues: BuildModeLaunch (val), VRService (val)
    return BuildModeLaunch:hasBuildMode() and not VRService.VREnabled
end

local function getShouldEnableSwitchServer(a1) -- Line: 159; upvalues: u157 (val), GetSwitchServerStore (val)
    if not u157 then
        return false
    end

    if GetSwitchServerStore then
        return (GetSwitchServerStore(a1).shouldEnableSwitchServer(a1))
    end

    return false
end

local function getIsConfirmationOpen(a1) -- Line: 167; upvalues: u157 (val), GetSwitchServerStore (val)
    if not u157 then
        return false
    end

    if GetSwitchServerStore then
        return (GetSwitchServerStore(a1).isConfirmationOpen(a1))
    end

    return false
end

return function(a1)
    -- Line: 175
    -- upvalues: UniversalAppPolicy (val), SignalsReact (val), CoreGuiCommon (val), Display (val), u144 (val)
    -- upvalues: FFlagTopBarShopIconV2 (val), getShopGlobalIconEnabled (val), getShopGlobalStatusIndicatorEnabled (val)
    -- upvalues: handleShopGlobalIconActivated (val), React (val), InExperienceShop (val), useMappedSignal (val)
    -- upvalues: u363 (val), isSpatial (val), FFlagExperienceAgeRatingBadge (val), ExperienceAgeRatingPolicy (val)
    -- upvalues: GamepadConnector (val), VRService (val), Constants (val), u157 (val), getShouldEnableSwitchServer (val)
    -- upvalues: getIsConfirmationOpen (val), GetSwitchServerStore (val), View (val)
    -- upvalues: FFlagExperienceAgeRatingBadge (val), isSideSheetEnabled (val), SelectionCursorProvider (val)
    -- upvalues: MenuIcon (val), FFlagAddTraversalBackButton (val), TraversalBackButton (val), MenuIconContext (val)
    -- upvalues: Unibar (val), u178 (ref), ShopGlobalIcon (val), FFlagExperienceShopNewIconography (val)
    -- upvalues: CommonIcon (val), FFlagEnableRestyleTopBar (val), FFlagUseUIOverlayForCloudPlay (val)
    -- upvalues: RestyleTimer (val), FFlagAddMenuNavigationToggleDialog (val), MenuNavigationToggleDialog (val)
    -- upvalues: FFlagGamepadNavigationDialogABTest (val), GamepadNavigationDialog (val), SwitchServerConfirmation (val)
    -- upvalues: JoinVoiceBinder (val), GetFFlagEnableCrossExpVoice (val), PartyMicBinder (val), Analytics (val)
    -- upvalues: FFlagEnablePlaytestModeUnibar (val), PlaytestModeTooltip (val), FFlagEnableTeamTestLua (val)
    -- upvalues: UnpublishedPlaytestModeTooltip (val), ExperienceAgeRatingBadge (val), FFlagAppNavMyStatsTab (val)
    -- upvalues: BuildModeLaunch (val), BuildPillMenuPortalHost (val), HealthBar (val)
    -- upvalues: FFlagEnableFreeTrialTopBarChip (val), FreeTrialChipHost (val), VoiceStateContext (val)
    -- upvalues: VRBottomUnibar (val), default (val), isInExperienceUIVREnabled (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5
    local u4 = UniversalAppPolicy.useAppPolicy(function(a1) -- Line: 176
        return a1.getShowGameAgeRating()
    end)
    local u8 = SignalsReact.useSignalState(function(a1) -- Line: 180; upvalues: CoreGuiCommon (upval)
        return CoreGuiCommon.Stores.GetKeepOutAreasStore(a1)
    end)
    local v6 = SignalsReact.useSignalState(function(a1) -- Line: 183; upvalues: Display (upval)
        return Display.GetDisplayStore(a1).getUIScale(a1)
    end)
    local v7 = nil
    local v8 = nil
    local v9 = nil
    local v10 = nil

    if u144 and not FFlagTopBarShopIconV2 then
        v7 = SignalsReact.useSignalState(getShopGlobalIconEnabled)
        v8 = SignalsReact.useSignalState(getShopGlobalStatusIndicatorEnabled)
        v9 = handleShopGlobalIconActivated

        React.useEffect(
            function() -- Line: 195; upvalues: InExperienceShop (upval)
                local initShopGlobalIcon = InExperienceShop.initShopGlobalIcon
                    and InExperienceShop.initShopGlobalIcon()
                return initShopGlobalIcon
                    or function() -- Line: 197
                    end
            end,
            {}
        )

        v10 = (useMappedSignal or function() -- Line: 199
        end)(u363)
    end

    local v11 = React.useRef(nil)
    local v12 = isSpatial()
    local u56 = nil

    if FFlagExperienceAgeRatingBadge then
        v1, v2 = React.useState(v12)
        v12 = v1
        u56 = v2
    end

    v1 = ExperienceAgeRatingPolicy.isEligible(u4, true, true, v12)
    v2 = React.useRef(nil)
    local u75 = GamepadConnector:getShowTopBar()
    local v13, u82 = React.useBinding(u75:get())

    React.useEffect(
        function()
            -- Line: 215
            -- upvalues: isSpatial (upval), GamepadConnector (upval), VRService (upval)
            -- upvalues: FFlagExperienceAgeRatingBadge (upval), u56 (ref), u75 (val), u82 (val), u8 (val)
            if not isSpatial() then
                GamepadConnector:connectToTopbar()
            end

            local u14 = (VRService:GetPropertyChangedSignal("VREnabled")):Connect(function()
                -- Line: 219
                -- upvalues: FFlagExperienceAgeRatingBadge (upval), u56 (upval), isSpatial (upval)
                -- upvalues: GamepadConnector (upval)
                if FFlagExperienceAgeRatingBadge then
                    u56(isSpatial())
                end

                if isSpatial() then
                    GamepadConnector:disconnectFromTopbar()
                    return
                end

                GamepadConnector:connectToTopbar()
            end)
            local u19 = u75:connect(function() -- Line: 230; upvalues: u82 (upval), u75 (upval)
                u82(u75:get())
            end)

            return function() -- Line: 233; upvalues: u14 (val), GamepadConnector (upval), u8 (upval), u19 (val)
                if u14 then
                    u14:Disconnect()
                end

                GamepadConnector:disconnectFromTopbar()

                if u8 then
                    u8.cleanup()
                end

                u19:disconnect()
            end
        end,
        {}
    )

    local v14 = {u8}
    local v15 = React.useCallback(
        function(a1) -- Line: 245; upvalues: u8 (val), Constants (upval); types: a1: userdata
            u8.setKeepOutArea(Constants.TopBarKeepOutAreaId, a1.AbsolutePosition, a1.AbsoluteSize)
        end,
        v14
    )
    local v16 = Constants.ScreenSideOffset * v6
    v14 = Constants.TopBarHeight * v6
    local v17 = Constants.TopBarButtonHeight * v6
    local v18 = Constants.TopBarTopMargin * v6
    local v19 = nil
    local v20 = nil
    local setConfirmationOpen = nil

    if u157 then
        v19 = SignalsReact.useSignalState(getShouldEnableSwitchServer)
        v20 = SignalsReact.useSignalState(getIsConfirmationOpen)
        setConfirmationOpen = GetSwitchServerStore(false).setConfirmationOpen
    end

    local createElement = React.createElement
    local v21 = {tag = "anchor-top-left auto-x row gap-small", Size = UDim2.fromOffset(0, v17)}
    v21.onAbsoluteSizeChanged = if not FFlagExperienceAgeRatingBadge then v15 else nil
    v21.onAbsolutePositionChanged = if not FFlagExperienceAgeRatingBadge then v15 else nil
    v21.Position = if not FFlagExperienceAgeRatingBadge then UDim2.new(0, v16, 0, v18) else nil
    v21.Visible = v13
    local v22 = {
        MenuIcon = if isSideSheetEnabled then
            nil
        else
            React.createElement(
                SelectionCursorProvider,
                {},
                {
                    Icon = React.createElement(
                        MenuIcon,
                        {
                            buttonSize = if not FFlagExperienceAgeRatingBadge then nil else v17,
                            showBadgeOver12 = u4 and not v1,
                            menuIconRef = v2,
                            unibarMenuRef = v11,
                        }
                    ),
                }
            ),
        TraversalBackButton = if not FFlagAddTraversalBackButton then nil else React.createElement(TraversalBackButton),
    }
    local v23 = {value = {menuIconRef = v2, replacesAgeRating = v1}}
    v22.UnibarFrame = React.createElement(
        MenuIconContext.Provider,
        v23,
        {
            React.createElement(
                Unibar,
                {
                    layoutOrder = 2,
                    onMinWidthChanged = function() -- Line: 287
                    end,
                    onAreaChanged = function() -- Line: 288
                    end,
                    menuRef = v11,
                }
            ),
        }
    )
    v22.ShopIcon = if not FFlagTopBarShopIconV2 or not u144 then
        nil
    else
        React.createElement(
            u178,
            {layoutOrder = 3, buttonSize = v17}
        )

    if FFlagTopBarShopIconV2 or not u144 or not v7 or ShopGlobalIcon == nil then
        v3 = nil
    else
        local createElement_7 = React.createElement
        v23 = {
            layoutOrder = 3,
            buttonSize = v17,
            showStatusIndicator = v8,
            onActivated = v9,
            isActive = v10,
        }
        v23.icon = if FFlagExperienceShopNewIconography then
            nil
        else
            if not CommonIcon then
                nil
            else
                if not u363 then nil else CommonIcon("BuildingStore", nil, u363)
        v3 = createElement_7(ShopGlobalIcon, v23)
    end

    v22.ShopGlobalIcon = v3
    v22.RestyleTimer = if not FFlagEnableRestyleTopBar or not FFlagUseUIOverlayForCloudPlay then
        nil
    else
        React.createElement(
            RestyleTimer,
            {layoutOrder = 4, buttonSize = v17, showTopBar = u75}
        )
    local v24 = createElement(View, v21, v22)
    local createElement_9 = React.createElement
    v22 = {IgnoreGuiInset = true, DisplayOrder = 6, ZIndexBehavior = Enum.ZIndexBehavior.Sibling}
    v3 = {}
    local createElement_10 = React.createElement
    local v25 = {
        MenuNavigationToggleDialog = if not FFlagAddMenuNavigationToggleDialog then
            nil
        else
            React.createElement(
                MenuNavigationToggleDialog,
                {Position = UDim2.fromScale(0.5, 0.1), GamepadConnector = GamepadConnector}
            ),
        GamepadNavigationDialog = if not FFlagGamepadNavigationDialogABTest then
            nil
        else
            React.createElement(GamepadNavigationDialog),
    }
    v25.SwitchServerConfirmation = if not v19 or not v20 then
        nil
    else
        React.createElement(
            SwitchServerConfirmation,
            {setSwitchServerConfirmationOpen = setConfirmationOpen}
        )
    v3.Popups = createElement_10(
        View,
        {tag = "size-full"},
        v25
    )
    v3.Binders = React.createElement(
        React.Fragment,
        {},
        {
            JoinVoiceBinder = if not JoinVoiceBinder then nil else React.createElement(JoinVoiceBinder),
            PartyMicBinder = if not GetFFlagEnableCrossExpVoice() then nil else React.createElement(PartyMicBinder),
            ChromeAnalytics = if not Analytics then nil else React.createElement(Analytics),
        }
    )
    v3.PlaytestTooltip = if not FFlagEnablePlaytestModeUnibar then
        nil
    else
        React.createElement(
            PlaytestModeTooltip,
            {anchorRef = v11}
        )
    v3.UnpublishedPlaytestTooltip = if not FFlagEnableTeamTestLua then
        nil
    else
        React.createElement(
            UnpublishedPlaytestModeTooltip,
            {anchorRef = v11, isVisible = v13}
        )
    local createElement_16 = React.createElement
    local v26 = {Size = UDim2.new(1, 0, 0, v14)}
    v25 = {}

    if not FFlagExperienceAgeRatingBadge then
        v4 = v24
    else
        v4 = React.createElement(
            View,
            {
                tag = "row align-y-center gap-small auto-x",
                Size = UDim2.fromOffset(0, v17),
                Position = UDim2.new(0, v16, 0, v18),
                onAbsoluteSizeChanged = v15,
                onAbsolutePositionChanged = v15,
            },
            {
                Controls = v24,
                AgeRating = if not v1 then
                    nil
                else
                    React.createElement(
                        ExperienceAgeRatingBadge,
                        {layoutOrder = 1, universeId = tostring(game.GameId)}
                    ),
            }
        )
    end

    v25.TopLeftFrame = v4
    local createElement_19 = React.createElement
    local v27 = {
        tag = "anchor-top-right auto-x",
        Size = UDim2.fromOffset(0, v17),
        Position = UDim2.new(1, -v16, 0, v18),
    }
    local v28 = {}

    if not FFlagAppNavMyStatsTab then
        v5 = nil
    else
        local v29 = BuildModeLaunch:hasBuildMode() and not VRService.VREnabled
        v5 = if not v29 then nil else React.createElement(BuildPillMenuPortalHost)
    end

    v28.BuildPillMenu = v5
    v28.HealthBar = React.createElement(HealthBar)
    v25.TopRightFrame = createElement_19(View, v27, v28)
    v25.FreeTrialChipHost = if not FFlagEnableFreeTrialTopBarChip then
        nil
    else
        React.createElement(
            FreeTrialChipHost,
            {
                position = UDim2.new(1, -v16, 0, v18),
                size = UDim2.new(0.5, -v16, 0, v17),
                visible = v13,
            }
        )
    v3.TopBarFrame = createElement_16(View, v26, v25)
    v3.VRBottomBar = if not VRService.VREnabled then
        nil
    else
        React.createElement(
            VoiceStateContext.Provider,
            {},
            {
                VRBottomBar = VoiceStateContext.withVoiceState(function(a1)
                    -- Line: 409
                    -- upvalues: React (upval), VRBottomUnibar (upval), default (upval)
                    -- upvalues: isInExperienceUIVREnabled (upval), u4 (val)
                    return React.createElement(
                        VRBottomUnibar,
                        {
                            voiceChatServiceManager = default,
                            voiceEnabled = a1.voiceEnabled,
                            voiceState = a1.voiceState,
                            showBadgeOver12 = if not isInExperienceUIVREnabled then nil else u4,
                        }
                    )
                end),
            }
        )

    return (createElement_9("ScreenGui", v22, v3))
end