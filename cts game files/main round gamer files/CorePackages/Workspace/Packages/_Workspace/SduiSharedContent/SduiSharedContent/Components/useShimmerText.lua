-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedContent.SduiSharedContent.Components.useShimmerText
-- Decompile time: 5.54 ms

local Parent = script:FindFirstAncestor("SduiSharedContent").Parent
local React = require(Parent.React)
local ReactUtils = require(Parent.ReactUtils)
local Foundation = require(Parent.Foundation)

require(Parent.SduiCompat)

local usePreferences = Foundation.Hooks.usePreferences
local usePulseBinding = Foundation.Hooks.usePulseBinding
local useTokens = Foundation.Hooks.useTokens
local useClock = ReactUtils.useClock
local u29 = Color3.new(1, 1, 1)

local function generateShimmerGradient(a1) -- Line: 37; types: a1: userdata
    local v1 = a1:Lerp(Color3.new(0, 0, 0), 0.2)
    return ColorSequence.new({
        ColorSequenceKeypoint.new(0, a1),
        ColorSequenceKeypoint.new(0.25, v1),
        ColorSequenceKeypoint.new(0.5, (a1:Lerp(Color3.new(1, 1, 1), 0.8))),
        ColorSequenceKeypoint.new(0.75, v1),
        (ColorSequenceKeypoint.new(1, a1)),
    })
end

return function(a1)
    -- Line: 50
    -- upvalues: usePreferences (val), useTokens (val), useClock (val), usePulseBinding (val), React (val)
    -- upvalues: generateShimmerGradient (val), u29 (val)
    -- types: a1: table
    local v1 = usePreferences()
    local v2 = useTokens()
    local v3 = useClock()
    local v4 = usePulseBinding(0.75)
    local u15 = if a1.animationSpeed == nil then 0.75 else math.max(a1.animationSpeed, 0)
    local gradientOffset = if a1.gradientOffset == nil then
        1.05
    else
        if not (0 < a1.gradientOffset) then 1.05 else a1.gradientOffset
    local Default = v2.Color.Content.Default
    local v5 = a1.textStyle or Default
    local Color3_2 = v5.Color3

    if not Color3_2 then
        Color3_2 = Default.Color3
    end

    local Transparency = v5.Transparency

    if not Transparency then
        Transparency = Default.Transparency
    end

    local v6 = {Color3_2}
    local v7 = React.useMemo(
        function() -- Line: 67; upvalues: generateShimmerGradient (upval), Color3_2 (val)
            return generateShimmerGradient(Color3_2)
        end,
        v6
    )

    if a1.isShimmerEnabled == false then
        return {children = a1.children, textStyle = a1.textStyle}
    end

    if v1.reducedMotion then
        return {
            children = a1.children,
            textStyle = v4:map(function(a1) -- Line: 81; upvalues: Color3_2 (val), Transparency (val); types: a1: number
                return {
                    Color3 = Color3_2,
                    Transparency = math.min(Transparency + a1 * 0.1, 1),
                }
            end),
        }
    end

    return {
        children = {
            Content = React.createElement(React.Fragment, nil, a1.children),
            ShimmerGradient = React.createElement(
                "UIGradient",
                {
                    Rotation = 15,
                    Color = v7,
                    Offset = v3:map(function(a1) -- Line: 95; upvalues: u15 (val), gradientOffset (val); types: a1: number
                        return Vector2.new(a1 * u15 % gradientOffset - gradientOffset / 2, 0)
                    end),
                }
            ),
        },
        textStyle = {Color3 = u29, Transparency = Transparency},
    }
end