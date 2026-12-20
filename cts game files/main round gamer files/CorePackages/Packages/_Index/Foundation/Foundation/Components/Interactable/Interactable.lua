-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Interactable.Interactable
-- Decompile time: 6.66 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent
local Dash = require(Parent.Dash)
local React = require(Parent.React)

require(Foundation.Components.Types)

local blendColors = require(Foundation.Utility.blendColors)
local getOriginalBackgroundStyle = require(script.Parent.getOriginalBackgroundStyle)
local getStateLayerStyle = require(script.Parent.getStateLayerStyle)
local joinBindables = require(Foundation.Utility.joinBindables)
local mapBindable = require(Foundation.Utility.mapBindable)
local useCursor = require(Foundation.Providers.Cursor.useCursor)
local useGuiControlState = require(Foundation.Utility.Control.useGuiControlState)
local useTokens = require(Foundation.Providers.Style.useTokens)
local withDefaults = require(Foundation.Utility.withDefaults)
local StateLayerAffordance = require(Foundation.Enums.StateLayerAffordance)

require(Foundation.Enums.StateLayerMode)

local ControlState = require(Foundation.Enums.ControlState)
local u69 = {component = "ImageButton", isDisabled = false}
local u74 = Color3.fromRGB(163, 162, 165)

return React.memo(
    React.forwardRef(function(a1, a2)
        -- Line: 48
        -- upvalues: withDefaults (val), u69 (val), React (val), useTokens (val), useCursor (val), ControlState (val)
        -- upvalues: u74 (val), getOriginalBackgroundStyle (val), StateLayerAffordance (val), getStateLayerStyle (val)
        -- upvalues: blendColors (val), joinBindables (val), useGuiControlState (val), mapBindable (val), Dash (val)
        local u5 = withDefaults(a1, u69)
        local u9 = React.useRef(nil)
        local u11 = useTokens()
        local v1 = useCursor(u5.cursor)
        local u19, u20 = React.useBinding(ControlState.Initialize)
        local u24 = React.useRef(nil)
        local useCallback = React.useCallback
        local v2 = {u5.onStateChanged}
        local v3 = useCallback(
            function(a1)
                -- Line: 56
                -- upvalues: u19 (val), ControlState (upval), u9 (val), u74 (upval), u24 (val), u20 (val), u5 (val)
                if (u19:getValue()) == ControlState.Default and u9.current ~= nil then
                    local Styled = u9.current:GetStyled("BackgroundColor3")
                    local Styled_2 = u9.current:GetStyled("BackgroundTransparency")

                    if Styled ~= u74 or Styled_2 ~= 0 then
                        u24.current = {Color3 = Styled, Transparency = Styled_2}
                    end
                end

                u20(a1)

                if u5.onStateChanged ~= nil then
                    u5.onStateChanged(a1)
                end
            end,
            v2
        )
        local useMemo = React.useMemo
        local v4 = {u5.BackgroundColor3, u5.BackgroundTransparency}
        local u37 = useMemo(
            function() -- Line: 73; upvalues: getOriginalBackgroundStyle (upval), u5 (val)
                return getOriginalBackgroundStyle(u5.BackgroundColor3, u5.BackgroundTransparency)
            end,
            v4
        )
        local useCallback_2 = React.useCallback
        local v5 = {u11, u5.BackgroundColor3, u5.BackgroundTransparency}
        local u45 = useCallback_2(
            function(a1, a2, a3, a4)
                -- Line: 78
                -- upvalues: ControlState (upval), StateLayerAffordance (upval), u24 (val), getStateLayerStyle (upval)
                -- upvalues: u11 (val), blendColors (upval)
                if a1 ~= ControlState.Initialize
                    and a1 ~= ControlState.Default
                    and a1 ~= ControlState.Disabled
                    and a4 ~= StateLayerAffordance.None then
                    local v1 = {Color3 = a2.Color3, Transparency = a2.Transparency}

                    if a2.Color3 == nil then
                        v1.Color3 = if not u24.current then nil else u24.current.Color3
                    end

                    if a2.Transparency == nil then
                        v1.Transparency = if not u24.current then
                            nil
                        else
                            u24.current.Transparency
                    end

                    return blendColors(v1, (getStateLayerStyle(u11, a3, a1)))
                end

                return a2
            end,
            v5
        )
        local useMemo_2 = React.useMemo
        local v6 = {}
        local mode = if not u5.stateLayer then nil else u5.stateLayer.mode
        local affordance = if not u5.stateLayer then nil else u5.stateLayer.affordance
        v6[1] = u37
        v6[2] = u19
        v6[3] = u45
        v6[4] = mode
        v6[5] = affordance
        v4 = useMemo_2(
            function() -- Line: 121; upvalues: joinBindables (upval), u19 (val), u37 (val), u5 (val), u45 (val)
                return joinBindables(
                    {
                        controlState = u19,
                        backgroundStyle = u37,
                        mode = if not u5.stateLayer then nil else u5.stateLayer.mode,
                        affordance = if not u5.stateLayer then nil else u5.stateLayer.affordance,
                    },
                    function(a1) -- Line: 127; upvalues: u45 (upval)
                        return u45(a1.controlState, a1.backgroundStyle, a1.mode, a1.affordance)
                    end
                )
            end,
            v6
        )
        v5 = useGuiControlState(u9, v3)

        React.useImperativeHandle(
            a2,
            function() -- Line: 142; upvalues: u9 (val)
                return u9.current
            end,
            {}
        )

        v6 = {
            BackgroundColor3 = mapBindable(
                v4,
                function(a1) -- Line: 147
                    return a1.Color3
                end
            ),
            BackgroundTransparency = mapBindable(
                v4,
                function(a1) -- Line: 150
                    return a1.Transparency
                end
            ),
            Active = not u5.isDisabled,
            Interactable = not u5.isDisabled,
        }
        local Activated = React.Event.Activated
        v6[Activated] = if u5.isDisabled then nil else u5.onActivated
        local SecondaryActivated = React.Event.SecondaryActivated
        v6[SecondaryActivated] = if u5.isDisabled then nil else u5.onSecondaryActivated
        v6.ref = v5
        v6.SelectionImageObject = u5.SelectionImageObject or v1
        local v7 = Dash.union(u5, v6)
        v7.component = nil
        v7.isDisabled = nil
        v7.onActivated = nil
        v7.onSecondaryActivated = nil
        v7.onStateChanged = nil
        v7.stateLayer = nil
        v7.cursor = nil

        return React.createElement(u5.component, v7)
    end)
)