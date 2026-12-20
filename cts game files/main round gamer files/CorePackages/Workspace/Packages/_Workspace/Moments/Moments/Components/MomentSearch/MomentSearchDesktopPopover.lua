-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentSearch.MomentSearchDesktopPopover
-- Decompile time: 6.25 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local MomentsCommon = require(Parent.MomentsCommon)
local View = Foundation.View
local Enums = Foundation.Enums
local usePreferences = Foundation.Hooks.usePreferences
local u22 = {dampingRatio = 0.9, frequency = 6}

return function(a1)
    -- Line: 40
    -- upvalues: Foundation (val), usePreferences (val), MomentsCommon (val), ReactOtter (val), React (val), u22 (val)
    -- upvalues: View (val), Enums (val)
    -- types: a1: table
    local u4 = Foundation.Hooks.useTokens()
    local reducedMotion = usePreferences().reducedMotion
    local v1 = MomentsCommon.Hooks.useScreenSize()
    local Size_1200 = u4.Size.Size_1200
    local Size_600 = u4.Size.Size_600
    local Size_600_2 = u4.Size.Size_600
    local Size_900 = u4.Size.Size_900
    local u32 = math.clamp(v1.X * 0.625, math.min(712, (math.max(0, v1.X - Size_1200))), 1500)
    local v2 = u4.Size.Size_200 + u4.Size.Size_600
    local v3 = math.max(72, v1.Y - Size_600 - Size_600_2)
    local v4 = (a1.contentHeight or 0) + v2
    local u56 = if not a1.fillAvailable then
        math.clamp(math.max(v4, 72), 72, v3)
    else
        v3
    local v5, u61 = ReactOtter.useAnimatedBinding(72)
    local v6 = {u56, reducedMotion, u61}

    React.useEffect(
        function() -- Line: 64; upvalues: reducedMotion (val), u61 (val), ReactOtter (upval), u56 (val), u22 (upval)
            if reducedMotion then
                u61(ReactOtter.instant(u56))
                return
            end

            u61(ReactOtter.spring(u56, u22))
        end,
        v6
    )

    local v7, u76 = ReactOtter.useAnimatedBinding(0)
    local v8 = {reducedMotion, u76}

    React.useEffect(
        function() -- Line: 73; upvalues: reducedMotion (val), u76 (val), ReactOtter (upval), u22 (upval)
            if reducedMotion then
                u76(ReactOtter.instant(1))
                return
            end

            u76(ReactOtter.spring(1, u22))
        end,
        v8
    )

    return React.createElement(
        View,
        {tag = "size-full", testId = "--moments-search-desktop-popover"},
        {
            Scrim = React.createElement(
                View,
                {
                    tag = "size-full",
                    ZIndex = 1,
                    testId = "--moments-search-desktop-scrim",
                    backgroundStyle = v7:map(function(a1) -- Line: 84; upvalues: u4 (val); types: a1: number
                        local Scrim = u4.Color.Common.Scrim
                        return {
                            Color3 = Scrim.Color3,
                            Transparency = 1 - (1 - Scrim.Transparency) * a1,
                        }
                    end),
                    onActivated = a1.onDismiss,
                    stateLayer = {affordance = Enums.StateLayerAffordance.None},
                }
            ),
            Panel = React.createElement(
                View,
                {
                    ZIndex = 2,
                    testId = "--moments-search-desktop-panel",
                    Position = UDim2.new(0.5, 0, 0, Size_600),
                    Size = v5:map(function(a1) -- Line: 81; upvalues: u32 (val); types: a1: number
                        return UDim2.fromOffset(u32, a1)
                    end),
                    padding = {
                        top = UDim.new(0, u4.Size.Size_200),
                        left = UDim.new(0, Size_900),
                        right = UDim.new(0, Size_900),
                        bottom = UDim.new(0, u4.Size.Size_600),
                    },
                    tag = {
                        ["shadow-raised-100"] = true,
                        ["anchor-top-center"] = true,
                        ["radius-large"] = true,
                        clip = true,
                        ["bg-surface-0"] = true,
                    },
                },
                {
                    ClickSink = React.createElement(
                        View,
                        {
                            tag = "size-full",
                            ZIndex = 0,
                            onActivated = function() -- Line: 129
                            end,
                            stateLayer = {affordance = Enums.StateLayerAffordance.None},
                        }
                    ),
                    Body = React.createElement(
                        View,
                        {tag = "size-full col", ZIndex = 1},
                        a1.children
                    ),
                }
            ),
        }
    )
end