-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Common.DropdownWithPopover
-- Decompile time: 17.19 ms

local GenericAbuseReporting = script:FindFirstAncestor("GenericAbuseReporting")
local Parent = GenericAbuseReporting.Parent
local CoreGui = game:GetService("CoreGui")
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)
local UIBlox = require(Parent.UIBlox)
local AppFocusRoot = FocusNavigationUtils.AppFocusRoot
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local OverlayProvider = Foundation.OverlayProvider
local Popover = Foundation.Popover
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local useLayerCollector = UIBlox.Core.Layout.LayerCollector.useLayerCollector
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local SideModalDropdownButton = require(GenericAbuseReporting.Common.SideModalDropdownButton)
local useScrollbarOffset = require(GenericAbuseReporting.Common.useScrollbarOffset)

return React.memo(function(a1)
    -- Line: 44
    -- upvalues: useLayerCollector (val), useTokens (val), React (val), useScrollbarOffset (val)
    -- upvalues: ReactFocusNavigation (val), CoreGui (val), View (val), Text (val), OverlayProvider (val), Popover (val)
    -- upvalues: SideModalDropdownButton (val), PopoverAlign (val), PopoverSide (val), AppFocusRoot (val)
    -- upvalues: FocusNavigableSurfaceIdentifierEnum (val), FocusNavigationEventNameEnum (val), InputHandlers (val)
    -- upvalues: ScrollView (val), ScrollBarVisibility (val)
    -- types: a1: table
    local v1 = useLayerCollector()
    local v2 = useTokens()
    local absoluteSize = v1.absoluteSize
    local u9, u10 = React.useState(false)
    local u14, u15 = React.useState({})
    local v3, u23 = React.useState(Vector2.new(0, 0))
    local v4, u31 = React.useState(Vector2.new(0, 0))
    local v5, u39 = React.useState(Vector2.new(0, 0))
    local v6, u47 = React.useState(Vector2.new(0, 0))
    local v7 = useScrollbarOffset(v5, v6)
    local u54 = ReactFocusNavigation.useFocusGuiObject()
    local u58 = React.useRef(nil)
    local v8 = React.useRef(nil)
    local VRCentralOverlay = CoreGui:FindFirstChild("VRCentralOverlay")
    local CentralOverlay_SurfaceGui = if not VRCentralOverlay then
        nil
    else
        VRCentralOverlay:FindFirstChild("CentralOverlay_SurfaceGui")
    local useCallback = React.useCallback
    local v9 = {u58.current, u54, CentralOverlay_SurfaceGui}
    local u84 = useCallback(
        function() -- Line: 68; upvalues: CentralOverlay_SurfaceGui (val), u54 (val), u58 (val), u10 (val)
            if not CentralOverlay_SurfaceGui then
                u54(u58.current)
            end

            u10(false)
        end,
        v9
    )
    local useMemo = React.useMemo
    local v10 = {a1.cellDatas, u14, a1.onChange, u84}
    local v11 = useMemo(
        function()
            -- Line: 76
            -- upvalues: a1 (val), u15 (val), u84 (val), React (upval), View (upval), u14 (val), Text (upval)
            local createElement, v1, v2
            local v3 = {}

            for i, v in ipairs(a1.cellDatas) do
                createElement = React.createElement
                v1 = {
                    onActivated = function() -- Line: 79; upvalues: a1 (upval), v (val), u15 (upval), u84 (upval)
                        a1.onChange(if v.value ~= nil then v.value else v.text)
                        u15(v)
                        u84()
                    end,
                    selection = {Selectable = true},
                    tag = {
                        ["size-full-0"] = true,
                        ["auto-y"] = true,
                        ["padding-small"] = true,
                        ["radius-medium"] = true,
                        ["bg-shift-200"] = u14 == v,
                    },
                }
                v2 = {
                    TextContainer = React.createElement(
                        View,
                        {tag = "size-full-0 auto-y"},
                        {
                            Text = React.createElement(
                                Text,
                                {
                                    TextWrapped = true,
                                    tag = "auto-xy",
                                    Text = v.text,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                            ),
                        }
                    ),
                }

                table.insert(v3, (createElement(View, v1, v2)))
            end

            return v3
        end,
        v10
    )
    local v12 = {u9}
    v9 = React.useCallback(
        function() -- Line: 116; upvalues: u10 (val), u9 (val)
            u10(not u9)
        end,
        v12
    )
    local createElement = React.createElement
    local v13 = {}
    local createElement_2 = React.createElement
    local v14 = {
        tag = "size-full-0 auto-y",
        ref = u58,
        onAbsoluteSizeChanged = function(a1) -- Line: 126; upvalues: u23 (val); types: a1: userdata
            u23(a1.AbsoluteSize)
        end,
        LayoutOrder = a1.layoutOrder,
    }
    local v15 = {}
    local createElement_3 = React.createElement
    local Root = Popover.Root
    local v16 = {}
    local createElement_4 = React.createElement
    local Anchor = Popover.Anchor
    local createElement_5 = React.createElement
    local v17 = {Size = UDim2.new(0, v3.X, 0, v3.Y)}
    local v18 = {}
    local createElement_6 = React.createElement
    local v19 = {onActivated = v9}
    local text = if not u14.text then
        a1.placeholder
    else
        if not (#u14.text > 0) then a1.placeholder else u14.text
    v19.text = text
    v19.isDropdownError = a1.errorState
    v18.DropdownButton = createElement_6(SideModalDropdownButton, v19)
    v16.Anchor = createElement_4(Anchor, nil, createElement_5(View, v17, v18))
    local createElement_7 = React.createElement
    local Content = Popover.Content
    local v20 = {
        hasArrow = false,
        align = PopoverAlign.Center,
        side = PopoverSide.Bottom,
        onPressedOutside = u84,
        selection = {Selectable = true},
    }
    local v21 = {}
    local createElement_8 = React.createElement
    local v22 = {}
    local createElement_9 = React.createElement
    local v23 = {}
    local ModerationOverlay = if not u9 then
        FocusNavigableSurfaceIdentifierEnum.PopUp
    else
        FocusNavigableSurfaceIdentifierEnum.ModerationOverlay
    v23.surfaceIdentifier = ModerationOverlay
    v23.isIsolated = u9
    local v24 = {}
    v24[FocusNavigationEventNameEnum.NavigateBack] = {handler = InputHandlers.onRelease(u84)}
    v23.customEventHandlers = v24
    v22.AppFocusRoot = createElement_9(
        AppFocusRoot,
        v23,
        {
            React.createElement(
                ScrollView,
                {
                    gradientHeight = 15,
                    Size = UDim2.new(0, math.min(absoluteSize.X, v4.X + v7), 0, (math.min(absoluteSize.Y, v4.Y))),
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.new(1, 0, 0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        scrollBarVisibility = ScrollBarVisibility.Always,
                    },
                    onAbsoluteCanvasSizeChanged = function(a1) -- Line: 194; upvalues: u39 (val); types: a1: userdata
                        u39(a1.AbsoluteCanvasSize)
                    end,
                    onAbsoluteWindowSizeChanged = function(a1) -- Line: 197; upvalues: u47 (val); types: a1: userdata
                        u47(a1.AbsoluteWindowSize)
                    end,
                },
                {
                    BaseMenu = React.createElement(
                        View,
                        {
                            tag = "auto-y col align-y-center gap-xsmall padding-xsmall",
                            Size = UDim2.new(0, v3.X + v2.Stroke.Standard * 2, 0, 0),
                            onAbsoluteSizeChanged = function(a1) -- Line: 204; upvalues: u31 (val); types: a1: userdata
                                u31(a1.AbsoluteSize)
                            end,
                            ref = v8,
                        },
                        v11
                    ),
                }
            ),
        }
    )
    v21.DropdownPopup = createElement_8(
        View,
        {tag = "auto-xy"},
        v22
    )
    v16.Content = createElement_7(Content, v20, v21)
    v15.Popover = createElement_3(
        Root,
        {isOpen = u9},
        v16
    )
    v13.DropdownWithPopover = createElement_2(View, v14, v15)

    return createElement(
        OverlayProvider,
        {gui = CentralOverlay_SurfaceGui},
        v13
    )
end)