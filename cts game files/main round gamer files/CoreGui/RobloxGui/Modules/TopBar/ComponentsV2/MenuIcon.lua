-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.ComponentsV2.MenuIcon
-- Decompile time: 21.25 ms

game:GetService("ContextActionService")

local CoreGui = game:GetService("CoreGui")
local CorePackages = game:GetService("CorePackages")
local GamepadService = game:GetService("GamepadService")
local GuiService = game:GetService("GuiService")

game:GetService("VRService")

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Chrome = Parent.Chrome
local Service = require(Chrome.Service)
local Constants = require(Parent_2.Constants)
local InGameMenuConstants = require(Parent.InGameMenuConstants)
local Constants_2 = require(Chrome.ChromeShared.Unibar.Constants)
local FocusUtils = require(CorePackages.Workspace.Packages.Chrome).FocusUtils
local Display = require(CorePackages.Workspace.Packages.Display)
local Foundation = require(CorePackages.Packages.Foundation)
local Motion = require(CorePackages.Packages.Motion)
local React = require(CorePackages.Packages.React)
local RobloxTranslator = require(CorePackages.Workspace.Packages.RobloxTranslator)
local SettingsShowSignal = require(CorePackages.Workspace.Packages.CoreScriptsCommon).SettingsShowSignal
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local Signals = require(CorePackages.Packages.Signals)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local UIBlox = require(CorePackages.Packages.UIBlox)
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local FFlagShowUnibarOnVirtualCursor = SharedFlags.FFlagShowUnibarOnVirtualCursor
local isSideSheetEnabled = require(CorePackages.Workspace.Packages.InExperienceSideSheetUtils.isSideSheetEnabled)
local FFlagEnablePlaytestModeUnibar = SharedFlags.FFlagEnablePlaytestModeUnibar
local View = Foundation.View
local Icon = Foundation.Icon
local ControlState = Foundation.Enums.ControlState
local useTokens = Foundation.Hooks.useTokens
local useCursor = Foundation.Hooks.useCursor
local useIsPlaytestMode = require(Chrome.ChromeShared.Hooks.useIsPlaytestMode)
local getSideSheetVisibility = require(CorePackages.Workspace.Packages.InExperienceSideSheet).getSideSheetVisibility
local menuIconHoveredSignal = require(Parent_2.Components.Presentation.menuIconHoveredSignal)
local BadgeOver12 = require(Parent_2.Components.Presentation.BadgeOver12)
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local TooltipCallout = UIBlox.App.Dialog.TooltipCallout
local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
local UIManager = VrSpatialUi.UIManager
local Panel3DInSpatialUI = VrSpatialUi.Panel3DInSpatialUI
local PanelType = VrSpatialUi.Constants.PanelType
local SPATIAL_TOOLTIP_SPACING = VrSpatialUi.Constants.SPATIAL_TOOLTIP_SPACING

local function v1() -- Line: 61; upvalues: isSpatial (val), Service (val), UIManager (val)
    if not isSpatial() then
        return false
    end

    local v1 = Service:showTopBar()
    local v2 = UIManager.getInstance():isBottomBarInteractionOnAnimationSupported()

    return not v1 and not v2
end

local u172 = if not FFlagEnablePlaytestModeUnibar then
    nil
else
    Foundation.Utility.getTokens(Foundation.Enums.ColorMode.Light)
local u173 = {Enum.KeyCode.Escape}

return function(a1)
    -- Line: 90
    -- upvalues: useTokens (val), FFlagEnablePlaytestModeUnibar (val), useIsPlaytestMode (val), u172 (val)
    -- upvalues: isSideSheetEnabled (val), SignalsReact (val), Display (val), Constants (val), React (val), Motion (val)
    -- upvalues: GuiService (val), Service (val), Constants_2 (val), useCursor (val), Foundation (val), u173 (val)
    -- upvalues: CoreGui (val), TooltipOrientation (val), RobloxTranslator (val), SettingsShowSignal (val)
    -- upvalues: Signals (val), getSideSheetVisibility (val), FocusUtils (val), ControlState (val), isSpatial (val)
    -- upvalues: UIManager (val), menuIconHoveredSignal (val), FFlagShowUnibarOnVirtualCursor (val)
    -- upvalues: GamepadService (val), Parent (val), InGameMenuConstants (val), TooltipCallout (val)
    -- upvalues: SPATIAL_TOOLTIP_SPACING (val), Panel3DInSpatialUI (val), PanelType (val), withTooltip (val), View (val)
    -- upvalues: BadgeOver12 (val), Icon (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = nil

    if FFlagEnablePlaytestModeUnibar then
        v2 = useIsPlaytestMode()
    end

    local Emphasis = if not FFlagEnablePlaytestModeUnibar then
        if not isSideSheetEnabled then nil else v1.Color.ActionEmphasis.Foreground
    else
        if not v2 then
            if not isSideSheetEnabled then nil else v1.Color.ActionEmphasis.Foreground
        else
            u172.Color.Content.Emphasis
    local OverMedia_0 = if not FFlagEnablePlaytestModeUnibar then
        v1.Color.OverMedia.OverMedia_0
    else
        if not v2 then
            v1.Color.OverMedia.OverMedia_0
        else
            u172.Color.OverMedia.OverMedia_0
    local v3 = SignalsReact.useSignalState(function(a1) -- Line: 107; upvalues: Display (upval)
        return Display.GetDisplayStore(a1).getUIScale(a1)
    end)
    local u39 = Constants.MENU_ICON_SIZE * v3
    local v4 = {v3}
    local u45 = React.useMemo(
        function() -- Line: 111; upvalues: Motion (upval), u39 (val), Constants (upval)
            return {
                menuOpen = Motion.createState({size = u39 * Constants.MenuIconOpenScale}),
                menuClosed = Motion.createState({size = u39}),
            }
        end,
        v4
    )
    local u49, u50 = Motion.useMotion(u45.menuClosed)
    local u55, u56 = React.useBinding(GuiService.PreferredTransparency)
    local u60 = React.useRef(false)
    local u64 = React.useRef(false)
    local u101 = nil

    if a1.unibarMenuRef and a1.unibarMenuRef.current then
        local v5 = Service:menuList():get()[1]
        local v6 = if not v5 then nil else Constants_2.ICON_NAME_PREFIX .. v5.id
        u101 = if not a1.unibarMenuRef.current then
            nil
        else
            if not v6 then nil else a1.unibarMenuRef.current:FindFirstChild(v6, true)
    end

    local v7, u106 = React.useState(false)
    local u110, u111 = React.useState(Vector2.zero)
    local u115, u116 = React.useState(Vector2.zero)
    local u122 = useCursor(Foundation.Enums.CursorType.SkinToneCircle)
    local u126 = React.useRef("Roblox Menu")
    local v8 = {
        textAlignment = Enum.TextXAlignment.Center,
        headerText = u126.current,
        hotkeyCodes = u173,
    }
    local v9 = {
        DisplayOrder = 10,
        active = v7,
        guiTarget = CoreGui,
        preferredOrientation = TooltipOrientation.Bottom,
    }

    React.useEffect(
        function()
            -- Line: 160
            -- upvalues: u126 (val), RobloxTranslator (upval), GuiService (upval), u56 (val), SettingsShowSignal (upval)
            -- upvalues: u50 (val), u45 (val), isSideSheetEnabled (upval), Signals (upval)
            -- upvalues: getSideSheetVisibility (upval), a1 (val), Service (upval), FocusUtils (upval)
            pcall(function() -- Line: 161; upvalues: u126 (upval), RobloxTranslator (upval)
                u126.current = RobloxTranslator:FormatByKey("CoreScripts.TopBar.RobloxMenu")
            end)

            local u11 = (GuiService:GetPropertyChangedSignal("PreferredTransparency")):Connect(function()
                -- Line: 165
                -- upvalues: u56 (upval), GuiService (upval)
                u56(GuiService.PreferredTransparency)
            end)
            local u16 = SettingsShowSignal:connect(function(a1) -- Line: 168; upvalues: u50 (upval), u45 (upval)
                u50(if not a1 then u45.menuClosed else u45.menuOpen)
            end)
            local u23 = nil

            if isSideSheetEnabled then
                u23 = Signals.createEffect(function(a1)
                    -- Line: 174
                    -- upvalues: getSideSheetVisibility (upval), u50 (upval), u45 (upval)
                    u50(if not (getSideSheetVisibility(a1)) then u45.menuClosed else u45.menuOpen)
                end)
            end

            local u35 = nil

            if a1.menuIconRef then
                u35 = (Service:onTriggerMenuIcon()):connect(function()
                    -- Line: 182
                    -- upvalues: GuiService (upval), a1 (upval), FocusUtils (upval)
                    GuiService.SelectedCoreObject = a1.menuIconRef.current
                    FocusUtils.MenuIconSelectedSignal:set(true)
                end)
            end

            return function()
                -- Line: 188
                -- upvalues: isSideSheetEnabled (upval), u23 (ref), u11 (val), u16 (val), u35 (ref)
                if isSideSheetEnabled and u23 then
                    u23()
                end

                u11:Disconnect()
                u16:Disconnect()

                if u35 then
                    u35:disconnect()
                end
            end
        end,
        {}
    )

    local u155 = React.useRef(ControlState.Default)
    local u166 = React.useCallback(
        function(a1)
            -- Line: 201
            -- upvalues: ControlState (upval), isSpatial (upval), Service (upval), UIManager (upval), u64 (val)
            -- upvalues: menuIconHoveredSignal (upval), u60 (val), u106 (val), FocusUtils (upval), u155 (val)
            -- upvalues: FFlagShowUnibarOnVirtualCursor (upval), GamepadService (upval), GuiService (upval)
            -- upvalues: Constants_2 (upval)
            if a1 == ControlState.Hover then
                local v1

                if not isSpatial() then
                    v1 = false
                else
                    local v2 = Service:showTopBar()
                    local v3 = UIManager.getInstance():isBottomBarInteractionOnAnimationSupported()
                    v1 = not v2 and not v3
                end

                if v1 then
                    return
                end

                u64.current = true
                menuIconHoveredSignal:fire(true)

                task.delay(
                    0.65,
                    function()
                        -- Line: 209
                        -- upvalues: u64 (upval), u60 (upval), isSpatial (upval), Service (upval), UIManager (upval)
                        -- upvalues: u106 (upval)
                        if u64.current and not u60.current then
                            local v1

                            if not isSpatial() then
                                v1 = false
                            else
                                local v2 = Service:showTopBar()
                                local v3 = UIManager.getInstance():isBottomBarInteractionOnAnimationSupported()
                                v1 = not v2 and not v3
                            end

                            if v1 then
                                return
                            end

                            u106(true)
                        end
                    end
                )

                u155.current = a1

                return
            end

            if a1 == ControlState.Selected then
                FocusUtils.MenuIconSelectedSignal:set(true)
            elseif a1 == ControlState.Default then
                if u155.current == ControlState.Hover then
                    u106(false)

                    u64.current = false
                    u60.current = false
                elseif u155.current == ControlState.Selected then
                    if not FFlagShowUnibarOnVirtualCursor then
                        if GuiService.SelectedCoreObject
                            and string.find(GuiService.SelectedCoreObject.Name, Constants_2.ICON_NAME_PREFIX) then
                            Service:enableFocusNav()
                        end
                    elseif not GamepadService.GamepadCursorEnabled
                        and GuiService.SelectedCoreObject
                        and string.find(GuiService.SelectedCoreObject.Name, Constants_2.ICON_NAME_PREFIX) then
                        Service:enableFocusNav()
                    end

                    FocusUtils.MenuIconSelectedSignal:set(false)
                end
            end

            u155.current = a1
        end,
        {}
    )
    local u171 = React.useCallback(
        function()
            -- Line: 235
            -- upvalues: u106 (val), u60 (val), isSpatial (upval), Service (upval), UIManager (upval), Parent (upval)
            -- upvalues: InGameMenuConstants (upval)
            local v1
            u106(false)

            u60.current = true

            if not isSpatial() then
                v1 = false
            else
                local v2 = Service:showTopBar()
                local v3 = UIManager.getInstance():isBottomBarInteractionOnAnimationSupported()
                v1 = not v2 and not v3
            end

            if v1 then
                return
            end

            ;(require(Parent.Settings.SettingsHub)):ToggleVisibility(InGameMenuConstants.AnalyticsMenuOpenTypes.TopbarButton)
        end,
        {}
    )

    return ((function(a1, a2, a3)
        -- Line: 246
        -- upvalues: isSpatial (upval), u111 (val), u116 (val), React (upval), TooltipCallout (upval)
        -- upvalues: TooltipOrientation (upval), u115 (val), u110 (val), SPATIAL_TOOLTIP_SPACING (upval)
        -- upvalues: Panel3DInSpatialUI (upval), PanelType (upval), withTooltip (upval)
        if not isSpatial() then
            return withTooltip(a1, a2, a3)
        end

        return React.createElement(
            React.Fragment,
            nil,
            {
                VRSpatialTooltip = if not a2.active or not u110 or not Panel3DInSpatialUI then
                    nil
                else
                    React.createElement(
                        Panel3DInSpatialUI,
                        {
                            panelType = PanelType.ToolTipsContainer,
                            renderFunction = React.useCallback(
                                function(a1_2)
                                    -- Line: 253
                                    -- upvalues: React (upval), TooltipCallout (upval), a1 (val)
                                    -- upvalues: TooltipOrientation (upval), u115 (upval), u110 (upval)
                                    -- upvalues: SPATIAL_TOOLTIP_SPACING (upval)
                                    -- types: a1_2: userdata
                                    return React.createElement(
                                        TooltipCallout,
                                        {
                                            distanceOffset = 0,
                                            textAlignment = Enum.TextXAlignment.Center,
                                            headerText = a1.headerText,
                                            orientation = TooltipOrientation.Top,
                                            triggerPointCenter = Vector2.new(u115.X + u110.X / 2, a1_2.Y - SPATIAL_TOOLTIP_SPACING),
                                            contentOffsetVector = Vector2.zero,
                                            triggerPointRadius = Vector2.zero,
                                        }
                                    )
                                end,
                                {a1, u115, u110}
                            ),
                        }
                    ),
                MenuIconTriggerPoint = a3(function(a1) -- Line: 249; upvalues: u111 (upval), u116 (upval); types: a1: userdata
                    u111(a1.AbsoluteSize)
                    u116(a1.AbsolutePosition)
                end),
            }
        )
    end)(
        v8,
        v9,
        (React.useCallback(
            function(a1_2)
                -- Line: 287
                -- upvalues: React (upval), View (upval), isSideSheetEnabled (upval), u55 (val), OverMedia_0 (val)
                -- upvalues: a1 (val), u101 (ref), u122 (val), u171 (val), u166 (val), BadgeOver12 (upval), Icon (upval)
                -- upvalues: Foundation (upval), u49 (val), Emphasis (val)
                local createElement = React.createElement
                local v1 = View
                local v2 = {
                    tag = "radius-circle aspect-1-1",
                    backgroundStyle = if isSideSheetEnabled then
                        nil
                    else
                        u55:map(function(a1) -- Line: 291; upvalues: OverMedia_0 (upval)
                            local v1 = OverMedia_0
                            v1.Transparency = v1.Transparency * a1

                            return v1
                        end),
                }
                local v3 = if not a1.buttonSize then
                    UDim2.fromScale(1, 1)
                else
                    UDim2.fromOffset(a1.buttonSize, a1.buttonSize)
                v2.Size = v3
                v2.NextSelectionRight = u101
                v2.selection = if isSideSheetEnabled then
                    {Selectable = false}
                else
                    {Selectable = true, SelectionImageObject = u122}
                v2.selectionGroup = {
                    SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
                    SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
                }
                v2.ref = a1.menuIconRef
                v2.onAbsoluteSizeChanged = a1_2
                v2.onAbsolutePositionChanged = a1_2
                v2.onActivated = if isSideSheetEnabled then nil else u171
                v2.onStateChanged = if isSideSheetEnabled then nil else u166

                return createElement(
                    v1,
                    v2,
                    {
                        BadgeOver12 = if not a1.showBadgeOver12 then nil else React.createElement(BadgeOver12),
                        Icon = React.createElement(
                            Icon,
                            {
                                name = Foundation.Enums.IconName.Tilt,
                                size = u49.size,
                                Position = UDim2.fromScale(0.5, 0.5),
                                AnchorPoint = Vector2.new(0.5, 0.5),
                                style = Emphasis,
                            }
                        ),
                    }
                )
            end,
            {
                u55,
                u101,
                u122,
                u171,
                u166,
                a1.showBadgeOver12,
                Emphasis,
                OverMedia_0,
                a1.buttonSize,
            }
        ))
    ))
end