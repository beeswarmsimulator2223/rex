-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.CarouselIndicator.Dot
-- Decompile time: 5.63 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.Otter)

local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local StateLayerMode = require(Foundation.Enums.StateLayerMode)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 25
        -- upvalues: useTokens (val), ReactOtter (val), React (val), StateLayerMode (val), View (val)
        local v1 = useTokens()
        local Contrast = v1.Color.System.Contrast
        local u10 = if not a1.isActive then 0.78 else Contrast.Transparency or 0
        local v2 = UDim.new(0, v1.Radius.Circle)
        local v3, u22 = ReactOtter.useAnimatedBinding(a1.scale)
        local v4, u28 = ReactOtter.useAnimatedBinding(u10)
        local useEffect = React.useEffect
        local v5 = {a1.scale, a1.scaleEaseConfig}

        useEffect(
            function() -- Line: 34; upvalues: u22 (val), ReactOtter (upval), a1 (val)
                u22(ReactOtter.ease(a1.scale, a1.scaleEaseConfig))
            end,
            v5
        )

        local useMemo = React.useMemo
        v5 = {
            a1.Selectable,
            a1.NextSelectionUp,
            a1.NextSelectionDown,
            a1.NextSelectionLeft,
            a1.NextSelectionRight,
        }
        local v6 = useMemo(
            function() -- Line: 39; upvalues: a1 (val)
                return {
                    Selectable = a1.Selectable,
                    NextSelectionUp = a1.NextSelectionUp,
                    NextSelectionDown = a1.NextSelectionDown,
                    NextSelectionLeft = a1.NextSelectionLeft,
                    NextSelectionRight = a1.NextSelectionRight,
                }
            end,
            v5
        )
        local useCallback = React.useCallback
        local v7 = {a1.isActive, a1.onActivated, a1.page}
        local v8 = useCallback(
            function() -- Line: 57; upvalues: a1 (val)
                if a1.onActivated ~= nil and not a1.isActive then
                    a1.onActivated(a1.page)
                end
            end,
            v7
        )
        local useMemo_2 = React.useMemo
        local v9 = {a1.isActive}
        v5 = useMemo_2(
            function() -- Line: 65; upvalues: a1 (val), StateLayerMode (upval)
                local v1 = {}
                local Inverse = if not a1.isActive then
                    StateLayerMode.Default
                else
                    StateLayerMode.Inverse
                v1.mode = Inverse

                return v1
            end,
            v9
        )
        local useEffect_2 = React.useEffect
        local v10 = {u10, a1.colorEaseConfig}

        useEffect_2(
            function() -- Line: 71; upvalues: u28 (val), ReactOtter (upval), u10 (val), a1 (val)
                u28(ReactOtter.ease(u10, a1.colorEaseConfig))
            end,
            v10
        )

        return React.createElement(
            View,
            {
                LayoutOrder = a1.LayoutOrder,
                Size = UDim2.fromOffset(a1.maxSize, a1.maxSize),
                backgroundStyle = v4:map(function(a1) -- Line: 78; upvalues: Contrast (val)
                    return {Color3 = Contrast.Color3, Transparency = a1}
                end),
                cornerRadius = v2,
                onActivated = if not a1.onActivated then nil else v8,
                selection = v6,
                stateLayer = v5,
                ref = a2,
                testId = a1.testId,
                scale = v3,
            }
        )
    end)
)