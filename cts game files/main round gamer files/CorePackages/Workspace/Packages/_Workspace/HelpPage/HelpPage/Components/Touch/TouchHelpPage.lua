-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.HelpPage.HelpPage.Components.Touch.TouchHelpPage
-- Decompile time: 22.08 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local useKeybinds = require(Parent_2.Hooks.useKeybinds)
local TouchControlsEnum = require(Parent_2.Enums.TouchControlsEnum)
local TouchAction = require(Parent_2.Components.Touch.TouchAction)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local Display = require(Parent.Display)
local Constants = require(Parent_2.Constants)
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local useDeviceOrientation = RobloxAppHooks.useDeviceOrientation
local DeviceOrientationMode = RobloxAppEnums.DeviceOrientationMode
local u52 = game:DefineFastFlag("TouchHelpPageResponsiveUnits", false)

local function getTapOrRotate(a1, a2, a3) -- Line: 26; types: a3: table
    assert(not (a3[a1] and a3[a2]), "Cannot assign a position to both tap and rotate simultaneously.")

    if a3[a1] then
        return a1
    end

    if a3[a2] then
        return a2
    end

    return nil
end

local u56 = React.memo(function(a1)
    -- Line: 62
    -- upvalues: useTokens (val), DeviceOrientationMode (val), React (val), View (val)
    -- types: a1: table
    local v1 = useTokens()
    local components = a1.components
    local v2 = a1.orientation == DeviceOrientationMode.Portrait

    local function createSideColumn(a1, a2, a3, a4)
        -- Line: 68
        -- upvalues: React (upval), View (upval)
        -- types: a1: string, a2: number
        return React.createElement(
            View,
            {
                tag = ("align-x-%* auto-x col flex-y-between size-0-full"):format(a1),
                LayoutOrder = a2,
            },
            {topComponent = a3, bottomComponent = a4}
        )
    end

    local v3 = createSideColumn(if not v2 then "left" else "center", 1, components.topLeftComponent, components.bottomLeftComponent)
    local v4 = createSideColumn(if not v2 then "right" else "center", 3, components.topRightComponent, components.bottomRightComponent)

    if v2 then
        return React.createElement(
            View,
            {tag = "auto-y flex-x-between row size-full-0"},
            {
                Inner = React.createElement(
                    View,
                    {
                        tag = "col flex-y-fill padding-y-large padding-x-xxlarge size-full",
                        LayoutOrder = 1,
                    },
                    {
                        TopRow = React.createElement(
                            View,
                            {tag = "auto-y size-full-0", LayoutOrder = 1},
                            {
                                Columns = React.createElement(
                                    View,
                                    {tag = "auto-y flex-x-between row size-full-0"},
                                    {LeftColumn = v3, RightColumn = v4}
                                ),
                                Center = React.createElement(
                                    View,
                                    {
                                        tag = "auto-xy",
                                        AnchorPoint = Vector2.new(0.5, 0.5),
                                        Position = UDim2.fromScale(0.5, 0.5),
                                    },
                                    {TopMid = components.topMidComponent}
                                ),
                            }
                        ),
                        BottomRow = React.createElement(
                            View,
                            {tag = "auto-y size-full-0", LayoutOrder = 2},
                            {
                                BottomMid = React.createElement(
                                    View,
                                    {
                                        tag = "align-x-center align-y-bottom auto-y padding-top-xxlarge row size-full-0",
                                        LayoutOrder = 4,
                                    },
                                    {bottomMid = components.bottomMidComponent}
                                ),
                            }
                        ),
                    }
                ),
            }
        )
    end

    return React.createElement(
        View,
        {
            tag = "auto-y flex-x-between row size-full-0",
            LayoutOrder = 1,
            padding = UDim2.fromOffset(v1.Margin.Large, v1.Margin.Small),
        },
        {
            leftColumn = v3,
            middleColumn = React.createElement(
                View,
                {tag = "align-x-center auto-x col flex-y-fill size-0-full", LayoutOrder = 2},
                {
                    topMidContainer = React.createElement(
                        View,
                        {tag = "align-y-center auto-x col size-0-full", LayoutOrder = 1},
                        {topMid = components.topMidComponent}
                    ),
                    bottomMidContainer = React.createElement(
                        View,
                        {tag = "align-y-bottom auto-xy col", LayoutOrder = 2},
                        {bottomMid = components.bottomMidComponent}
                    ),
                }
            ),
            rightColumn = v4,
        }
    )
end)

return React.memo(function()
    -- Line: 165
    -- upvalues: useDeviceOrientation (val), useKeybinds (val), React (val), UserGameSettings (val), Display (val)
    -- upvalues: TouchControlsEnum (val), TouchAction (val), View (val), u56 (val), Constants (val), u52 (val)
    local v1 = useDeviceOrientation()
    local controls = useKeybinds().controls
    local v2, u10 = React.useState(UserGameSettings.TouchMovementMode)
    local v3 = Display.GetDisplayStore(false).getViewportSize(false)

    React.useEffect(
        function() -- Line: 172; upvalues: UserGameSettings (upval), u10 (val)
            local u8 = (UserGameSettings:GetPropertyChangedSignal("TouchMovementMode")):Connect(function()
                -- Line: 173
                -- upvalues: u10 (upval), UserGameSettings (upval)
                u10(UserGameSettings.TouchMovementMode)
            end)
            return function() -- Line: 177; upvalues: u8 (val)
                u8:Disconnect()
            end
        end,
        {}
    )

    local u25 = v2 == Enum.TouchMovementMode.ClickToMove
    local v4 = {controls, v2}
    local v5 = React.useMemo(
        function() -- Line: 185; upvalues: controls (val), u25 (val)
            local tapToMoveInput
            local v1 = {}

            if controls == nil then
                return v1
            end

            local v2 = nil
            local v3 = nil

            for i, j in controls, v2, v3 do
                if j.touchInput ~= nil then
                    tapToMoveInput = if not u25 then
                        j.touchInput.thumbstickInput
                    else
                        j.touchInput.tapToMoveInput

                    for i2, v in ipairs(tapToMoveInput) do
                        assert(v1[v] == nil, "A touch input position cannot have multiple actions.")

                        v1[v] = j.label
                    end
                end
            end

            return v1
        end,
        v4
    )

    if controls == nil then
        return nil
    end

    local TopMidTap = TouchControlsEnum.TopMidTap
    local TopMidRotate = TouchControlsEnum.TopMidRotate

    assert(not (v5[TopMidTap] and v5[TopMidRotate]), "Cannot assign a position to both tap and rotate simultaneously.")

    local v6 = if not v5[TopMidTap] then
        if not v5[TopMidRotate] then nil else TopMidRotate
    else
        TopMidTap
    local TopRightTap = TouchControlsEnum.TopRightTap
    local TopRightRotate = TouchControlsEnum.TopRightRotate

    assert(not (v5[TopRightTap] and v5[TopRightRotate]), "Cannot assign a position to both tap and rotate simultaneously.")

    v4 = if not v5[TopRightTap] then
        if not v5[TopRightRotate] then nil else TopRightRotate
    else
        TopRightTap
    local BottomLeftTap = TouchControlsEnum.BottomLeftTap
    local BottomLeftRotate = TouchControlsEnum.BottomLeftRotate

    assert(not (v5[BottomLeftTap] and v5[BottomLeftRotate]), "Cannot assign a position to both tap and rotate simultaneously.")

    local v7 = if not v5[BottomLeftTap] then
        if not v5[BottomLeftRotate] then nil else BottomLeftRotate
    else
        BottomLeftTap
    local v8 = {}
    local v9 = v5[TouchControlsEnum.TopLeft]
        and React.createElement(
            TouchAction,
            {
                layoutOrder = 0,
                action = v5[TouchControlsEnum.TopLeft],
                touchInput = TouchControlsEnum.TopLeft,
            }
        )
        or React.createElement(View)
    v8.topLeftComponent = v9

    if not v7 then
        v9 = React.createElement(View)
    else
        local createElement_2 = React.createElement
        v9 = createElement_2(
            TouchAction,
            {layoutOrder = 1, action = v7 and v5[v7], touchInput = v7}
        )
            or React.createElement(View)
    end

    v8.bottomLeftComponent = v9

    if not v6 then
        v9 = React.createElement(View)
    else
        local createElement_3 = React.createElement
        v9 = createElement_3(
            TouchAction,
            {layoutOrder = 1, action = v6 and v5[v6], touchInput = v6}
        )
            or React.createElement(View)
    end

    v8.topMidComponent = v9
    v9 = v5[TouchControlsEnum.BottomMid]
        and React.createElement(
            TouchAction,
            {
                layoutOrder = 1,
                action = v5[TouchControlsEnum.BottomMid],
                touchInput = TouchControlsEnum.BottomMid,
            }
        )
        or React.createElement(View)
    v8.bottomMidComponent = v9

    if not v4 then
        v9 = React.createElement(View)
    else
        local createElement_5 = React.createElement
        v9 = createElement_5(
            TouchAction,
            {layoutOrder = 1, action = v4 and v5[v4], touchInput = v4}
        )
            or React.createElement(View)
    end

    v8.topRightComponent = v9
    v9 = v5[TouchControlsEnum.BottomRight]
        and React.createElement(
            TouchAction,
            {
                layoutOrder = 2,
                action = v5[TouchControlsEnum.BottomRight],
                touchInput = TouchControlsEnum.BottomRight,
            }
        )
        or React.createElement(View)
    v8.bottomRightComponent = v9
    v9 = React.createElement(
        u56,
        {components = v8, orientation = v1}
    )
    local BIG_SCREEN_OFFSET = Constants.HELP_PAGE.TOUCH_OFFSETS.BIG_SCREEN_OFFSET

    if v3.X < Constants.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_X
        or v3.Y < Constants.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_CUTOFF_Y then
        BIG_SCREEN_OFFSET = Constants.HELP_PAGE.TOUCH_OFFSETS.SMALL_SCREEN_OFFSET
    end

    local createElement_8 = React.createElement
    local v10 = {ClipsDescendants = true}
    local v11 = if not u52 then
        UDim2.new(1, 0, 0, v3.Y - BIG_SCREEN_OFFSET)
    else
        UDim2.fromScale(1, 1)
    v10.Size = v11

    return createElement_8(
        View,
        v10,
        {pageComponent = v9}
    )
end)