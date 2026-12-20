-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Chrome.ChromeShared.Unibar.UnibarMenu
-- Decompile time: 43.83 ms

local ChromeShared = script:FindFirstAncestor("ChromeShared")
local CorePackages = game:GetService("CorePackages")
local GuiService = game:GetService("GuiService")
local ContextActionService = game:GetService("ContextActionService")
local React = require(CorePackages.Packages.React)
local SharedFlags = require(CorePackages.Workspace.Packages.SharedFlags)
local GetFFlagDebugEnableUnibarDummyIntegrations = SharedFlags.GetFFlagDebugEnableUnibarDummyIntegrations
local GetFIntIconSelectionTimeout = SharedFlags.GetFIntIconSelectionTimeout
local GetFFlagChromeCentralizedConfiguration = SharedFlags.GetFFlagChromeCentralizedConfiguration
local FFlagEnableConsoleExpControls = SharedFlags.FFlagEnableConsoleExpControls
local FFlagAddUILessMode = SharedFlags.FFlagAddUILessMode
local FIntAddUILessModeVariant = SharedFlags.FIntAddUILessModeVariant
local FFlagAppNavMyStatsTab = SharedFlags.FFlagAppNavMyStatsTab
local FFlagUnibarMenuOpenSubmenu = require(script.Parent.Parent.Parent.Flags).FFlagUnibarMenuOpenSubmenu
local FFlagTokenizeUnibarConstantsWithStyleProvider = require(ChromeShared.Flags).FFlagTokenizeUnibarConstantsWithStyleProvider
local FFlagEnablePlaytestModeUnibar = SharedFlags.FFlagEnablePlaytestModeUnibar
local useStyle = require(CorePackages.Packages.UIBlox).Core.Style.useStyle
local PlaytestModeThemeProvider = require(ChromeShared.Unibar.PlaytestModeThemeProvider)
local Service = require(ChromeShared.Service)
local UnibarStyle = require(CorePackages.Workspace.Packages.Chrome).UnibarStyle

if not GetFFlagChromeCentralizedConfiguration() then
    require(ChromeShared.Parent.Integrations)
end

local SubMenu = require(ChromeShared.Unibar.SubMenu)
local WindowManager = require(ChromeShared.Unibar.WindowManager)
local ShortcutBar = require(ChromeShared.Shortcuts.ShortcutBar)
local Constants = require(ChromeShared.Unibar.Constants)
local buildMenuOrder = require(ChromeShared.Unibar.buildMenuOrder)
local useChromeMenuItems = require(ChromeShared.Hooks.useChromeMenuItems)
local useObservableValue = require(ChromeShared.Hooks.useObservableValue)
local useMappedObservableValue = require(ChromeShared.Hooks.useMappedObservableValue)
local IconHost = require(ChromeShared.Unibar.ComponentHosts.IconHost)
local ReactOtter = require(CorePackages.Packages.ReactOtter)
local isSpatial = require(CorePackages.Workspace.Packages.AppCommonLib).isSpatial
local FFlagReduceTopBarInsetsWhileHidden = SharedFlags.FFlagReduceTopBarInsetsWhileHidden
local Stores = require(CorePackages.Workspace.Packages.CoreGuiCommon).Stores
local createEffect = require(CorePackages.Packages.Signals).createEffect
local Constants_2 = require(ChromeShared.Parent.Integrations.Party.Constants)
local isConnectUnibarEnabled = require(ChromeShared.Parent.Integrations.Connect.isConnectUnibarEnabled)
local FFlagUnibarCapturesToggle = require(ChromeShared.Parent.Flags.FFlagUnibarCapturesToggle)
local isPioneerLaunch = require(CorePackages.Workspace.Packages.PioneerUtils).isPioneerLaunch
local GamepadConnector = if not FFlagEnableConsoleExpControls then
    nil
else
    require(ChromeShared.Parent.Parent.TopBar.Components.GamepadConnector)
local isInExperienceUIVREnabled = require(CorePackages.Workspace.Packages.SharedExperimentDefinition).isInExperienceUIVREnabled
local Panel3DInSpatialUI = nil
local PanelType = nil
local u197 = nil

if isInExperienceUIVREnabled then
    local VrSpatialUi = require(CorePackages.Workspace.Packages.VrSpatialUi)
    Panel3DInSpatialUI = VrSpatialUi.Panel3DInSpatialUI
    PanelType = VrSpatialUi.Constants.PanelType
    u197 = require(CorePackages.Workspace.Packages.Observable).ObservableValue.new(true)
end

if not GetFFlagChromeCentralizedConfiguration() then
    function configureUnibar()
        -- Line: 77
        -- upvalues: buildMenuOrder (val), GetFFlagDebugEnableUnibarDummyIntegrations (val)
        -- upvalues: isConnectUnibarEnabled (val), Constants_2 (val), FFlagAppNavMyStatsTab (val)
        -- upvalues: FFlagUnibarCapturesToggle (val), isInExperienceUIVREnabled (val), isSpatial (val)
        -- upvalues: isPioneerLaunch (val), Service (val)
        local v1 = buildMenuOrder()
        local v2 = {"nine_dot", "chat", "toggle_mic_mute"}

        table.insert(v2, 3, "join_voice")

        if GetFFlagDebugEnableUnibarDummyIntegrations() then
            table.insert(v2, "dummy_window")
            table.insert(v2, "dummy_window_2")
        end

        if isConnectUnibarEnabled() then
            table.insert(v2, "party_entrypoint")
        end

        local v3 = table.find(v2, "toggle_mic_mute")

        if v3 then
            table.insert(v2, v3, Constants_2.TOGGLE_MIC_INTEGRATION_ID)
        end

        if FFlagAppNavMyStatsTab then
            table.insert(v2, "assistant_build")
        end

        if FFlagUnibarCapturesToggle then
            local v4

            if not isInExperienceUIVREnabled then
                if not isPioneerLaunch() then
                    v4 = table.find(v2, "toggle_mic_mute")

                    if v4 then
                        table.insert(v2, v4 + 1, "captures_unibar_toggle")
                    end
                end
            elseif not isSpatial() and not isPioneerLaunch() then
                v4 = table.find(v2, "toggle_mic_mute")

                if v4 then
                    table.insert(v2, v4 + 1, "captures_unibar_toggle")
                end
            end
        end

        if not isInExperienceUIVREnabled or not isSpatial() then
            Service:configureMenu({v2})
        else
            Service:configureMenu({{"vr_toggle_button", "vr_safety_bubble"}, v2})
        end

        Service:configureSubMenu("nine_dot", v1)
    end

    configureUnibar()

    if FFlagEnableConsoleExpControls then
        require(script.Parent.Parent.Shortcuts.ConfigureShortcuts)()
    end
end

function IconDivider(a1)
    -- Line: 138
    -- upvalues: useStyle (val), FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val)
    -- upvalues: React (val)
    -- types: a1: table
    local u2 = useStyle()
    local ICON_DIVIDER_POSITION = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        Constants.ICON_DIVIDER_POSITION
    else
        UnibarStyle.use().ICON_DIVIDER_POSITION
    local createElement = React.createElement
    local v1 = {
        BorderSizePixel = 0,
        BackgroundTransparency = 1,
        Position = a1.position,
        Size = UDim2.new(0, Constants.DIVIDER_CELL_WIDTH, 1, 0),
    }
    local v2 = {}
    local createElement_2 = React.createElement
    local v3 = {
        BorderSizePixel = 0,
        Position = ICON_DIVIDER_POSITION,
        AnchorPoint = Vector2.new(0, 0.5),
        Size = Constants.ICON_DIVIDER_SIZE,
        BackgroundColor3 = u2.Theme.Divider.Color,
    }
    local Transparency = if not a1.toggleTransition then
        u2.Theme.Divider.Transparency
    else
        a1.toggleTransition:map(function(a1) -- Line: 162; upvalues: u2 (val)
            return u2.Theme.Divider.Transparency
                + (1 - a1) * (1 - u2.Theme.Divider.Transparency)
        end)
    v3.BackgroundTransparency = Transparency
    v3.Visible = a1.visible or true
    v2.DividerBar = createElement_2("Frame", v3)

    return createElement("Frame", v1, v2)
end

local function getSelectedChild(a1, a2) -- Line: 171; upvalues: Constants (val); types: a1: table, a2: string?
    return a1.current:FindFirstChild(Constants.ICON_NAME_PREFIX .. tostring(a2), true)
end

function AnimationStateHelper(a1)
    -- Line: 177
    -- upvalues: useObservableValue (val), Service (val), React (val), FFlagEnableConsoleExpControls (val)
    -- upvalues: ContextActionService (val), GuiService (val), Constants (val), FFlagUnibarMenuOpenSubmenu (val)
    -- upvalues: ReactOtter (val), GetFIntIconSelectionTimeout (val)
    local u6 = useObservableValue(Service:currentSubMenu())
    local u12 = useObservableValue(Service:selectedItem())
    local u18 = useObservableValue(Service:inFocusNav())
    local v1 = {u18}

    React.useEffect(
        function()
            -- Line: 183
            -- upvalues: u18 (val), FFlagEnableConsoleExpControls (upval), ContextActionService (upval), Service (upval)
            -- upvalues: GuiService (upval), a1 (val), u12 (val), Constants (upval), FFlagUnibarMenuOpenSubmenu (upval)
            local v1

            if not u18 then
                ContextActionService:UnbindCoreAction("RBXEscapeUnibar")

                if GuiService.SelectedCoreObject
                    and a1.menuFrameRef.current:IsAncestorOf(GuiService.SelectedCoreObject) then
                    GuiService.SelectedCoreObject = nil
                end

                return
            end

            if not FFlagEnableConsoleExpControls then
                v1 = ContextActionService
                local ButtonB = Enum.KeyCode.ButtonB

                v1:BindCoreAction(
                    "RBXEscapeUnibar",
                    function(a1, a2, a3)
                        -- Line: 186
                        -- upvalues: FFlagEnableConsoleExpControls (upval), Service (upval), GuiService (upval)
                        if not FFlagEnableConsoleExpControls then
                            Service:disableFocusNav()
                            return
                        end

                        if a2 ~= Enum.UserInputState.End then
                            return
                        end

                        Service:disableFocusNav()

                        GuiService.SelectedCoreObject = nil
                    end,
                    false,
                    ButtonB
                )
            end

            if not FFlagEnableConsoleExpControls then
                if a1.menuFrameRef.current then
                    GuiService:Select(a1.menuFrameRef.current)
                    return
                end

                return
            end

            if not a1.menuFrameRef.current then
                return
            end

            v1 = a1.menuFrameRef.current:FindFirstChild(Constants.ICON_NAME_PREFIX .. tostring(u12), true)

            if v1 then
                GuiService.SelectedCoreObject = v1
                return
            end

            if not FFlagUnibarMenuOpenSubmenu then
                GuiService:Select(a1.menuFrameRef.current)
                return
            end

            if FFlagEnableConsoleExpControls then
                Service:selectedItem():set("nine_dot")
            end

            Service:toggleSubMenu("nine_dot")
        end,
        v1
    )

    v1 = {u6}
    React.useEffect(
        function()
            -- Line: 231
            -- upvalues: u6 (val), FFlagUnibarMenuOpenSubmenu (upval), u18 (val), GuiService (upval), a1 (val)
            -- upvalues: ReactOtter (upval), Constants (upval)
            if u6 ~= "nine_dot" then
                a1.setToggleSubmenuTransition((ReactOtter.spring(0, Constants.MENU_ANIMATION_SPRING)))
                return
            end

            if FFlagUnibarMenuOpenSubmenu and u18 then
                GuiService:Select(a1.subMenuHostRef.current)
            end

            a1.setToggleSubmenuTransition((ReactOtter.spring(1, Constants.MENU_ANIMATION_SPRING)))
        end,
        v1
    )

    v1 = {u12, if not FFlagEnableConsoleExpControls then nil else u6}
    React.useEffect(
        function()
            -- Line: 242
            -- upvalues: FFlagEnableConsoleExpControls (upval), u6 (val), u12 (val), GetFIntIconSelectionTimeout (upval)
            -- upvalues: a1 (val), Constants (upval), GuiService (upval)
            if FFlagEnableConsoleExpControls and u6 == u12 then
                return
            end

            coroutine.resume(
                (coroutine.create(function()
                    -- Line: 247
                    -- upvalues: GetFIntIconSelectionTimeout (upval), a1 (upval), u12 (upval)
                    -- upvalues: FFlagEnableConsoleExpControls (upval), Constants (upval), GuiService (upval)
                    local v1, v2
                    local v3 = 0

                    while v3 < GetFIntIconSelectionTimeout() do
                        v3 = v3 + 1
                        task.wait()

                        if a1.menuFrameRef.current and u12 then
                            if not FFlagEnableConsoleExpControls then
                                v1 = a1.menuFrameRef.current:FindFirstChild("IconHitArea_" .. u12, true)
                            else
                                v2 = u12
                                v1 = a1.menuFrameRef.current:FindFirstChild(Constants.ICON_NAME_PREFIX .. tostring(v2), true)
                            end

                            if v1 then
                                GuiService.SelectedCoreObject = v1
                                return
                            end
                        end
                    end
                end))
            )
        end,
        v1
    )

    return nil
end

function linearInterpolation(a1, a2, a3) -- Line: 273; types: a1: number, a2: number, a3: number
    return a1 * (1 - a3) + a2 * a3
end

function IconPositionBinding(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 277
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val), React (val)
    -- types: a2: number, a3: number, a4: number, a7: boolean, a8: boolean?
    local UNIBAR_END_PADDING = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        Constants.UNIBAR_END_PADDING
    else
        UnibarStyle.use().UNIBAR_END_PADDING
    return ((React.joinBindings({a1, a5, a6})):map(function(a1)
        -- Line: 297
        -- upvalues: a9 (val), a3 (val), a2 (val), a4 (val), a8 (val), a7 (val), UNIBAR_END_PADDING (ref)
        -- types: a1: table
        local v1 = if not a9.current then
            linearInterpolation(a2, a3, a1[2])
        else
            linearInterpolation(a3, a2, a1[2])
        local v2 = a4

        if a8 and not a7 then
            v2 = a4 - a1[3]
        end

        return UDim2.new(0, UNIBAR_END_PADDING + v2 + (v1 - v2) * a1[1], 0, 0)
    end))
end

local function onUnibarSelectionChanged(a1, a2, a3, a4)
    -- Line: 315
    -- upvalues: Service (val)
    -- types: a1: userdata, a2: boolean, a3: userdata, a4: userdata
    if not a1:IsAncestorOf(a4) then
        Service:disableFocusNav()
    end
end

function isLeft(a1) -- Line: 334
    return a1 == Enum.HorizontalAlignment.Left
end

function Unibar(a1)
    -- Line: 338
    -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val), React (val)
    -- upvalues: FFlagAddUILessMode (val), FIntAddUILessModeVariant (val), Stores (val), useChromeMenuItems (val)
    -- upvalues: ReactOtter (val), Service (val), FFlagReduceTopBarInsetsWhileHidden (val), GamepadConnector (val)
    -- upvalues: useMappedObservableValue (val), IconHost (val), createEffect (val), useStyle (val)
    -- upvalues: FFlagUnibarMenuOpenSubmenu (val)
    -- types: a1: table
    local ICON_CELL_WIDTH, UNIBAR_END_PADDING, id, id_2, v1, v2, v3, v4, v5, v6

    if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        ICON_CELL_WIDTH = Constants.ICON_CELL_WIDTH
        UNIBAR_END_PADDING = Constants.UNIBAR_END_PADDING
    else
        local v7 = UnibarStyle.use()
        ICON_CELL_WIDTH = v7.ICON_CELL_WIDTH
        UNIBAR_END_PADDING = v7.UNIBAR_END_PADDING
    end

    local v8 = {}
    local v9 = React.useRef({})
    local u642 = React.useRef(Vector2.zero)
    local u652 = React.useRef(Vector2.zero)
    local u662 = nil

    if FFlagAddUILessMode and FIntAddUILessModeVariant ~= 0 and Stores.GetUILessStore then
        u662 = React.useRef(Stores.GetUILessStore(false))
    end

    local v10 = false
    local current = v9.current or {}
    local v11 = useChromeMenuItems()
    local v12, v13 = ReactOtter.useAnimatedBinding(1)
    local v14, v15 = ReactOtter.useAnimatedBinding(1)
    local u716, u726 = ReactOtter.useAnimatedBinding(0)
    local u736 = React.useRef(0)
    local v16, u752 = ReactOtter.useAnimatedBinding(1)
    local u758 = React.useRef(false)
    local v17 = React.useRef(0)
    local v18 = if not (Service:currentSubMenu():get() == "nine_dot") then 0 else 1
    v1, v18 = ReactOtter.useAnimatedBinding(v18)
    local v19 = {}
    local v20 = 0
    local v21 = 0
    local v22 = 0
    local u101 = 0
    local v23 = React.useCallback(
        function(a1_2)
            -- Line: 386
            -- upvalues: u642 (val), Service (upval), FFlagReduceTopBarInsetsWhileHidden (upval), u652 (val)
            -- upvalues: FFlagAddUILessMode (upval), FIntAddUILessModeVariant (upval), u662 (ref)
            -- upvalues: GamepadConnector (upval), a1 (val), Constants (upval)
            local zero = Vector2.zero
            local zero_2 = Vector2.zero

            if a1_2 then
                zero = a1_2.AbsolutePosition
                zero_2 = a1_2.AbsoluteSize

                if zero ~= u642.current then
                    u642.current = zero
                    Service:setMenuAbsolutePosition(zero)
                end

                if FFlagReduceTopBarInsetsWhileHidden and zero_2 ~= u652.current then
                    u652.current = zero_2
                end

                if FFlagAddUILessMode
                    and FIntAddUILessModeVariant ~= 0
                    and u662.current.getUILessModeEnabled(false) then
                    if zero ~= u642.current then
                        u642.current = zero
                        Service:setMenuAbsolutePosition(zero)
                    end

                    if zero_2 ~= u652.current then
                        u652.current = zero_2
                    end
                end
            end

            if FFlagReduceTopBarInsetsWhileHidden and GamepadConnector then
                if a1_2 and a1.onAreaChanged and GamepadConnector:getShowTopBar():get() then
                    a1.onAreaChanged(Constants.UNIBAR_KEEP_OUT_AREA_ID, zero, zero_2)
                    return
                end

                return
            end

            if FFlagAddUILessMode
                and FIntAddUILessModeVariant ~= 0
                and u662.current.getUILessModeEnabled(false) then
                if a1_2 and a1.onAreaChanged and u662.current.getUIVisible(false) then
                    a1.onAreaChanged(Constants.UNIBAR_KEEP_OUT_AREA_ID, zero, zero_2)
                    return
                end

                return
            end

            if a1_2 and a1.onAreaChanged then
                a1.onAreaChanged(Constants.UNIBAR_KEEP_OUT_AREA_ID, zero, a1_2.AbsoluteSize)
            end
        end,
        {}
    )
    local v24 = (React.joinBindings({v14, u716})):map(function(a1)
        -- Line: 435
        -- upvalues: u101 (ref), ICON_CELL_WIDTH (ref)
        -- types: a1: table
        return UDim2.new(0, linearInterpolation(u101, a1[2], a1[1]), 0, ICON_CELL_WIDTH)
    end)
    local v25 = useMappedObservableValue(Service:orderAlignment(), isLeft)

    for i, j in v11 do
        if (j.integration.availability:get()) == Service.AvailabilitySignal.Pinned then
            v20 = v20 + 1
        end
    end

    local v26 = if not v25 then math.max(v20 - 1, 0) else 1
    local v27 = nil
    local v28 = nil

    for k, n in v11, v27, v28 do
        if n.isDivider then
            v2 = v21 + ICON_CELL_WIDTH * v26
            v3 = current[n.id] or v21
            v8[n.id] = v21
            v10 = v10 or v3 ~= v21
            v4 = IconPositionBinding(v12, v3, v21, v2, v16, u716, false, v25, u758)
            v5 = if not v25 then
                (React.joinBindings({v4, v24})):map(function(a1) -- Line: 482; upvalues: ICON_CELL_WIDTH (ref)
                    return a1[1].X.Offset <= a1[2].X.Offset - ICON_CELL_WIDTH
                end)
            else
                (React.joinBindings({v4, v24})):map(function(a1) -- Line: 477; upvalues: ICON_CELL_WIDTH (ref)
                    local Offset = a1[1].X.Offset
                    return ICON_CELL_WIDTH * 0.5 <= Offset
                end)
            id = n.id or "icon" .. k
            v19[id] = (React.createElement(
                IconDivider,
                {position = v4, visible = v5, toggleTransition = v14}
            ))
            v21 = v21 + Constants.DIVIDER_CELL_WIDTH
        elseif n.integration then
            v2 = false
            v3 = v21 + ICON_CELL_WIDTH * v26

            if (n.integration.availability:get()) == Service.AvailabilitySignal.Pinned then
                v2 = true
                v3 = v22
            end

            v4 = if current[n.id] ~= nil then current[n.id] else v21
            v8[n.id] = v21
            v10 = v10 or v4 ~= v21
            v5 = IconPositionBinding(v12, v4, v21, v3, v16, u716, v2, v25, u758)
            v6 = if not v25 then
                (React.joinBindings({v5, v24})):map(function(a1) -- Line: 526; upvalues: ICON_CELL_WIDTH (ref)
                    return a1[1].X.Offset <= a1[2].X.Offset - ICON_CELL_WIDTH * 1.5
                end)
            else
                (React.joinBindings({v5, v24})):map(function(a1) -- Line: 521; upvalues: ICON_CELL_WIDTH (ref)
                    local Offset = a1[1].X.Offset
                    return ICON_CELL_WIDTH * 0.5 <= Offset
                end)
            id_2 = n.id or "icon" .. k
            v19[id_2] = (React.createElement(
                IconHost,
                {position = v5, visible = v2 or v6, toggleTransition = v1, integration = n}
            ))
            v21 = v21 + ICON_CELL_WIDTH

            if v2 then
                v22 = v22 + ICON_CELL_WIDTH
            end
        end
    end

    if a1.onMinWidthChanged then
        a1.onMinWidthChanged(v21)
    end

    local u195 = UNIBAR_END_PADDING * 2 + v21
    v28 = {u195}

    React.useEffect(
        function()
            -- Line: 552
            -- upvalues: u736 (val), u716 (val), u726 (val), ReactOtter (upval), u195 (ref), Constants (upval)
            -- upvalues: Service (upval), ICON_CELL_WIDTH (ref)
            local current = u736.current

            if u716:getValue() == 0 then
                u726((ReactOtter.instant(u195)))

                u736.current = u195
            elseif current ~= u195 then
                u726(ReactOtter.spring(u195, Constants.MENU_ANIMATION_SPRING))

                u736.current = u195
            end

            Service:setMenuAbsoluteSize((Vector2.new(u195, ICON_CELL_WIDTH)))
        end,
        v28
    )

    if v10 then
        v17.current = (v17.current or 0) + 1
    end

    v9.current = v8
    local useEffect_2 = React.useEffect
    v28 = {v17.current, u758}

    useEffect_2(
        function() -- Line: 570; upvalues: u758 (val), u752 (val), ReactOtter (upval), Constants (upval)
            if not u758.current then
                u752(ReactOtter.spring(0, Constants.MENU_ANIMATION_SPRING))

                u758.current = true

                return
            end

            u752(ReactOtter.spring(1, Constants.MENU_ANIMATION_SPRING))

            u758.current = false
        end,
        v28
    )

    React.useEffect(
        function()
            -- Line: 582
            -- upvalues: FFlagReduceTopBarInsetsWhileHidden (upval), GamepadConnector (upval), a1 (val)
            -- upvalues: Constants (upval), u642 (val), u652 (val)
            if FFlagReduceTopBarInsetsWhileHidden and GamepadConnector then
                local u5 = GamepadConnector:getShowTopBar()
                u5:connect(function()
                    -- Line: 585
                    -- upvalues: u5 (val), a1 (upval), Constants (upval), u642 (upval), u652 (upval)
                    if u5:get() then
                        a1.onAreaChanged(Constants.UNIBAR_KEEP_OUT_AREA_ID, u642.current, u652.current)
                        return
                    end

                    a1.onAreaChanged(Constants.UNIBAR_KEEP_OUT_AREA_ID, Vector2.zero, Vector2.zero)
                end)

                a1.onAreaChanged(Constants.UNIBAR_KEEP_OUT_AREA_ID, Vector2.zero, Vector2.zero)
            end
        end,
        {}
    )

    React.useEffect(
        function()
            -- Line: 600
            -- upvalues: FFlagAddUILessMode (upval), FIntAddUILessModeVariant (upval), u662 (ref), createEffect (upval)
            -- upvalues: a1 (val), Constants (upval), u642 (val), u652 (val)
            local u11 = nil

            if FFlagAddUILessMode
                and FIntAddUILessModeVariant ~= 0
                and u662.current.getUILessModeEnabled(false) then
                u11 = createEffect(function(a1_2)
                    -- Line: 603
                    -- upvalues: u662 (upval), a1 (upval), Constants (upval), u642 (upval), u652 (upval)
                    if u662.current.getUIVisible(a1_2) then
                        a1.onAreaChanged(Constants.UNIBAR_KEEP_OUT_AREA_ID, u642.current, u652.current)
                        return
                    end

                    a1.onAreaChanged(Constants.UNIBAR_KEEP_OUT_AREA_ID, Vector2.zero, Vector2.zero)
                end)
                a1.onAreaChanged(Constants.UNIBAR_KEEP_OUT_AREA_ID, Vector2.zero, Vector2.zero)
            end

            return function() -- Line: 617; upvalues: u11 (ref)
                if u11 then
                    u11()
                end
            end
        end,
        {}
    )

    local v29 = useStyle()

    return (React.createElement(
        "Frame",
        {
            Size = v24,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            SelectionGroup = true,
            ref = a1.menuFrameRef,
            [React.Change.AbsoluteSize] = v23,
            [React.Change.AbsolutePosition] = v23,
        },
        {
            React.createElement(
                AnimationStateHelper,
                {
                    setToggleIconTransition = v13,
                    setToggleWidthTransition = v15,
                    setToggleSubmenuTransition = v18,
                    menuFrameRef = a1.menuFrameRef,
                    subMenuHostRef = if not FFlagUnibarMenuOpenSubmenu then nil else a1.subMenuHostRef,
                }
            ),
            React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(1, 0, 1, 0),
                    BackgroundColor3 = v29.Theme.BackgroundUIContrast.Color,
                    BackgroundTransparency = v29.Theme.BackgroundUIContrast.Transparency
                        * v29.Settings.PreferredTransparency,
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(1, 0)}
                    ),
                }
            ),
            (React.createElement(
                "Frame",
                {BorderSizePixel = 0, BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)},
                v19
            )),
        }
    ))
end

local function UnibarPills(a1)
    -- Line: 672
    -- upvalues: useStyle (val), FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val)
    -- upvalues: useChromeMenuItems (val), Service (val), ReactOtter (val), React (val), IconHost (val)
    -- types: a1: table
    local MENU_SUBMENU_PADDING, UNIBAR_END_PADDING, v1
    local v2 = useStyle()

    if not FFlagTokenizeUnibarConstantsWithStyleProvider then
        UNIBAR_END_PADDING = Constants.UNIBAR_END_PADDING
        MENU_SUBMENU_PADDING = Constants.MENU_SUBMENU_PADDING
    else
        local v3 = UnibarStyle.use()
        UNIBAR_END_PADDING = v3.UNIBAR_END_PADDING
        MENU_SUBMENU_PADDING = v3.MENU_SUBMENU_PADDING
    end

    local v4 = useChromeMenuItems()
    local v5, v6 = ReactOtter.useAnimatedBinding(if not (Service:currentSubMenu():get() == "nine_dot") then 0 else 1)

    assert(v4 ~= nil, "Menu items should not be nil")

    local v7 = {}
    local v8 = {}
    local v9 = nil
    local v10 = nil
    local v11 = a1

    for i, j in v4, v9, v10 do
        if j.integration and j.isDivider == false then
            v1 = "icon_host" .. i
            v8[v1] = (React.createElement(
                IconHost,
                {toggleTransition = v5, integration = j}
            ))
        end

        if j.isDivider or i == #v4 then
            v1 = React.createElement(
                "Frame",
                {
                    BorderSizePixel = 0,
                    Size = UDim2.new(0, 0, 0, 0),
                    AutomaticSize = Enum.AutomaticSize.XY,
                    BackgroundColor3 = v2.Theme.BackgroundUIContrast.Color,
                    BackgroundTransparency = v2.Theme.BackgroundUIContrast.Transparency
                        * v2.Settings.PreferredTransparency,
                },
                {
                    UICorner = React.createElement(
                        "UICorner",
                        {CornerRadius = UDim.new(1, 0)}
                    ),
                    Padding = React.createElement(
                        "UIPadding",
                        {
                            PaddingLeft = UDim.new(0, UNIBAR_END_PADDING),
                            PaddingRight = UDim.new(0, UNIBAR_END_PADDING),
                        }
                    ),
                    PillsHorizontalList = React.createElement(
                        "UIListLayout",
                        {
                            FillDirection = Enum.FillDirection.Horizontal,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                        }
                    ),
                },
                v8
            )
            v7["pill_" .. i] = v1
            v8 = {}
        end
    end

    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            SelectionGroup = true,
            ref = v11.menuFrameRef,
            AutomaticSize = Enum.AutomaticSize.XY,
        },
        {
            React.createElement(
                AnimationStateHelper,
                {
                    setToggleSubmenuTransition = v6,
                    menuFrameRef = v11.menuFrameRef,
                    subMenuHostRef = v11.subMenuHostRef,
                }
            ),
            (React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, MENU_SUBMENU_PADDING),
                }
            )),
        },
        v7
    )
end

local function SubMenuWrapper(a1)
    -- Line: 764
    -- upvalues: isInExperienceUIVREnabled (val), isSpatial (val), Panel3DInSpatialUI (ref), useObservableValue (val)
    -- upvalues: Service (val), u197 (ref), React (val), SubMenu (val), PanelType (ref)
    if isInExperienceUIVREnabled and isSpatial() and Panel3DInSpatialUI then
        u197:set((useObservableValue(Service:currentSubMenu())) ~= nil)
    end

    local useCallback = React.useCallback
    local v1 = {a1.subMenuHostRef}
    local v2 = useCallback(
        function(a1_2) -- Line: 769; upvalues: React (upval), SubMenu (upval), a1 (val); types: a1_2: userdata
            return (React.createElement(
                SubMenu,
                {subMenuHostRef = a1.subMenuHostRef, panelSize = a1_2}
            ))
        end,
        v1
    )

    if isInExperienceUIVREnabled and isSpatial() and Panel3DInSpatialUI then
        return (React.createElement(
            Panel3DInSpatialUI,
            {
                panelType = PanelType.ChromeSubMenu,
                renderFunction = v2,
                visibilityObservable = u197,
            }
        ))
    end

    return (React.createElement(
        SubMenu,
        {subMenuHostRef = a1.subMenuHostRef}
    ))
end

return (React.memo(
    function(a1)
        -- Line: 788
        -- upvalues: FFlagTokenizeUnibarConstantsWithStyleProvider (val), UnibarStyle (val), Constants (val)
        -- upvalues: React (val), FFlagEnableConsoleExpControls (val), FFlagUnibarMenuOpenSubmenu (val)
        -- upvalues: useMappedObservableValue (val), Service (val), GamepadConnector (val), FFlagAddUILessMode (val)
        -- upvalues: FIntAddUILessModeVariant (val), Stores (val), createEffect (val), isInExperienceUIVREnabled (val)
        -- upvalues: isSpatial (val), UnibarPills (val), FFlagEnablePlaytestModeUnibar (val)
        -- upvalues: PlaytestModeThemeProvider (val), onUnibarSelectionChanged (val), SubMenuWrapper (val)
        -- upvalues: SubMenu (val), ShortcutBar (val), WindowManager (val)
        -- types: a1: table
        local v1, v2
        local MENU_SUBMENU_PADDING = if not FFlagTokenizeUnibarConstantsWithStyleProvider then
            Constants.MENU_SUBMENU_PADDING
        else
            UnibarStyle.use().MENU_SUBMENU_PADDING
        local menuRef = React.useRef(nil)

        if FFlagEnableConsoleExpControls and a1.menuRef then
            menuRef = a1.menuRef
        end

        local u22 = React.useRef(nil)
        local v3 = nil

        if FFlagUnibarMenuOpenSubmenu then
            v3 = React.useRef(nil)
        end

        local function updateSize() -- Line: 810; upvalues: u22 (val), menuRef (ref)
            if u22.current and menuRef.current then
                u22.current.Size = menuRef.current.Size
            end
        end

        local v4 = useMappedObservableValue(Service:orderAlignment(), isLeft)
        local v5 = nil
        local u58 = nil
        local u63 = nil

        if FFlagEnableConsoleExpControls and GamepadConnector then
            local v6
            v6, v1 = React.useBinding(GamepadConnector:getShowTopBar():get())
            v5 = v6
            u58 = v1
            u63 = GamepadConnector:getShowTopBar()
        end

        local u76 = nil

        if FFlagAddUILessMode and FIntAddUILessModeVariant ~= 0 and Stores.GetUILessStore then
            u76 = React.useRef(Stores.GetUILessStore(false))

            if u76.current.getUILessModeEnabled(false) then
                v1, v2 = React.useBinding(true)
                v5 = v1
                u58 = v2
            end
        end

        React.useEffect(function()
            -- Line: 835
            -- upvalues: menuRef (ref), updateSize (val), u22 (val), FFlagEnableConsoleExpControls (upval), u63 (ref)
            -- upvalues: u58 (ref)
            local u14 = nil

            if menuRef and menuRef.current then
                u14 = (menuRef.current:GetPropertyChangedSignal("Size")):Connect(updateSize)
            end

            if u22.current and menuRef.current then
                u22.current.Size = menuRef.current.Size
            end

            if FFlagEnableConsoleExpControls then
                u63:connect(function() -- Line: 844; upvalues: u58 (upval), u63 (upval)
                    u58(u63:get())
                end)
            end

            return function() -- Line: 849; upvalues: u14 (ref)
                if u14 then
                    u14:disconnect()
                end
            end
        end)

        React.useEffect(
            function()
                -- Line: 856
                -- upvalues: FFlagAddUILessMode (upval), FIntAddUILessModeVariant (upval), u76 (ref)
                -- upvalues: createEffect (upval), u58 (ref)
                local u11 = nil

                if FFlagAddUILessMode
                    and FIntAddUILessModeVariant ~= 0
                    and u76.current.getUILessModeEnabled(false) then
                    u11 = createEffect(function(a1) -- Line: 859; upvalues: u58 (upval), u76 (upval)
                        u58(u76.current.getUIVisible(a1))
                    end)
                end

                return function() -- Line: 864; upvalues: u11 (ref)
                    if u11 then
                        u11()
                    end
                end
            end,
            {}
        )

        v1 = if not isInExperienceUIVREnabled or not isSpatial() then
            React.createElement(
                Unibar,
                {
                    menuFrameRef = menuRef,
                    subMenuHostRef = if not FFlagUnibarMenuOpenSubmenu then nil else v3,
                    onAreaChanged = a1.onAreaChanged,
                    onMinWidthChanged = a1.onMinWidthChanged,
                }
            )
        else
            React.createElement(
                UnibarPills,
                {menuFrameRef = menuRef, subMenuHostRef = v3}
            )

        if FFlagEnablePlaytestModeUnibar then
            v1 = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    AutomaticSize = Enum.AutomaticSize.XY,
                },
                {
                    PlaytestModeThemeProvider = React.createElement(
                        PlaytestModeThemeProvider,
                        nil,
                        {Unibar = v1}
                    ),
                }
            )
        end

        v2 = {}
        local createElement_5 = React.createElement
        local v7 = {
            Name = "UnibarMenu",
            AutomaticSize = Enum.AutomaticSize.Y,
            BorderSizePixel = 0,
            BackgroundTransparency = 1,
            LayoutOrder = a1.layoutOrder,
            SelectionGroup = true,
            SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
        }
        v7.SelectionBehaviorLeft = if not FFlagEnableConsoleExpControls then
            Enum.SelectionBehavior.Stop
        else
            nil
        v7.SelectionBehaviorRight = Enum.SelectionBehavior.Stop
        v7.ref = u22
        local v8 = if not FFlagEnableConsoleExpControls then nil else onUnibarSelectionChanged
        v7[React.Event.SelectionChanged] = v8
        v7.Visible = if FFlagEnableConsoleExpControls then
            v5
        else
            if not FFlagAddUILessMode then
                nil
            else
                if FIntAddUILessModeVariant == 0 then
                    nil
                else
                    if not u76.current.getUILessModeEnabled(false) then nil else v5
        local v9 = {}
        v8 = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = if not v4 then
                    Enum.HorizontalAlignment.Right
                else
                    Enum.HorizontalAlignment.Left,
                VerticalAlignment = Enum.VerticalAlignment.Top,
                Padding = UDim.new(0, MENU_SUBMENU_PADDING),
            }
        )
        local v10 = if not isInExperienceUIVREnabled then
            React.createElement(
                SubMenu,
                {subMenuHostRef = v3}
            )
        else
            React.createElement(
                SubMenuWrapper,
                {subMenuHostRef = v3}
            )
        local v11 = if not FFlagEnableConsoleExpControls then nil else React.createElement(ShortcutBar)
        v9[1] = v8
        v9[2] = v1
        v9[3] = v10
        v9[4] = v11
        v9[5] = (React.createElement(WindowManager))
        v2[1] = createElement_5("Frame", v7, v9)

        return v2
    end,
    function(a1, a2) -- Line: 936
        return true
    end
))