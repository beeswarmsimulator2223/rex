-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.PlayerContextualMenuView
-- Decompile time: 41.68 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local ContextActionService = game:GetService("ContextActionService")
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local Foundation = require(Parent.Foundation)
local View = Foundation.View
local Divider = Foundation.Divider
local useTokens = Foundation.Hooks.useTokens
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local PlayerContextualMenuStore = require(Parent_2.Common.PlayerContextualMenuStore)
local PlayerContextMenuHeader = require(Parent_2.Components.Presentation.PlayerContextMenuHeader)
local MenuActionRow = require(Parent_2.Components.Presentation.MenuActionRow)
local usePreferredBackgroundStyle = require(Parent_2.Hooks.usePreferredBackgroundStyle)
local Constants = require(Parent_2.Common.Constants)
local useSlideOpenCloseAnimation_2 = require(Parent_2.Hooks.useSlideOpenCloseAnimation)
local useSlideOpenCloseAnimation = useSlideOpenCloseAnimation_2.useSlideOpenCloseAnimation
local MENU_SLIDE_CONFIG = useSlideOpenCloseAnimation_2.MENU_SLIDE_CONFIG
local MENU_ZOOM_CLOSED_SCALE = useSlideOpenCloseAnimation_2.MENU_ZOOM_CLOSED_SCALE
local u64 = {Transparency = 1}
u64.Color3 = Color3.new(0, 0, 0)
local u70 = {affordance = StateLayerAffordance.None}

local function u72() -- Line: 35
end

local function isPositionInsideGuiObject(a1, a2) -- Line: 37; types: a1: userdata, a2: vector
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v1 = false

    if AbsolutePosition.X <= a2.X then
        v1 = false

        if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
            v1 = false

            if AbsolutePosition.Y <= a2.Y then
                v1 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    return v1
end

local function isPositionOnMenu(a1, a2) -- Line: 47; types: a1: userdata, a2: vector
    local AbsolutePosition_2, AbsoluteSize_2, v1
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v2 = false

    if AbsolutePosition.X <= a2.X then
        v2 = false

        if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
            v2 = false

            if AbsolutePosition.Y <= a2.Y then
                v2 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    if v2 then
        return true
    end

    local v3 = a2

    for i, j in a1:GetDescendants() do
        if j:IsA("GuiObject") and j.Visible then
            AbsolutePosition_2 = j.AbsolutePosition
            AbsoluteSize_2 = j.AbsoluteSize
            v1 = false

            if AbsolutePosition_2.X <= v3.X then
                v1 = false

                if v3.X <= AbsolutePosition_2.X + AbsoluteSize_2.X then
                    v1 = false

                    if AbsolutePosition_2.Y <= v3.Y then
                        v1 = v3.Y <= AbsolutePosition_2.Y + AbsoluteSize_2.Y
                    end
                end
            end

            if v1 then
                return true
            end
        end
    end

    return false
end

local function isPositionOnRow(a1, a2) -- Line: 64; types: a1: userdata, a2: vector
    local AbsolutePosition_2, AbsoluteSize_2, v1, v2
    local AbsolutePosition = a1.AbsolutePosition
    local AbsoluteSize = a1.AbsoluteSize
    local v3 = false

    if AbsolutePosition.X <= a2.X then
        v3 = false

        if a2.X <= AbsolutePosition.X + AbsoluteSize.X then
            v3 = false

            if AbsolutePosition.Y <= a2.Y then
                v3 = a2.Y <= AbsolutePosition.Y + AbsoluteSize.Y
            end
        end
    end

    if not v3 then
        return false
    end

    local Parent = a1.Parent
    local v4 = a2

    while Parent ~= nil do
        if not Parent:IsA("GuiObject") then
            break
        end

        v1 = Parent

        if v1.ClipsDescendants then
            AbsolutePosition_2 = v1.AbsolutePosition
            AbsoluteSize_2 = v1.AbsoluteSize
            v2 = false

            if AbsolutePosition_2.X <= v4.X then
                v2 = false

                if v4.X <= AbsolutePosition_2.X + AbsoluteSize_2.X then
                    v2 = false

                    if AbsolutePosition_2.Y <= v4.Y then
                        v2 = v4.Y <= AbsolutePosition_2.Y + AbsoluteSize_2.Y
                    end
                end
            end

            if not v2 then
                return false
            end
        end

        Parent = v1.Parent
    end

    return true
end

local function isGamepad() -- Line: 82; upvalues: UserInputService (val)
    return UserInputService:GetLastInputType().Name:find("Gamepad") ~= nil
end

return React.memo(function(a1)
    -- Line: 86
    -- upvalues: SignalsReact (val), PlayerContextualMenuStore (val), useTokens (val), usePreferredBackgroundStyle (val)
    -- upvalues: React (val), useSlideOpenCloseAnimation (val), MENU_SLIDE_CONFIG (val), UserInputService (val)
    -- upvalues: ContextActionService (val), isPositionOnMenu (val), isPositionOnRow (val), GuiService (val)
    -- upvalues: MENU_ZOOM_CLOSED_SCALE (val), PlayerContextMenuHeader (val), Divider (val), MenuActionRow (val)
    -- upvalues: Constants (val), View (val), u64 (val), u72 (val), u70 (val)
    -- types: a1: table
    local v1, v2
    local v3 = SignalsReact.useSignalState(PlayerContextualMenuStore.getMenuData)
    local u411 = useTokens()
    local v4 = usePreferredBackgroundStyle(u411.Color.OverMedia.OverMedia_100)
    local v5 = React.useRef(v3)

    if v3 ~= nil then
        v5.current = v3
    end

    local UserId = if not v3 then nil else v3.player.UserId
    local u420 = useSlideOpenCloseAnimation(v3 ~= nil, MENU_SLIDE_CONFIG, UserId)
    local u293 = v3 ~= nil
    local u424 = React.useRef(nil)
    local u426 = React.useRef(nil)
    local contextActionServiceOverride = a1.contextActionServiceOverride
    local isGamepadOverride = if a1.isGamepadOverride == nil then
        UserInputService:GetLastInputType().Name:find("Gamepad") ~= nil
    else
        a1.isGamepadOverride
    local useEffect = React.useEffect
    local v6 = {u293, a1.isSmallTouchDevice, contextActionServiceOverride}

    useEffect(
        function()
            -- Line: 124
            -- upvalues: a1 (val), u293 (val), contextActionServiceOverride (val), ContextActionService (upval)
            -- upvalues: PlayerContextualMenuStore (upval)
            if a1.isSmallTouchDevice and u293 then
                local u4 = contextActionServiceOverride

                if not u4 then
                    u4 = ContextActionService
                end

                local ButtonB = Enum.KeyCode.ButtonB
                u4:BindCoreAction(
                    "RbxPlayerListReskinGamepadMenuClose",
                    function(a1, a2, a3) -- Line: 129; upvalues: PlayerContextualMenuStore (upval)
                        if a2 ~= Enum.UserInputState.Begin then
                            return Enum.ContextActionResult.Pass
                        end

                        PlayerContextualMenuStore.closeContextMenu()

                        return Enum.ContextActionResult.Sink
                    end,
                    false,
                    ButtonB
                )

                return function() -- Line: 136; upvalues: u4 (val)
                    u4:UnbindCoreAction("RbxPlayerListReskinGamepadMenuClose")
                end
            end

            return function() -- Line: 126
            end
        end,
        v6
    )

    local userInputServiceOverride = a1.userInputServiceOverride
    local useEffect_2 = React.useEffect
    local v7 = {u293, userInputServiceOverride, a1.isSmallTouchDevice}

    useEffect_2(
        function()
            -- Line: 144
            -- upvalues: u293 (val), userInputServiceOverride (val), UserInputService (upval), u424 (val)
            -- upvalues: isPositionOnMenu (upval), a1 (val), PlayerContextualMenuStore (upval), isPositionOnRow (upval)
            if not u293 then
                return function() -- Line: 146
                end
            end

            local u9 = (userInputServiceOverride or UserInputService).InputBegan:Connect(function(a1_2)
                -- Line: 149
                -- upvalues: u424 (upval), isPositionOnMenu (upval), a1 (upval), PlayerContextualMenuStore (upval)
                -- upvalues: isPositionOnRow (upval)
                local UserInputType = a1_2.UserInputType

                if UserInputType ~= Enum.UserInputType.Touch
                    and UserInputType ~= Enum.UserInputType.MouseButton1 then
                    return
                end

                local current = u424.current

                if current ~= nil and isPositionOnMenu(current, a1_2.Position) then
                    return
                end

                if not a1.isSmallTouchDevice then
                    local v1 = PlayerContextualMenuStore.getAnchorRow()

                    if v1 ~= nil and isPositionOnRow(v1, a1_2.Position) then
                        return
                    end
                end

                PlayerContextualMenuStore.closeContextMenu()
            end)

            return function() -- Line: 169; upvalues: u9 (val)
                u9:Disconnect()
            end
        end,
        v7
    )

    local useEffect_3 = React.useEffect
    v7 = {u293, a1.isSmallTouchDevice, isGamepadOverride}

    useEffect_3(
        function()
            -- Line: 174
            -- upvalues: a1 (val), u293 (val), isGamepadOverride (val), u426 (val), GuiService (upval)
            if a1.isSmallTouchDevice and u293 and isGamepadOverride then
                if u426.current then
                    GuiService.SelectedCoreObject = u426.current
                end

                return function() -- Line: 181
                end
            end

            return function() -- Line: 176
            end
        end,
        v7
    )

    local useMemo = React.useMemo
    v7 = {a1.isSmallTouchDevice, u420.offset}
    local v8 = useMemo(
        function() -- Line: 184; upvalues: a1 (val), u420 (val), MENU_ZOOM_CLOSED_SCALE (upval)
            if not a1.isSmallTouchDevice then
                return nil
            end

            return u420.offset:map(function(a1)
                -- Line: 188
                -- upvalues: MENU_ZOOM_CLOSED_SCALE (upval)
                -- types: a1: number
                return 1 + (MENU_ZOOM_CLOSED_SCALE - 1) * a1
            end)
        end,
        v7
    )
    local useMemo_2 = React.useMemo
    local v9 = {
        a1.isSmallTouchDevice,
        u420.offset,
        u411.Color.Stroke.Default.Transparency,
    }
    v6 = useMemo_2(
        function() -- Line: 193; upvalues: a1 (val), u411 (val), u420 (val)
            if not a1.isSmallTouchDevice then
                return nil
            end

            local Transparency = u411.Color.Stroke.Default.Transparency

            return u420.offset:map(function(a1) -- Line: 198; upvalues: Transparency (val); types: a1: number
                return Transparency + (1 - Transparency) * a1
            end)
        end,
        v9
    )

    if not u420.shouldMount then
        return nil
    end

    local current = v5.current

    if current == nil then
        return nil
    end

    local anchorPosition = current.anchorPosition
    local v10 = Vector2.new(0.5, 0.5)
    local v11 = UDim2.fromScale(0.5, 0.5)

    if not a1.isSmallTouchDevice and anchorPosition ~= nil then
        v10 = Vector2.new(1, 0)
        v11 = UDim2.fromOffset(anchorPosition.X - 8, anchorPosition.Y)
    end

    local v12 = {
        Header = React.createElement(
            PlayerContextMenuHeader,
            {layoutOrder = 1, header = current.header, player = current.player}
        ),
    }
    v12.HeaderDivider = React.createElement(
        Divider,
        {LayoutOrder = 2}
    )

    for i, v in ipairs(current.items) do
        v2 = ("Action_%*"):format((tostring(v.key)))
        v12[v2] = (React.createElement(
            MenuActionRow,
            {
                item = v,
                layoutOrder = 2 + i,
                isInteractable = u293,
                rowRef = if i ~= 1 then nil else u426,
            }
        ))
    end

    local v13 = Constants.CONTEXT_MENU_WIDTH * u411.Config.UI.Scale

    if a1.isSmallTouchDevice then
        v1 = table.clone(v12)
        v1.UIScale = React.createElement(
            "UIScale",
            {Scale = v8}
        )
        v1.UIStroke = React.createElement(
            "UIStroke",
            {
                ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
                Color = u411.Color.Stroke.Default.Color3,
                Transparency = v6,
                Thickness = u411.Stroke.Standard,
            }
        )
    else
        v1 = {
            SlideOffset = React.createElement(
                View,
                {
                    tag = "col align-x-left gap-xxsmall auto-y padding-small stroke-standard stroke-default radius-large",
                    Position = u420.position,
                    Size = UDim2.fromOffset(v13, 0),
                    backgroundStyle = v4,
                },
                v12
            ),
        }
    end

    local createElement_5 = React.createElement
    local v14 = {
        ZIndex = 10,
        tag = "size-full",
        backgroundStyle = u64,
        selection = Constants.NOT_SELECTABLE,
    }
    v2 = {}
    local createElement_6 = React.createElement
    local v15 = {tag = "size-full", ZIndex = 1, backgroundStyle = u64}
    v15.onActivated = if not a1.isSmallTouchDevice then nil else if not u293 then nil else u72
    v15.stateLayer = u70
    v15.selection = Constants.NOT_SELECTABLE
    v2.Backdrop = createElement_6(View, v15)
    local createElement_7 = React.createElement
    v15 = {
        ZIndex = 2,
        Visible = true,
        testId = "player-context-menu",
        AnchorPoint = v10,
        Position = v11,
        Size = UDim2.fromOffset(v13, 0),
        ref = u424,
    }
    v15.GroupTransparency = if not a1.isSmallTouchDevice then nil else u420.offset
    v15.selectionGroup = if not a1.isSmallTouchDevice then
        nil
    else
        if not u293 then nil else Constants.CONSOLE_FOCUS_ISOLATE
    v15.selection = Constants.NOT_SELECTABLE
    v15.tag = {
        ["auto-y clip"] = not a1.isSmallTouchDevice,
        ["col align-x-left gap-xxsmall auto-y padding-small radius-large"] = a1.isSmallTouchDevice,
    }
    v15.backgroundStyle = if not a1.isSmallTouchDevice then nil else v4
    v15.onActivated = if not a1.isSmallTouchDevice then u72 else nil
    v15.stateLayer = if not a1.isSmallTouchDevice then u70 else nil
    v2.Menu = createElement_7(View, v15, v1)

    return createElement_5(View, v14, v2)
end)