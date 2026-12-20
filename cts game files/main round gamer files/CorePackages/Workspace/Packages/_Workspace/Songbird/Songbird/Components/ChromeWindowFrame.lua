-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Songbird.Songbird.Components.ChromeWindowFrame
-- Decompile time: 31.75 ms

local Songbird = script:FindFirstAncestor("Songbird")
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local RunService = game:GetService("RunService")
local Cryo = require(Songbird.Parent.Cryo)
local Foundation = require(Songbird.Parent.Foundation)
local React = require(Songbird.Parent.React)
local ReactUtils = require(Songbird.Parent.ReactUtils)
local Responsive = require(Songbird.Parent.Responsive)
local CollapsibleFrame = require(Songbird.Components.CollapsibleFrame)
local constants = require(Songbird.constants)
local getFFlagSongbirdPopoverSubmenu = require(Songbird.Flags.getFFlagSongbirdPopoverSubmenu)
local GetFFlagChromeMusicWindowTopbarReappearsOnGamepad = require(Songbird.Parent.SharedFlags).GetFFlagChromeMusicWindowTopbarReappearsOnGamepad
local FFlagAlignSideSheetWindowCloseRight = (require(Songbird.Parent.SharedFlags)).FFlagAlignSideSheetWindowCloseRight
local createNextOrder = ReactUtils.createNextOrder
local usePrevious = ReactUtils.usePrevious
local useCallback = React.useCallback
local useEffect = React.useEffect
local useRef = React.useRef
local useState = React.useState

local function useUnfocusKeybind(a1)
    -- Line: 29
    -- upvalues: useEffect (val), GuiService (val), ContextActionService (val)
    -- types: a1: boolean
    local v1 = {a1}
    useEffect(
        function() -- Line: 30; upvalues: a1 (val), GuiService (upval), ContextActionService (upval)
            if not a1 then
                return nil
            end

            local v1 = ContextActionService
            local ButtonB = Enum.KeyCode.ButtonB

            v1:BindCoreAction(
                "UnfocusMusicWindow",
                function(a1, a2) -- Line: 32; upvalues: GuiService (upval); types: a1: string
                    if a2 ~= Enum.UserInputState.End then
                        return Enum.ContextActionResult.Pass
                    end

                    GuiService.SelectedCoreObject = nil

                    return Enum.ContextActionResult.Sink
                end,
                false,
                ButtonB
            )

            return function() -- Line: 43; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("UnfocusMusicWindow")
            end
        end,
        v1
    )
end

local u68 = {autoCollapseSeconds = 3, isSubMenuOpen = false, isFocused = false}

function u68.onToggleSubMenu() -- Line: 71
end

return function(a1)
    -- Line: 76
    -- upvalues: Cryo (val), u68 (val), Foundation (val), useRef (val), Responsive (val)
    -- upvalues: GetFFlagChromeMusicWindowTopbarReappearsOnGamepad (val), usePrevious (val)
    -- upvalues: getFFlagSongbirdPopoverSubmenu (val), constants (val), createNextOrder (val), useState (val)
    -- upvalues: useCallback (val), useEffect (val), RunService (val), GuiService (val), ContextActionService (val)
    -- upvalues: React (val), CollapsibleFrame (val), FFlagAlignSideSheetWindowCloseRight (val)
    -- types: a1: table
    local u92, v1, v2, v3
    local u6 = Cryo.Dictionary.join(u68, a1)
    local v4 = Foundation.Hooks.useTokens()
    local u13 = useRef(nil)
    local u16 = useRef(nil)
    local u19 = Responsive.useLastInput()
    local u25 = if not GetFFlagChromeMusicWindowTopbarReappearsOnGamepad() then nil else usePrevious(u19)
    local v5 = true

    if not getFFlagSongbirdPopoverSubmenu()
        and typeof(u6.overflowButtonRef) == "table"
        and u6.overflowButtonRef.current then
        v5 = (u6.overflowButtonRef.current.AbsolutePosition + Vector2.new(v4.Gap.Small + constants.SUBMENU_WIDTH, 0)).X
            < (u6.overflowButtonRef.current:FindFirstAncestorOfClass("ScreenGui")).AbsoluteSize.X
    end

    local v6 = createNextOrder()
    local u63 = useRef(nil)
    local v7, u67 = useState(true)
    local v8 = {u6.onClose}
    local v9 = useCallback(
        function() -- Line: 102; upvalues: u6 (val)
            if u6.onClose then
                u6.onClose()
            end
        end,
        v8
    )
    local v10 = useCallback(
        function(a1) -- Line: 109; upvalues: u63 (val), u67 (val), Foundation (upval)
            u63.current = nil
            u67(true)

            if a1 == Foundation.Enums.ControlState.Default then
                u63.current = os.time()
            end
        end,
        {}
    )
    local v11 = {u6.autoCollapseSeconds, u19}

    useEffect(
        function()
            -- Line: 125
            -- upvalues: u19 (val), Responsive (upval), u6 (val), RunService (upval), u63 (val), u67 (val)
            if u19 ~= Responsive.Input.Pointer then
                return
            end

            if u6.autoCollapseSeconds and 0 < u6.autoCollapseSeconds then
                local u14 = RunService.Heartbeat:Connect(function()
                    -- Line: 133
                    -- upvalues: u63 (upval), u6 (upval), u67 (upval)
                    if u63.current then
                        local v1 = os.time() - u63.current

                        if u6.autoCollapseSeconds <= v1 then
                            u67(false)
                        end
                    end
                end)
                return function() -- Line: 141; upvalues: u14 (val)
                    u14:Disconnect()
                end
            end

            return nil
        end,
        v11
    )

    v8, u92 = useState(Vector2.new((1 / 0), (1 / 0)))
    v11 = useCallback(
        function(a1) -- Line: 149; upvalues: u92 (val); types: a1: userdata
            u92(a1.AbsoluteSize)
        end,
        {}
    )
    local v12 = {u6.onUnfocus}

    useEffect(
        function() -- Line: 153; upvalues: u16 (val), u6 (val)
            local current = u16.current

            if not current then
                return nil
            end

            local u7 = current.SelectionChanged:Connect(function(a1, a2, a3)
                -- Line: 157
                -- upvalues: current (val), u6 (upval)
                -- types: a1: boolean, a2: userdata, a3: userdata
                if not current:IsAncestorOf(a3) and u6.onUnfocus then
                    u6.onUnfocus()
                end
            end)

            return function() -- Line: 167; upvalues: u7 (val)
                u7:Disconnect()
            end
        end,
        v12
    )

    v12 = {u6.isFocused}
    useEffect(
        function() -- Line: 174; upvalues: u6 (val), GuiService (upval), u13 (val)
            if u6.isFocused then
                GuiService.SelectedCoreObject = u13.current
            end
        end,
        v12
    )

    local isFocused = u6.isFocused
    local v13 = {isFocused}

    useEffect(
        function() -- Line: 30; upvalues: isFocused (val), GuiService (upval), ContextActionService (upval)
            if not isFocused then
                return nil
            end

            local v1 = ContextActionService
            local ButtonB = Enum.KeyCode.ButtonB

            v1:BindCoreAction(
                "UnfocusMusicWindow",
                function(a1, a2) -- Line: 32; upvalues: GuiService (upval); types: a1: string
                    if a2 ~= Enum.UserInputState.End then
                        return Enum.ContextActionResult.Pass
                    end

                    GuiService.SelectedCoreObject = nil

                    return Enum.ContextActionResult.Sink
                end,
                false,
                ButtonB
            )

            return function() -- Line: 43; upvalues: ContextActionService (upval)
                ContextActionService:UnbindCoreAction("UnfocusMusicWindow")
            end
        end,
        v13
    )

    if GetFFlagChromeMusicWindowTopbarReappearsOnGamepad() then
        v12 = {u19, u25}
        useEffect(
            function() -- Line: 186; upvalues: u25 (val), u19 (val), Responsive (upval), u67 (val)
                if u25 and u19 ~= u25 and u19 ~= Responsive.Input.Pointer then
                    u67(true)
                end
            end,
            v12
        )
    end

    local createElement = React.createElement
    local View = Foundation.View
    v12 = {tag = "auto-xy"}
    v12.sizeConstraint = {MaxSize = if not u6.maxSize then nil else u6.maxSize}
    v12.stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None}
    v12.selectionGroup = {
        SelectionBehaviorDown = Enum.SelectionBehavior.Stop,
        SelectionBehaviorLeft = Enum.SelectionBehavior.Stop,
        SelectionBehaviorRight = Enum.SelectionBehavior.Stop,
        SelectionBehaviorUp = Enum.SelectionBehavior.Stop,
    }
    v12.onStateChanged = v10
    v12.ref = if not getFFlagSongbirdPopoverSubmenu() then nil else u16
    v13 = {}
    local createElement_2 = React.createElement
    local View_2 = Foundation.View
    local v14 = {tag = "size-full-0 auto-y bg-over-media-100 radius-medium col gap-xxsmall stroke-emphasis"}
    local v15 = {}
    local createElement_3 = React.createElement
    local v16 = {isCollapsed = not v7, LayoutOrder = v6()}

    if not FFlagAlignSideSheetWindowCloseRight then
        v2 = {
            TitleBar = React.createElement(
                Foundation.View,
                {tag = "size-full-0 auto-y row flex-between items-center"},
                {
                    Actions = React.createElement(
                        Foundation.View,
                        {tag = "auto-xy row", LayoutOrder = v6(), onAbsoluteSizeChanged = v11},
                        {
                            CloseButton = React.createElement(
                                Foundation.IconButton,
                                {
                                    icon = Foundation.Enums.IconName.X,
                                    layoutOrder = v6(),
                                    size = Foundation.Enums.IconSize.Medium,
                                    onActivated = v9,
                                    ref = u13,
                                }
                            ),
                        }
                    ),
                    CenterAlignedTitle = React.createElement(
                        Foundation.View,
                        {tag = "size-full-0 shrink auto-y", LayoutOrder = v6()},
                        {
                            Title = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "size-full-0 text-title-medium content-emphasis",
                                    Text = u6.title,
                                    fontStyle = v4.Typography.TitleMedium,
                                    Position = UDim2.new(0, -v8.X / 2, 0, 0),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    else
        local v17 = v6()
        local v18 = v6()
        v3 = v17
        v17 = (v6())
        v2 = {
            TitleBar = React.createElement(
                Foundation.View,
                {tag = "size-full-0 auto-y row flex-between items-center"},
                {
                    Actions = React.createElement(
                        Foundation.View,
                        {tag = "auto-xy row", LayoutOrder = v17, onAbsoluteSizeChanged = v11},
                        {
                            CloseButton = React.createElement(
                                Foundation.IconButton,
                                {
                                    icon = Foundation.Enums.IconName.X,
                                    layoutOrder = v18,
                                    size = Foundation.Enums.IconSize.Medium,
                                    onActivated = v9,
                                    ref = u13,
                                }
                            ),
                        }
                    ),
                    CenterAlignedTitle = React.createElement(
                        Foundation.View,
                        {tag = "size-full-0 shrink auto-y", LayoutOrder = v3},
                        {
                            Title = React.createElement(
                                Foundation.Text,
                                {
                                    tag = "size-full-0 text-title-medium content-emphasis",
                                    Text = u6.title,
                                    fontStyle = v4.Typography.TitleMedium,
                                    Position = UDim2.new(0, v8.X / 2, 0, 0),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    end

    v15.CollapsibleTitleBar = createElement_3(CollapsibleFrame, v16, v2)
    v15.Divider = if not v7 then
        nil
    else
        React.createElement(
            Foundation.View,
            {
                backgroundStyle = v4.Color.Stroke.Emphasis,
                Size = UDim2.new(1, 0, 0, 1),
                LayoutOrder = v6(),
            }
        )
    local createElement_15 = React.createElement
    local View_10 = Foundation.View
    v16 = {
        tag = "size-full-0 auto-y row flex-between items-center padding-left-small padding-y-small",
        LayoutOrder = v6(),
    }
    v2 = {}
    v2.Body = React.createElement(
        Foundation.View,
        {tag = "size-full-0 auto-y shrink clip", LayoutOrder = v6()},
        u6.children
    )
    local createElement_17 = React.createElement
    local View_12 = Foundation.View
    v3 = {tag = "auto-xy row flex-between items-center", LayoutOrder = v6()}
    local v19 = {
        CustomActions = if not u6.actions then
            nil
        else
            React.createElement(
                Foundation.View,
                {tag = "row auto-xy", LayoutOrder = v6()},
                u6.actions
            ),
    }
    v19.OverflowButton = if not getFFlagSongbirdPopoverSubmenu() then
        if not u6.submenu or u19 == Responsive.Input.Directional then
            nil
        else
            React.createElement(
                Foundation.IconButton,
                {
                    icon = "icons/common/overflow",
                    size = Foundation.Enums.IconSize.Medium,
                    onActivated = u6.onToggleSubMenu,
                    LayoutOrder = v6(),
                    ref = u6.overflowButtonRef,
                }
            )
    else
        if not u6.menuItems or u19 == Responsive.Input.Directional then
            nil
        else
            React.createElement(
                Foundation.IconButton,
                {
                    icon = "icons/common/overflow",
                    size = Foundation.Enums.IconSize.Medium,
                    onActivated = u6.onToggleSubMenu,
                    LayoutOrder = v6(),
                }
            )
    v2.Actions = createElement_17(View_12, v3, v19)
    v15.Content = createElement_15(View_10, v16, v2)
    v13.WindowFrame = createElement_2(View_2, v14, v15)

    if getFFlagSongbirdPopoverSubmenu() or not u6.submenu or not u6.isSubMenuOpen then
        v1 = nil
    else
        local createElement_21 = React.createElement
        local View_14 = Foundation.View
        v14 = {tag = "auto-xy bg-over-media-200 radius-medium padding-small"}
        v15 = if not v5 then
            (UDim2.new(1, -constants.SUBMENU_WIDTH - constants.ICON_BUTTON_WIDTH / 2, 1, 0))
                + UDim2.fromOffset(v4.Gap.Small / 2, v4.Gap.Small)
        else
            (UDim2.fromScale(1, 0)) + UDim2.fromOffset(v4.Gap.Small, 0)
        v14.Position = v15
        v1 = createElement_21(View_14, v14, u6.submenu)
    end

    v13.SubMenu = v1
    v13.OverflowMenu = if not getFFlagSongbirdPopoverSubmenu() or not u6.menuItems then
        nil
    else
        React.createElement(
            Foundation.Menu,
            {
                isOpen = u6.isSubMenuOpen,
                items = u6.menuItems,
                side = Foundation.Enums.PopoverSide.Right,
                align = Foundation.Enums.PopoverAlign.Center,
                anchorRef = u16,
                onPressedOutside = u6.onToggleSubMenu,
            }
        )

    return createElement(View, v12, v13)
end