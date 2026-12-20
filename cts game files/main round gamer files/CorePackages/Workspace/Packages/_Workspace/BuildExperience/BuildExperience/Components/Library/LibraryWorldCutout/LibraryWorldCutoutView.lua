-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryWorldCutout.LibraryWorldCutoutView
-- Decompile time: 7.31 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local isTapRelease = require(script.Parent.isTapRelease)
local u27 = UDim2.new(1, 0, 0, 100000)
local u28 = {AspectRatio = 1.7777777777777777, DominantAxis = Enum.DominantAxis.Width}

local function useScreenHeight(a1) -- Line: 23; upvalues: React (val); types: a1: userdata?
    local v1, u5 = React.useState(0)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 25; upvalues: a1 (val), u5 (val)
            local u6 = if a1 == nil then nil else a1:FindFirstAncestorWhichIsA("LayerCollector")

            if u6 == nil then
                return nil
            end

            u5(u6.AbsoluteSize.Y)

            local u20 = (u6:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                -- Line: 31
                -- upvalues: u5 (upval), u6 (val)
                u5(u6.AbsoluteSize.Y)
            end)

            return function() -- Line: 34; upvalues: u20 (val)
                u20:Disconnect()
            end
        end,
        v2
    )

    return v1
end

return function(a1)
    -- Line: 53
    -- upvalues: Foundation (val), React (val), useScreenHeight (val), isTapRelease (val), View (val), Skeleton (val)
    -- upvalues: Radius (val), Text (val), u27 (val), u28 (val)
    local v1 = Foundation.Hooks.useTokens()
    local v2 = UDim.new(0, a1.inset)
    local u12 = React.useRef(nil)
    local v3, v4 = React.useState(nil)
    local v5 = useScreenHeight(v3)
    local v6 = if not (v5 > 0) then 800 else math.min(800, (math.floor(v5 * 0.5 * 16 / 9)))
    local onActivated = a1.onActivated
    local v7 = {onActivated}
    local v8 = React.useCallback(
        function(a1, a2)
            -- Line: 63
            -- upvalues: u12 (val), isTapRelease (upval), onActivated (val)
            -- types: a1: userdata?, a2: userdata?
            local current = u12.current
            u12.current = nil

            if isTapRelease(current, a2) then
                onActivated()
            end
        end,
        v7
    )
    local v9 = React.useCallback(
        function(a1, a2) -- Line: 70; upvalues: u12 (val); types: a1: userdata, a2: userdata
            if a2.UserInputType == Enum.UserInputType.Touch
                or a2.UserInputType == Enum.UserInputType.MouseButton1 then
                u12.current = a2.Position
            end
        end,
        {}
    )
    local createElement = React.createElement
    local v10 = {
        tag = "col gap-large size-full-0 auto-y",
        testId = "Library.WorldCutout",
        LayoutOrder = a1.LayoutOrder,
    }
    local v11 = {}
    local createElement_2 = React.createElement
    local v12 = {}
    local v13 = if not a1.isLoading then
        React.createElement(
            Text,
            {
                tag = "auto-xy text-heading-small text-align-x-left content-emphasis",
                testId = "Library.WorldCutout.Title",
                Text = a1.title,
            }
        )
    else
        React.createElement(
            Skeleton,
            {
                testId = "Library.WorldCutout.TitleSkeleton",
                Size = UDim2.fromOffset(v1.Size.Size_2800, v1.Size.Size_600),
                radius = Radius.Small,
            }
        )
    v12.Title = v13
    v11.Header = createElement_2(
        View,
        {
            LayoutOrder = 1,
            tag = "row align-y-center size-full-600",
            testId = "Library.WorldCutout.Header",
            padding = {left = v2, right = v2},
        },
        v12
    )
    local createElement_5 = React.createElement
    local v14 = {
        LayoutOrder = 2,
        tag = "size-full-0 auto-y",
        padding = {left = v2, right = v2},
        ref = v4,
        sizeConstraint = {MaxSize = Vector2.new(v6 + 2 * a1.inset, (1 / 0))},
    }
    v12 = {}
    v13 = if not a1.isLoading then
        React.createElement(
            View,
            {
                tag = "radius-medium",
                testId = "Library.WorldCutout.Window",
                Size = u27,
                aspectRatio = u28,
                backgroundStyle = {Transparency = 1},
                onActivated = v8,
                selection = {Selectable = true},
                stateLayer = {affordance = Foundation.Enums.StateLayerAffordance.None},
                ref = a1.onRectChanged,
                onAbsolutePositionChanged = a1.onRectChanged,
                onAbsoluteSizeChanged = a1.onRectChanged,
            },
            {
                PressTracker = React.createElement(
                    "Frame",
                    {
                        BackgroundTransparency = 1,
                        Size = UDim2.fromScale(1, 1),
                        [React.Event.InputBegan] = v9,
                    }
                ),
            }
        )
    else
        React.createElement(
            View,
            {testId = "Library.WorldCutout.Skeleton", Size = u27, aspectRatio = u28},
            {
                Skeleton = React.createElement(
                    Skeleton,
                    {radius = Radius.Medium}
                ),
            }
        )
    v12.Window = v13
    v11.Cell = createElement_5(View, v14, v12)

    return createElement(View, v10, v11)
end