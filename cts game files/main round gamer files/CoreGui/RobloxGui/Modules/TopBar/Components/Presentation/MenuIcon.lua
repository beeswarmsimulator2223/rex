-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.MenuIcon
-- Decompile time: 33.08 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local VRService = game:GetService("VRService")
local GamepadService = game:GetService("GamepadService")
local ContextActionService = game:GetService("ContextActionService")
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagReduceTopBarInsetsWhileHidden = SharedFlags.FFlagReduceTopBarInsetsWhileHidden
local FFlagShowUnibarOnVirtualCursor = SharedFlags.FFlagShowUnibarOnVirtualCursor
local FFlagAddUILessMode = SharedFlags.FFlagAddUILessMode
local FIntAddUILessModeVariant = SharedFlags.FIntAddUILessModeVariant

require(CorePackages.Packages.Signals)

local Display = require(CorePackages.Workspace.Packages.Display)
local Roact = require(CorePackages.Packages.Roact)
local React = require(CorePackages.Packages.React)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local RobloxGui = CoreGui:WaitForChild("RobloxGui")
local Chrome = RobloxGui.Modules.Chrome
local FocusUtils = require(CorePackages.Workspace.Packages.Chrome).FocusUtils
local Enabled = require(CorePackages.Workspace.Packages.Chrome).Enabled
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local Service = if not Enabled() then
    nil
else
    if FFlagEnableConsoleExpControls then
        require(Chrome.Service)
    else
        if not isInExperienceUIVREnabled then nil else require(Chrome.Service)
local Constants = if not Enabled() then
    nil
else
    if not FFlagEnableConsoleExpControls then
        nil
    else
        require(Chrome.ChromeShared.Unibar.Constants)

require(RobloxGui.Modules.TenFootInterface)

local isNewInGameMenuEnabled = require(RobloxGui.Modules.isNewInGameMenuEnabled)
local InGameMenuConstants = require(RobloxGui.Modules.InGameMenuConstants)

require(RobloxGui.Modules.PlayerList.PlayerListManager)

local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local BadgeOver12 = require(script.Parent.BadgeOver12)
local Stores = require(CorePackages.Workspace.Packages.CoreGuiCommon).Stores
local Signals = require(CorePackages.Packages.Signals)
local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local createEffect = Signals.createEffect
local VRHub = require(CorePackages.Workspace.Packages.VrCommon).VRHub
local isSubjectToDesktopPolicies = SharedFlags.isSubjectToDesktopPolicies
local ExternalEventConnection = require(CorePackages.Workspace.Packages.RoactUtils).ExternalEventConnection
local CoreGuiCommon = require(CorePackages.Workspace.Packages.CoreGuiCommon)
local FFlagTopBarSignalizeKeepOutAreas = CoreGuiCommon.Flags.FFlagTopBarSignalizeKeepOutAreas
local u211 = game:DefineFastFlag("EnableReferralRewardTooltip", false)
local FFlagTopBarSignalizeMenuOpen = CoreGuiCommon.Flags.FFlagTopBarSignalizeMenuOpen
local FFlagTopBarDeprecateDisplayOptionsRodux = require(script.Parent.Parent.Parent.Flags.FFlagTopBarDeprecateDisplayOptionsRodux)
local Parent = script.Parent.Parent
local Actions = Parent.Parent.Actions
local Constants_2 = require(Parent.Parent.Constants)
local SetGamepadMenuOpen = require(Actions.SetGamepadMenuOpen)
local SetKeepOutArea = require(Actions.SetKeepOutArea)
local menuIconHoveredSignal = require(script.Parent.menuIconHoveredSignal)
local GamepadConnector = if not FFlagEnableConsoleExpControls then
    require(script.Parent.Parent.GamepadConnector)
else
    if not Enabled() then nil else require(script.Parent.Parent.GamepadConnector)
local u266 = nil

if isNewInGameMenuEnabled() then
    u266 = require(RobloxGui.Modules.InGameMenuInit)
end

local isNewTiltIconEnabled = require(RobloxGui.Modules.isNewTiltIconEnabled)
local TooltipCallout = nil
local isSpatial = nil
local Panel3DInSpatialUI = nil
local PanelType = nil
local SPATIAL_TOOLTIP_SPACING = nil
local u318 = nil

if isInExperienceUIVREnabled then
    isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
    TooltipCallout = UIBlox.App.Dialog.TooltipCallout
    local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
    local UIManager = VrSpatialUi.UIManager
    Panel3DInSpatialUI = VrSpatialUi.Panel3DInSpatialUI
    PanelType = VrSpatialUi.Constants.PanelType
    SPATIAL_TOOLTIP_SPACING = VrSpatialUi.Constants.SPATIAL_TOOLTIP_SPACING

    function u318()
        -- Line: 88
        -- upvalues: isInExperienceUIVREnabled (val), isSpatial (ref), Service (val), UIManager (ref)
        if isInExperienceUIVREnabled and isSpatial() then
            local v1 = Service:showTopBar()
            local v2 = UIManager.getInstance():isBottomBarInteractionOnAnimationSupported()

            return not v1 and not v2
        end

        return false
    end
end

local IconButton = require(script.Parent.IconButton)
local withReferralRewardTooltipInfo = require(script.Parent.withReferralRewardTooltipInfo)
local v1 = Roact.PureComponent:extend("MenuIcon")
local u354 = Enabled()
local u356 = if not u354 then 0.4 else 0.65
local u357 = {Enum.KeyCode.Escape}
local strictInterface = t.strictInterface
local v2 = {layoutOrder = t.integer}
v2.setGamepadMenuOpen = if not FFlagTopBarDeprecateDisplayOptionsRodux then t.callback else nil
v2.iconScale = if not FFlagTopBarSignalizeMenuOpen then t.optional(t.number) else nil
v2.onAreaChanged = t.optional(t.callback)
v2.showBadgeOver12 = t.optional(t.boolean)
v2.menuIconRef = if not Enabled() then
    nil
else
    if not FFlagEnableConsoleExpControls then nil else t.optional(t.any)
v2.unibarMenuRef = if not Enabled() then
    nil
else
    if not FFlagEnableConsoleExpControls then nil else t.optional(t.any)
v2.referralRewardTooltipText = t.optional(t.string)
v1.validateProps = strictInterface(v2)

function v1.init(a1)
    -- Line: 123
    -- upvalues: u354 (val), Signals (val), Display (val), FFlagTopBarSignalizeMenuOpen (val), SettingsShowSignal (val)
    -- upvalues: Enabled (val), isInExperienceUIVREnabled (val), u318 (ref), RobloxGui (val), FFlagAddUILessMode (val)
    -- upvalues: InGameMenuConstants (val), VRService (val), VRHub (val), GamepadService (val), u266 (ref)
    -- upvalues: isNewInGameMenuEnabled (val), menuIconHoveredSignal (val), u356 (val), isSubjectToDesktopPolicies (val)
    -- upvalues: FFlagEnableConsoleExpControls (val), FFlagShowUnibarOnVirtualCursor (val), Constants (val)
    -- upvalues: Service (val), FocusUtils (val), GuiService (val), ContextActionService (val), GamepadConnector (val)
    -- upvalues: Roact (val), FFlagReduceTopBarInsetsWhileHidden (val), Constants_2 (val)
    -- upvalues: FIntAddUILessModeVariant (val), Stores (val), createEffect (val)
    local v1
    local v2 = {
        vrShowMenuIcon = false,
        showTooltip = false,
        isHovering = false,
        enableFlashingDot = false,
        clickLatched = if not u354 then nil else false,
    }

    a1:setState(v2)

    a1.disposeUiScaleEffect = Signals.createEffect(function(a1_2) -- Line: 131; upvalues: Display (upval), a1 (val)
        a1:setState({UiScale = (Display.GetDisplayStore(a1_2)).getUIScale(a1_2)})
    end)

    if FFlagTopBarSignalizeMenuOpen then
        SettingsShowSignal:connect(function(a1_2) -- Line: 140; upvalues: a1 (val)
            a1:setState({tiltMenuOpen = a1_2})
        end)
    end

    if not Enabled() then
        task.spawn(function() -- Line: 149; upvalues: a1 (val)
            a1:setState({enableFlashingDot = true})
        end)
    end

    function a1.menuIconActivated()
        -- Line: 156
        -- upvalues: a1 (val), u354 (upval), isInExperienceUIVREnabled (upval), u318 (upval), RobloxGui (upval)
        -- upvalues: FFlagAddUILessMode (upval), InGameMenuConstants (upval), VRService (upval), VRHub (upval)
        -- upvalues: GamepadService (upval), u266 (upval), isNewInGameMenuEnabled (upval)
        local SettingsHub_2
        a1:setState({
            showTooltip = false,
            isHovering = if not u354 then false else nil,
            clickLatched = if not u354 then nil else true,
        })

        if isInExperienceUIVREnabled then
            if u318() then
                return
            end

            local SettingsHub = require(RobloxGui.Modules.Settings.SettingsHub)

            if FFlagAddUILessMode then
                SettingsHub:ToggleVisibility(nil, InGameMenuConstants.AnalyticsMenuOpenTypes.TopbarButton)
                return
            end

            SettingsHub:ToggleVisibility(InGameMenuConstants.AnalyticsMenuOpenTypes.TopbarButton)

            return
        end

        if not VRService.VREnabled then
            if isNewInGameMenuEnabled() then
                u266.openInGameMenu(InGameMenuConstants.MainPagePageKey)
                return
            end

            SettingsHub_2 = require(RobloxGui.Modules.Settings.SettingsHub)

            if FFlagAddUILessMode then
                SettingsHub_2:ToggleVisibility(nil, InGameMenuConstants.AnalyticsMenuOpenTypes.TopbarButton)
                return
            end

            SettingsHub_2:ToggleVisibility(InGameMenuConstants.AnalyticsMenuOpenTypes.TopbarButton)

            return
        end

        if not VRHub.ShowTopBar and not GamepadService.GamepadCursorEnabled then
            if isNewInGameMenuEnabled() then
                u266.openInGameMenu(InGameMenuConstants.MainPagePageKey)
                return
            end

            SettingsHub_2 = require(RobloxGui.Modules.Settings.SettingsHub)

            if FFlagAddUILessMode then
                SettingsHub_2:ToggleVisibility(nil, InGameMenuConstants.AnalyticsMenuOpenTypes.TopbarButton)
                return
            end

            SettingsHub_2:ToggleVisibility(InGameMenuConstants.AnalyticsMenuOpenTypes.TopbarButton)

            return
        end

        u266.openInGameMenu(InGameMenuConstants.MainPagePageKey)
    end

    function a1.fireMenuIconHoveredSignal(a1) -- Line: 191; upvalues: menuIconHoveredSignal (upval)
        menuIconHoveredSignal:fire(a1)
    end

    function a1.menuIconOnHover()
        -- Line: 194
        -- upvalues: isInExperienceUIVREnabled (upval), u318 (upval), u354 (upval), a1 (val), u356 (upval)
        -- upvalues: isNewInGameMenuEnabled (upval), isSubjectToDesktopPolicies (upval), u266 (upval)
        -- upvalues: InGameMenuConstants (upval)
        if isInExperienceUIVREnabled and u318() then
            return
        end

        if not u354 then
            a1.fireMenuIconHoveredSignal(false)
        else
            a1:setState({isHovering = true})
            a1.fireMenuIconHoveredSignal(true)

            local v1 = u356
            delay(
                v1,
                function() -- Line: 204; upvalues: a1 (upval), isInExperienceUIVREnabled (upval), u318 (upval)
                    if a1.state.isHovering and not a1.state.clickLatched then
                        if isInExperienceUIVREnabled and u318() then
                            return
                        end

                        a1:setState({showTooltip = true})
                    end
                end
            )
        end

        if isNewInGameMenuEnabled() then
            if not isSubjectToDesktopPolicies() then
                return
            end

            u266.openInGameMenu(InGameMenuConstants.InitalPageKey)
            u266.setMenuIconTooltipOpen(false)
        end
    end

    function a1.menuIconOnHoverEnd() -- Line: 228; upvalues: a1 (val), u354 (upval)
        a1:setState({showTooltip = false, isHovering = false, clickLatched = if not u354 then nil else false})
    end

    function a1.showTopBarCallback() -- Line: 236; upvalues: a1 (val)
        if a1.state.vrShowMenuIcon ~= false then
            a1:setState({vrShowMenuIcon = false})
        end
    end

    if Enabled() and FFlagEnableConsoleExpControls then
        function a1.onMenuIconSelectionChanged(a1, a2, a3, a4)
            -- Line: 246
            -- upvalues: FFlagEnableConsoleExpControls (upval), GamepadService (upval)
            -- upvalues: FFlagShowUnibarOnVirtualCursor (upval), Constants (upval), Service (upval), FocusUtils (upval)
            -- upvalues: GuiService (upval), ContextActionService (upval)
            -- types: a1: userdata, a2: boolean, a3: userdata, a4: userdata
            if FFlagEnableConsoleExpControls then
                if GamepadService.GamepadCursorEnabled then
                    return
                end

                if not FFlagShowUnibarOnVirtualCursor then
                    if a4 and string.find(a4.Name, Constants.ICON_NAME_PREFIX) then
                        Service:enableFocusNav()
                    end
                elseif not GamepadService.GamepadCursorEnabled
                    and a4
                    and string.find(a4.Name, Constants.ICON_NAME_PREFIX) then
                    Service:enableFocusNav()
                end

                FocusUtils.MenuIconSelectedSignal:set(a2)

                return
            end

            if a2 then
                local v1 = ContextActionService
                local ButtonB = Enum.KeyCode.ButtonB

                v1:BindCoreAction(
                    "Unfocus_Tilt",
                    function(a1, a2, a3)
                        -- Line: 257
                        -- upvalues: FFlagEnableConsoleExpControls (upval), GuiService (upval)
                        if not FFlagEnableConsoleExpControls and a2 == Enum.UserInputState.End then
                            GuiService.SelectedCoreObject = nil
                            return Enum.ContextActionResult.Sink
                        end

                        if FFlagEnableConsoleExpControls and a2 == Enum.UserInputState.Begin then
                            GuiService.SelectedCoreObject = nil
                            return Enum.ContextActionResult.Sink
                        end

                        return Enum.ContextActionResult.Pass
                    end,
                    false,
                    ButtonB
                )

                return
            end

            ContextActionService:UnbindCoreAction("Unfocus_Tilt")

            if not FFlagShowUnibarOnVirtualCursor then
                if a4 and string.find(a4.Name, Constants.ICON_NAME_PREFIX) then
                    Service:enableFocusNav()
                end
            elseif not GamepadService.GamepadCursorEnabled
                and a4
                and string.find(a4.Name, Constants.ICON_NAME_PREFIX) then
                Service:enableFocusNav()
            end
        end
    end

    local v3 = if not FFlagEnableConsoleExpControls then Enabled else Enabled() and GamepadConnector

    if v3 and FFlagEnableConsoleExpControls then
        local u47 = GamepadConnector:getShowTopBar()
        v1, v2 = Roact.createBinding(u47:get())
        a1.showIcon = v1
        a1.setShowIcon = v2

        if FFlagReduceTopBarInsetsWhileHidden then
            a1.priorAbsolutePosition = Vector2.zero
            a1.priorAbsoluteSize = Vector2.zero
        end

        u47:connect(function()
            -- Line: 290
            -- upvalues: u47 (val), a1 (val), FFlagReduceTopBarInsetsWhileHidden (upval), Constants_2 (upval)
            local v1 = u47:get()
            a1.setShowIcon(v1)

            if FFlagReduceTopBarInsetsWhileHidden then
                if v1 then
                    a1.props.onAreaChanged(Constants_2.MenuIconKeepOutAreaId, a1.priorAbsolutePosition, a1.priorAbsoluteSize)
                    return
                end

                a1.props.onAreaChanged(Constants_2.MenuIconKeepOutAreaId, Vector2.zero, Vector2.zero)
            end
        end)
    end

    if Enabled() and FFlagEnableConsoleExpControls then
        (Service:onTriggerMenuIcon()):connect(function()
            -- Line: 305
            -- upvalues: GuiService (upval), a1 (val), FocusUtils (upval)
            GuiService.SelectedCoreObject = a1.props.menuIconRef:getValue()
            FocusUtils.MenuIconSelectedSignal:set(true)
        end)
    end

    if FFlagAddUILessMode and FIntAddUILessModeVariant ~= 0 and Stores.GetUILessStore then
        a1.uiLessStore = Stores.GetUILessStore(false)

        if a1.uiLessStore.getUILessModeEnabled(false) then
            v3, v1 = Roact.createBinding(true)
            a1.showIcon = v3
            a1.setShowIcon = v1
            a1.priorAbsolutePosition = Vector2.zero
            a1.priorAbsoluteSize = Vector2.zero
            a1.disposeEffect = createEffect(function(a1_2) -- Line: 320; upvalues: a1 (val), Constants_2 (upval)
                local v1 = a1.uiLessStore.getUIVisible(a1_2)
                a1.setShowIcon(v1)

                if v1 then
                    a1.props.onAreaChanged(Constants_2.MenuIconKeepOutAreaId, a1.priorAbsolutePosition, a1.priorAbsoluteSize)
                    return
                end

                a1.props.onAreaChanged(Constants_2.MenuIconKeepOutAreaId, Vector2.zero, Vector2.zero)
            end)
        end
    end
end

function v1:renderWithTooltipCompat(a2, a3, a4)
    -- Line: 334
    -- upvalues: isInExperienceUIVREnabled (val), isSpatial (ref), React (val), Panel3DInSpatialUI (ref)
    -- upvalues: PanelType (ref), TooltipCallout (ref), TooltipOrientation (val), SPATIAL_TOOLTIP_SPACING (ref)
    -- upvalues: withTooltip (val)
    if isInExperienceUIVREnabled and isSpatial() then
        return React.createElement(
            React.Fragment,
            nil,
            {
                VRSpatialTooltip = if not a3.active
                    or not self.state.triggerPointSize or not Panel3DInSpatialUI then
                    nil
                else
                    React.createElement(
                        Panel3DInSpatialUI,
                        {
                            panelType = PanelType.ToolTipsContainer,
                            renderFunction = function(a1)
                                -- Line: 352
                                -- upvalues: React (upval), TooltipCallout (upval), a2 (val), TooltipOrientation (upval)
                                -- upvalues: self (val), SPATIAL_TOOLTIP_SPACING (upval)
                                return React.createElement(
                                    TooltipCallout,
                                    {
                                        distanceOffset = 0,
                                        textAlignment = Enum.TextXAlignment.Center,
                                        headerText = a2.headerText,
                                        orientation = TooltipOrientation.Top,
                                        triggerPointCenter = Vector2.new(self.state.triggerPointPosition.X + self.state.triggerPointSize.X / 2, a1.Y - SPATIAL_TOOLTIP_SPACING),
                                        contentOffsetVector = Vector2.zero,
                                        triggerPointRadius = Vector2.zero,
                                    }
                                )
                            end,
                        }
                    ),
                MenuIconTriggerPoint = a4(function(a1) -- Line: 337; upvalues: self (val); types: a1: userdata
                    self:setState({
                        triggerPointSize = a1.AbsoluteSize,
                        triggerPointPosition = a1.AbsolutePosition,
                    })
                end),
            }
        )
    end

    return withTooltip(a2, a3, a4)
end

function v1.willUnmount(a1)
    -- Line: 376
    -- upvalues: FFlagAddUILessMode (val), FIntAddUILessModeVariant (val), FFlagTopBarSignalizeMenuOpen (val)
    if FFlagAddUILessMode
        and FIntAddUILessModeVariant ~= 0
        and a1.uiLessStore.getUILessModeEnabled(false)
        and a1.disposeEffect then
        a1.disposeEffect()
    end

    if FFlagTopBarSignalizeMenuOpen and a1.tiltMenuDisposeEffect then
        a1.tiltMenuDisposeEffect()
    end

    if a1.disposeUiScaleEffect then
        a1.disposeUiScaleEffect()
    end
end

function v1.render(a1)
    -- Line: 393
    -- upvalues: isInExperienceUIVREnabled (val), VRService (val), Constants_2 (val)
    -- upvalues: FFlagReduceTopBarInsetsWhileHidden (val), FFlagEnableConsoleExpControls (val), Enabled (val)
    -- upvalues: GamepadConnector (val), FFlagAddUILessMode (val), FIntAddUILessModeVariant (val), Roact (val)
    -- upvalues: IconButton (val), isNewTiltIconEnabled (val), Images (val), FFlagTopBarSignalizeMenuOpen (val)
    -- upvalues: u354 (val), GamepadService (val), ExternalEventConnection (val), VRHub (val), BadgeOver12 (val)
    -- upvalues: RobloxTranslator (val), u357 (val), u211 (val), CoreGui (val), TooltipOrientation (val), Service (val)
    -- upvalues: Constants (val)
    local v1
    local u10 = if not isInExperienceUIVREnabled then
        not VRService.VREnabled or a1.state.vrShowMenuIcon
    else
        true
    local u17 = Constants_2.TopBarButtonHeight * a1.state.UiScale
    local u22 = Constants_2.MENU_ICON_SIZE * a1.state.UiScale

    local function u23(a1_2)
        -- Line: 404
        -- upvalues: FFlagReduceTopBarInsetsWhileHidden (upval), a1 (val), FFlagEnableConsoleExpControls (upval)
        -- upvalues: Enabled (upval), GamepadConnector (upval), Constants_2 (upval), FFlagAddUILessMode (upval)
        -- upvalues: FIntAddUILessModeVariant (upval)
        if a1_2 then
            if not FFlagReduceTopBarInsetsWhileHidden then
                if FFlagAddUILessMode
                    and FIntAddUILessModeVariant ~= 0
                    and a1.uiLessStore.getUILessModeEnabled(false) then
                    a1.priorAbsolutePosition = a1_2.AbsolutePosition
                    a1.priorAbsoluteSize = a1_2.AbsoluteSize

                    if not a1.uiLessStore.getUIVisible(false) then
                        return
                    end

                    a1.props.onAreaChanged(Constants_2.MenuIconKeepOutAreaId, a1_2.AbsolutePosition, a1_2.AbsoluteSize)

                    return
                end

                a1.props.onAreaChanged(Constants_2.MenuIconKeepOutAreaId, a1_2.AbsolutePosition, a1_2.AbsoluteSize)
            else
                a1.priorAbsolutePosition = a1_2.AbsolutePosition
                a1.priorAbsoluteSize = a1_2.AbsoluteSize

                if FFlagEnableConsoleExpControls and not Enabled() then
                    return
                end

                if GamepadConnector:getShowTopBar():get() then
                    a1.props.onAreaChanged(Constants_2.MenuIconKeepOutAreaId, a1_2.AbsolutePosition, a1_2.AbsoluteSize)
                end
            end
        end
    end

    local createElement = Roact.createElement
    local v2 = {
        icon = if not isNewTiltIconEnabled() then
            "rbxasset://textures/ui/TopBar/coloredlogo.png"
        else
            Images["icons/logo/block"],
    }
    local v3 = if not FFlagTopBarSignalizeMenuOpen then
        u22 * (a1.props.iconScale or 1)
    else
        u22 * (if not a1.state.tiltMenuOpen then 1 else Constants_2.MenuIconOpenScale)
    v2.iconSize = v3
    v2.useIconScaleAnimation = isNewTiltIconEnabled()
    v2.onActivated = a1.menuIconActivated
    v2.onHover = a1.menuIconOnHover
    v2.onHoverEnd = if not u354 then nil else a1.menuIconOnHoverEnd
    v2.enableFlashingDot = a1.state.enableFlashingDot
    v2.modal = if not FFlagAddUILessMode then
        nil
    else
        if FIntAddUILessModeVariant ~= 2 then
            nil
        else
            if not a1.uiLessStore.getUILessModeEnabled(false) then nil else true
    local u90 = createElement(IconButton, v2)
    local u112 = GamepadService

    if u112 then
        local createElement_2 = Roact.createElement
        v3 = {}
        local Event = VRHub.ShowTopBarChanged.Event
            or GamepadService:GetPropertyChangedSignal("GamepadCursorEnabled")
        v3.event = Event
        v3.callback = a1.showTopBarCallback
        u112 = createElement_2(ExternalEventConnection, v3)
    end

    local u120 = if not a1.props.showBadgeOver12 then
        nil
    else
        Roact.createElement(BadgeOver12)

    if u354 then
        local u122 = "Roblox Menu"
        pcall(function() -- Line: 452; upvalues: u122 (ref), RobloxTranslator (upval)
            u122 = RobloxTranslator:FormatByKey("CoreScripts.TopBar.RobloxMenu")
        end)

        local v4 = {
            textAlignment = Enum.TextXAlignment.Center,
            headerText = u122,
            hotkeyCodes = u357,
        }

        if u211
            and a1.props.referralRewardTooltipText
            and a1.props.referralRewardTooltipText ~= "" then
            v4.headerText = a1.props.referralRewardTooltipText
            v4.hotkeyCodes = {}
        end

        v1 = {
            DisplayOrder = 10,
            active = a1.state.showTooltip,
            guiTarget = CoreGui,
            preferredOrientation = TooltipOrientation.Bottom,
        }

        if u211
            and a1.props.referralRewardTooltipText
            and a1.props.referralRewardTooltipText ~= "" then
            v1.active = true
        end

        return (a1:renderWithTooltipCompat(
            v4,
            v1,
            function(a1_2)
                -- Line: 477
                -- upvalues: u23 (val), Enabled (upval), FFlagEnableConsoleExpControls (upval), a1 (val)
                -- upvalues: Service (upval), Constants (upval), Roact (upval), IconButton (upval)
                -- upvalues: isNewTiltIconEnabled (upval), Images (upval), FFlagTopBarSignalizeMenuOpen (upval)
                -- upvalues: u22 (val), Constants_2 (upval), u354 (upval), FFlagAddUILessMode (upval)
                -- upvalues: FIntAddUILessModeVariant (upval), u10 (ref), u17 (val), u120 (val), u90 (val), u112 (val)
                local v1

                local function v2(a1) -- Line: 478; upvalues: u23 (upval), a1_2 (val)
                    u23(a1)
                    a1_2(a1)
                end

                local v3 = nil

                if Enabled()
                    and FFlagEnableConsoleExpControls
                    and a1.props.unibarMenuRef
                    and a1.props.unibarMenuRef.current then
                    local v4 = Service:menuList():get()[1]
                    local v5 = if not v4 then nil else Constants.ICON_NAME_PREFIX .. v4.id
                    v1 = if not a1.props.unibarMenuRef.current then
                        nil
                    else
                        if not v5 then
                            nil
                        else
                            a1.props.unibarMenuRef.current:FindFirstChild(v5, true)
                    local createElement = Roact.createElement
                    local v6 = {
                        icon = if not isNewTiltIconEnabled() then
                            "rbxasset://textures/ui/TopBar/coloredlogo.png"
                        else
                            Images["icons/logo/block"],
                    }
                    local v7 = if not FFlagTopBarSignalizeMenuOpen then
                        u22 * (a1.props.iconScale or 1)
                    else
                        u22
                            * (if not a1.state.tiltMenuOpen then
                                1
                            else
                                Constants_2.MenuIconOpenScale)
                    v6.iconSize = v7
                    v6.useIconScaleAnimation = isNewTiltIconEnabled()
                    v6.onActivated = a1.menuIconActivated
                    v6.onHover = a1.menuIconOnHover
                    v6.onHoverEnd = if not u354 then nil else a1.menuIconOnHoverEnd
                    v6.enableFlashingDot = a1.state.enableFlashingDot
                    v6.onSelectionChanged = a1.onMenuIconSelectionChanged
                    v6.nextSelectionRightRef = v1
                    v6.forwardRef = a1.props.menuIconRef
                    v3 = createElement(IconButton, v6)
                end

                local createElement_2 = Roact.createElement
                v1 = {}
                v1.Visible = if not Enabled() then
                    if not FFlagAddUILessMode
                        or FIntAddUILessModeVariant == 0
                            or not a1.uiLessStore.getUILessModeEnabled(false) then
                        u10
                    else
                        a1.showIcon:map(function(a1) -- Line: 509; upvalues: u10 (upval)
                            return u10 and a1
                        end)
                else
                    if FFlagEnableConsoleExpControls then
                        a1.showIcon:map(function(a1) -- Line: 509; upvalues: u10 (upval)
                            return u10 and a1
                        end)
                    else
                        if not FFlagAddUILessMode
                            or FIntAddUILessModeVariant == 0
                                or not a1.uiLessStore.getUILessModeEnabled(false) then
                            u10
                        else
                            a1.showIcon:map(function(a1) -- Line: 509; upvalues: u10 (upval)
                                return u10 and a1
                            end)
                v1.BackgroundTransparency = 1
                v1.Size = UDim2.new(0, u17, 1, 0)
                v1.LayoutOrder = a1.props.layoutOrder
                v1.SelectionGroup = if not Enabled() then
                    nil
                else
                    if not FFlagEnableConsoleExpControls then nil else true
                v1.SelectionBehaviorLeft = if not Enabled() then
                    nil
                else
                    if not FFlagEnableConsoleExpControls then nil else Enum.SelectionBehavior.Stop
                v1.SelectionBehaviorUp = if not Enabled() then
                    nil
                else
                    if not FFlagEnableConsoleExpControls then nil else Enum.SelectionBehavior.Stop
                v1.SelectionBehaviorDown = if not Enabled() then
                    nil
                else
                    if not FFlagEnableConsoleExpControls then nil else Enum.SelectionBehavior.Stop
                v1[Roact.Change.AbsoluteSize] = v2
                v1[Roact.Change.AbsolutePosition] = v2
                local v8 = {BadgeOver12 = u120}
                v8.Background = if not Enabled() then
                    u90
                else
                    if not FFlagEnableConsoleExpControls then
                        u90
                    else
                        if not a1.props.unibarMenuRef then
                            u90
                        else
                            if not a1.props.unibarMenuRef.current then u90 else nil
                v8.IconHitArea = if not Enabled() then
                    nil
                else
                    if not FFlagEnableConsoleExpControls then nil else v3
                v8.ShowTopBarListener = u112

                return createElement_2("Frame", v1, v8)
            end
        ))
    end

    local createElement_3 = Roact.createElement
    v1 = {}
    local v5 = if not Enabled() then
        if not FFlagAddUILessMode
            or FIntAddUILessModeVariant == 0 or not a1.uiLessStore.getUILessModeEnabled(false) then
            u10
        else
            a1.showIcon:map(function(a1) -- Line: 530; upvalues: u10 (ref)
                return u10 and a1
            end)
    else
        if FFlagEnableConsoleExpControls then
            a1.showIcon:map(function(a1) -- Line: 530; upvalues: u10 (ref)
                return u10 and a1
            end)
        else
            if not FFlagAddUILessMode
                or FIntAddUILessModeVariant == 0 or not a1.uiLessStore.getUILessModeEnabled(false) then
                u10
            else
                a1.showIcon:map(function(a1) -- Line: 530; upvalues: u10 (ref)
                    return u10 and a1
                end)
    v1.Visible = v5
    v1.BackgroundTransparency = 1
    v1.Size = UDim2.new(0, u17, 1, 0)
    v1.LayoutOrder = a1.props.layoutOrder
    v1[Roact.Change.AbsoluteSize] = u23
    v1[Roact.Change.AbsolutePosition] = u23

    return (createElement_3(
        "Frame",
        v1,
        {BadgeOver12 = u120, Background = u90, ShowTopBarListener = u112}
    ))
end

v2 = RoactRodux.UNSTABLE_connect2(
    nil,
    function(a1)
        -- Line: 546
        -- upvalues: FFlagTopBarDeprecateDisplayOptionsRodux (val), SetGamepadMenuOpen (val)
        -- upvalues: FFlagTopBarSignalizeKeepOutAreas (val), SetKeepOutArea (val)
        return {
            setGamepadMenuOpen = if not FFlagTopBarDeprecateDisplayOptionsRodux then
                function(a1_2) -- Line: 550; upvalues: a1 (val), SetGamepadMenuOpen (upval)
                    return a1(SetGamepadMenuOpen(a1_2))
                end
            else
                nil,
            onAreaChanged = if not FFlagTopBarSignalizeKeepOutAreas then
                function(a1_2, a2, a3) -- Line: 555; upvalues: a1 (val), SetKeepOutArea (upval)
                    return a1(SetKeepOutArea(a1_2, a2, a3))
                end
            else
                nil,
        }
    end
)(v1)

if u211 then
    return (withReferralRewardTooltipInfo(v2))
end

return v2