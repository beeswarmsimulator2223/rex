-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Feed.Items.Moment.TopContent.ActionRail.ReactionButton.PickerItem
-- Decompile time: 6.36 ms

local Parent = script:FindFirstAncestor("Moments").Parent
local Foundation = require(Parent.Foundation)
local MomentsCommon = require(Parent.MomentsCommon)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local View = Foundation.View
local ControlState = Foundation.Enums.ControlState
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local usePreferences = Foundation.Hooks.usePreferences
local Reaction = MomentsCommon.Components.Reaction
local ReactionSize = MomentsCommon.Enums.ReactionSize
local u29 = {frequency = 4, dampingRatio = 0.65}
local u30 = {frequency = 4, dampingRatio = 1}

return React.memo(function(a1)
    -- Line: 33
    -- upvalues: usePreferences (val), React (val), ReactOtter (val), u29 (val), u30 (val), ControlState (val)
    -- upvalues: View (val), StateLayerAffordance (val), Reaction (val), ReactionSize (val)
    -- types: a1: table
    local reducedMotion = usePreferences().reducedMotion
    local u7 = React.useRef(nil)
    local useCallback = React.useCallback
    local v1 = {a1.onSelect, a1.reaction}
    local v2 = useCallback(
        function() -- Line: 37; upvalues: u7 (val), a1 (val)
            local current = u7.current
            local v1 = nil

            if current ~= nil then
                v1 = current.AbsolutePosition + current.AbsoluteSize / 2
            end

            a1.onSelect(a1.reaction, v1)
        end,
        v1
    )
    local v3, u19 = ReactOtter.useAnimatedBinding(0)
    local v4, u24 = ReactOtter.useAnimatedBinding(0)
    local useEffect = React.useEffect
    local v5 = {a1.index, reducedMotion}

    useEffect(
        function() -- Line: 50; upvalues: reducedMotion (val), u19 (val), ReactOtter (upval), a1 (val), u29 (upval)
            if reducedMotion then
                u19(ReactOtter.instant(1))
                return
            end

            local u13 = task.delay(
                (a1.index - 1) * 0.04,
                function() -- Line: 55; upvalues: u19 (upval), ReactOtter (upval), u29 (upval)
                    u19((ReactOtter.spring(1, u29)))
                end
            )

            return function() -- Line: 58; upvalues: u13 (val)
                task.cancel(u13)
            end
        end,
        v5
    )

    local u35, u36 = React.useState(false)
    local v6 = {u35, reducedMotion}

    React.useEffect(
        function() -- Line: 65; upvalues: u35 (val), reducedMotion (val), u24 (val), ReactOtter (upval), u30 (upval)
            local v1 = if not u35 then 0 else 1

            if reducedMotion then
                u24(ReactOtter.instant(v1))
                return
            end

            u24((ReactOtter.spring(v1, u30)))
        end,
        v6
    )

    return React.createElement(
        View,
        {
            tag = "size-800-800",
            onActivated = v2,
            onStateChanged = React.useCallback(
                function(a1) -- Line: 74; upvalues: u36 (val), ControlState (upval)
                    local v1 = true

                    if a1 ~= ControlState.Hover then
                        v1 = true

                        if a1 ~= ControlState.Pressed then
                            v1 = true

                            if a1 ~= ControlState.Selected then
                                v1 = a1 == ControlState.SelectedPressed
                            end
                        end
                    end

                    u36(v1)
                end,
                {}
            ),
            LayoutOrder = a1.index,
            selection = {Selectable = true},
            stateLayer = {affordance = StateLayerAffordance.None},
            ref = u7,
        },
        {
            Glyph = React.createElement(
                Reaction,
                {
                    reactionType = a1.reaction,
                    size = ReactionSize.Medium,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = React.joinBindings({entry = v3, hover = v4}):map(function(a1) -- Line: 94; types: a1: table
                        return UDim2.new(0.5, 0, 0.5, (1 - a1.entry) * 12 - a1.hover * 8)
                    end),
                    scale = React.joinBindings({entry = v3, hover = v4}):map(function(a1) -- Line: 88; types: a1: table
                        return a1.entry * (a1.hover * 0.1 + 1)
                    end),
                }
            ),
        }
    )
end)