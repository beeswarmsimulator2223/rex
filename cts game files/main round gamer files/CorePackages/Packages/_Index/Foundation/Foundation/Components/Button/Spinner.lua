-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Button.Spinner
-- Decompile time: 6.28 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local React = require(Parent.React)
local isPluginSecurity = require(Foundation.Utility.isPluginSecurity)
local Motion = require(Parent.Motion)
local useMotion = Motion.useMotion
local usePresence = Motion.usePresence
local useSpinnerMotionStates = require(script.Parent.useSpinnerMotionStates)
local Flags = require(Foundation.Utility.Flags)
local Image = require(Foundation.Components.Image)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useRotation = require(Foundation.Utility.useRotation)
local withDefaults = require(Foundation.Utility.withDefaults)

local function IconSpinner(a1) -- Line: 26; upvalues: useRotation (val), React (val), Image (val); types: a1: table
    return React.createElement(
        Image,
        {
            Image = "icons/status/loading_large",
            tag = "position-center-center anchor-center-center size-full-full",
            imageStyle = a1.style,
            Rotation = useRotation(2),
            testId = a1.testId,
        },
        {
            UIScale = React.createElement(
                "UIScale",
                {Scale = a1.scale}
            ),
        }
    )
end

local u48 = {}
local v1 = Path2DControlPoint.new(UDim2.fromScale(1, 0.5), UDim2.fromScale(0, 0.25), UDim2.fromScale(0, -0.25))
local v2 = Path2DControlPoint.new(UDim2.fromScale(0.5, 0), UDim2.fromScale(0.25, 0), UDim2.fromScale(-0.25, 0))
local v3 = Path2DControlPoint.new(UDim2.fromScale(0, 0.5), UDim2.fromScale(0, -0.33), UDim2.fromScale(0, 0.33))
local new_4 = Path2DControlPoint.new
local v4 = UDim2.fromScale(0.5, 1)
local v5 = UDim2.fromScale(-0.25, 0)
u48[1] = v1
u48[2] = v2
u48[3] = v3
u48[4] = new_4(v4, v5, UDim2.fromScale(0.25, 0))

local function Path2DSpinner(a1)
    -- Line: 50
    -- upvalues: React (val), useRotation (val), u48 (val), View (val), isPluginSecurity (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local v1 = useRotation(2)

    React.useEffect(
        function() -- Line: 54; upvalues: u4 (val), u48 (upval)
            local current = u4.current

            if current ~= nil then
                current:SetControlPoints(u48)
            end
        end,
        {}
    )

    return React.createElement(
        View,
        {
            tag = "position-center-center anchor-center-center size-full",
            Rotation = v1,
            testId = a1.testId,
        },
        {
            Circle = React.createElement(
                "Path2D",
                {
                    Closed = false,
                    ref = u4,
                    Color3 = a1.style:map(function(a1) -- Line: 69
                        return a1.Color3
                    end),
                    Transparency = if not isPluginSecurity() then
                        nil
                    else
                        a1.style:map(function(a1) -- Line: 73
                            return a1.Transparency
                        end),
                    Thickness = a1.Thickness,
                }
            ),
            UIScale = React.createElement(
                "UIScale",
                {Scale = a1.scale}
            ),
        }
    )
end

local u106 = {style = {}}

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 95
        -- upvalues: withDefaults (val), u106 (val), useSpinnerMotionStates (val), useMotion (val), usePresence (val)
        -- upvalues: React (val), View (val), Flags (val), Path2DSpinner (val), IconSpinner (val)
        -- types: a1: table
        local v1 = withDefaults(a1, u106)
        local u7 = useSpinnerMotionStates()
        local v2, u11 = useMotion(u7.Default)
        local u13 = usePresence()
        local useEffect = React.useEffect
        local v3 = {u13.isPresent}

        useEffect(
            function() -- Line: 103; upvalues: u13 (val), u11 (val), u7 (val)
                if u13.isPresent then
                    u11(u7.Loading)
                    return
                end

                u11(
                    u7.Default,
                    {onAnimationComplete = u13.onExitComplete}
                )
            end,
            v3
        )

        return React.createElement(
            View,
            {tag = "position-center-center anchor-center-center", Size = v1.Size, ref = a2},
            {
                Spinner = React.createElement(
                    if not Flags.FoundationUsePath2DSpinner then IconSpinner else Path2DSpinner,
                    {
                        scale = v2.scale,
                        style = React.joinBindings({style = v1.style, transparency = v2.transparency}):map(function(a1)
                            -- Line: 123
                            return {
                                Color3 = a1.style.Color3,
                                Transparency = a1.style.Transparency + a1.transparency / 2,
                            }
                        end),
                        Thickness = math.max(math.floor(v1.Size.X.Offset / 8), 1),
                        testId = v1.testId,
                    }
                ),
            }
        )
    end)
)