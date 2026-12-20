-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.DropdownWithPopover
-- Decompile time: 10.92 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local Foundation = require(Parent.Foundation)
local InputHandlers = require(Parent.InputHandlers)
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local AppFocusRoot = FocusNavigationUtils.AppFocusRoot
local FocusNavigationEventNameEnum = FocusNavigationUtils.FocusNavigationEventNameEnum
local FocusNavigableSurfaceIdentifierEnum = FocusNavigationUtils.FocusNavigableSurfaceIdentifierEnum
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local Popover = Foundation.Popover
local PopoverAlign = Foundation.Enums.PopoverAlign
local PopoverSide = Foundation.Enums.PopoverSide
local ScrollBarVisibility = Foundation.Enums.ScrollBarVisibility
local ScrollView = Foundation.ScrollView
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local View = Foundation.View
local SideModalDropdownButton = require(AuthCommon.Components.SideModalDropdownButton)
local ReactFocusNavigation = require(Parent.ReactFocusNavigation)

local function selectScreenSize(a1) -- Line: 54
    return a1.ScreenSize
end

return React.memo(function(a1)
    -- Line: 58
    -- upvalues: useTokens (val), useSelector (val), selectScreenSize (val), React (val), useLastInputMode (val)
    -- upvalues: ReactFocusNavigation (val), View (val), Text (val), Popover (val), SideModalDropdownButton (val)
    -- upvalues: PopoverAlign (val), PopoverSide (val), AppFocusRoot (val), FocusNavigableSurfaceIdentifierEnum (val)
    -- upvalues: FocusNavigationEventNameEnum (val), InputHandlers (val), ScrollView (val), ScrollBarVisibility (val)
    -- types: a1: table
    local v1 = useTokens()
    local v2 = useSelector(selectScreenSize)
    local u9, u10 = React.useState(false)
    local u14, u15 = React.useState({})
    local v3, u23 = React.useState(Vector2.new(0, 0))
    local v4, u31 = React.useState(Vector2.new(0, 0))
    local u35 = React.useRef(nil)
    local v5 = React.useRef(nil)
    local u43 = React.useRef({})
    local u47 = useLastInputMode() == "Focus"
    local u50 = ReactFocusNavigation.useFocusGuiObject()
    local useEffect = React.useEffect
    local v6 = {a1.value, a1.cellDatas}

    useEffect(
        function() -- Line: 73; upvalues: a1 (val), u15 (val)
            if a1.value == nil then
                u15({})
                return
            end

            for i, v in ipairs(a1.cellDatas) do
                if v.value == a1.value then
                    u15(v)
                    return
                end
            end
        end,
        v6
    )

    local useCallback = React.useCallback
    v6 = {u35.current, u47, u50}
    local u70 = useCallback(
        function() -- Line: 87; upvalues: u50 (val), u47 (val), u35 (val), u10 (val)
            if u50 and u47 then
                u50(u35.current)
            end

            u10(false)
        end,
        v6
    )
    local useEffect_2 = React.useEffect
    local v7 = {u35.current, u50, a1.focusOnMount}

    useEffect_2(
        function() -- Line: 94; upvalues: u50 (val), a1 (val), u35 (val)
            if u50 and a1.focusOnMount then
                u50(u35.current)
            end
        end,
        v7
    )

    local useEffect_3 = React.useEffect
    v7 = {u9, a1.onDropdownOpened}

    useEffect_3(
        function() -- Line: 100; upvalues: a1 (val), u9 (val)
            if a1.onDropdownOpened then
                a1.onDropdownOpened(u9)
            end
        end,
        v7
    )

    local useLayoutEffect = React.useLayoutEffect
    v7 = {u9, a1.focusValueOnOpen, a1.value, a1.cellDatas, u47, u50}

    useLayoutEffect(
        function() -- Line: 107; upvalues: u9 (val), a1 (val), u47 (val), u50 (val), u43 (val)
            if u9 and a1.focusValueOnOpen == true and u47 and u50 ~= nil then
                local v1 = if a1.value == nil then nil else u43.current[a1.value]

                if v1 == nil and a1.value == nil then
                    local v2 = a1.cellDatas[1]
                    v1 = if v2 == nil then nil else u43.current[v2.value]
                end

                if v1 ~= nil then
                    u50(v1)
                end
            end
        end,
        v7
    )

    local useMemo = React.useMemo
    v7 = {a1.cellDatas, u14, a1.onChange, u70}
    local v8 = useMemo(
        function()
            -- Line: 131
            -- upvalues: a1 (val), u70 (val), React (upval), View (upval), u43 (val), u14 (val), Text (upval)
            local createElement, v1, v2
            local v3 = {}

            for i, v in ipairs(a1.cellDatas) do
                createElement = React.createElement
                v1 = {
                    onActivated = function() -- Line: 134; upvalues: a1 (upval), v (val), u70 (upval)
                        a1.onChange(v.value)
                        u70()
                    end,
                    ref = function(a1) -- Line: 143; upvalues: u43 (upval), v (val); types: a1: userdata?
                        u43.current[v.value] = a1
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
        v7
    )
    local v9 = {u9}
    v6 = React.useCallback(
        function() -- Line: 175; upvalues: u10 (val), u9 (val)
            u10(not u9)
        end,
        v9
    )
    local createElement = React.createElement
    v9 = View
    local v10 = {
        tag = "size-full-0 auto-y",
        ref = u35,
        onAbsoluteSizeChanged = function(a1) -- Line: 182; upvalues: u23 (val); types: a1: userdata
            u23(a1.AbsoluteSize)
        end,
        LayoutOrder = a1.layoutOrder,
    }
    local v11 = {}
    local createElement_2 = React.createElement
    local Root = Popover.Root
    local v12 = {}
    local createElement_3 = React.createElement
    local Anchor = Popover.Anchor
    local createElement_4 = React.createElement
    local v13 = {Size = UDim2.new(0, v3.X, 0, v3.Y)}
    local v14 = {}
    local createElement_5 = React.createElement
    local v15 = {onActivated = v6}
    v15.text = if not u14.text then
        if not a1.placeholder then "" else a1.placeholder
    else
        if not (#u14.text > 0) then
            if not a1.placeholder then "" else a1.placeholder
        else
            u14.text
    v15.isDropdownError = a1.errorState
    v15.backgroundColorToken = a1.backgroundColorToken
    v15.height = a1.dropdownHeight
    v15.fixSizeToParent = a1.fixSizeToParent
    v15.chevronInset = a1.chevronInset
    v14.DropdownButton = createElement_5(SideModalDropdownButton, v15)
    v12.Anchor = createElement_3(Anchor, nil, createElement_4(View, v13, v14))
    local createElement_6 = React.createElement
    local Content = Popover.Content
    local v16 = {
        hasArrow = false,
        align = PopoverAlign.Center,
        side = PopoverSide.Bottom,
        selection = {Selectable = a1.focusValueOnOpen ~= true},
    }
    local v17 = {}
    local createElement_7 = React.createElement
    local v18 = {}
    local createElement_8 = React.createElement
    local v19 = {}
    local ModerationOverlay = if not u9 then
        FocusNavigableSurfaceIdentifierEnum.PopUp
    else
        FocusNavigableSurfaceIdentifierEnum.ModerationOverlay
    v19.surfaceIdentifier = ModerationOverlay
    v19.isIsolated = u9
    local v20 = {}
    v20[FocusNavigationEventNameEnum.NavigateBack] = {handler = InputHandlers.onRelease(u70)}
    v19.customEventHandlers = v20
    v18.AppFocusRoot = createElement_8(
        AppFocusRoot,
        v19,
        {
            React.createElement(
                ScrollView,
                {
                    gradientHeight = 15,
                    Size = UDim2.new(0, math.min(v2.X, v4.X), 0, (math.min(500, v2.Y - (a1.topOffset or 0), v4.Y))),
                    scroll = {
                        AutomaticCanvasSize = Enum.AutomaticSize.Y,
                        CanvasSize = UDim2.new(1, 0, 0, 0),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        scrollBarVisibility = ScrollBarVisibility.Always,
                    },
                },
                {
                    BaseMenu = React.createElement(
                        View,
                        {
                            tag = "auto-y col align-y-center gap-xsmall padding-xsmall",
                            Size = UDim2.new(0, v3.X + v1.Stroke.Standard * 2, 0, 0),
                            onAbsoluteSizeChanged = function(a1) -- Line: 258; upvalues: u31 (val); types: a1: userdata
                                u31(a1.AbsoluteSize)
                            end,
                            ref = v5,
                        },
                        v8
                    ),
                }
            ),
        }
    )
    v17.DropdownPopup = createElement_7(
        View,
        {tag = "auto-xy"},
        v18
    )
    v12.Content = createElement_6(Content, v16, v17)
    v11.Popover = createElement_2(
        Root,
        {isOpen = u9},
        v12
    )

    return createElement(v9, v10, v11)
end)