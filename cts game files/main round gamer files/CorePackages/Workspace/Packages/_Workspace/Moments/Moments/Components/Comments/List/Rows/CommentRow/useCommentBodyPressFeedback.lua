-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.useCommentBodyPressFeedback
-- Decompile time: 3.97 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local FFlagMomentsCommentRowRedesign = require(Moments.Flags.FFlagMomentsCommentRowRedesign)
local getColorStyleWithTransparency = require(Moments.Utils.getColorStyleWithTransparency)
local ControlState = Foundation.Enums.ControlState
local useTokens = Foundation.Hooks.useTokens
local u27 = {duration = 0.08, easingStyle = Enum.EasingStyle.Quad}
local u29 = {duration = 0.15, easingStyle = Enum.EasingStyle.Quad}

local function isFadingState(a1) -- Line: 32; upvalues: ControlState (val)
    local v1 = true

    if a1 ~= ControlState.Hover then
        v1 = a1 == ControlState.Pressed
    end

    return v1
end

return function(a1, a2)
    -- Line: 37
    -- upvalues: useTokens (val), ReactOtter (val), React (val), ControlState (val), u27 (val), u29 (val)
    -- upvalues: FFlagMomentsCommentRowRedesign (val), getColorStyleWithTransparency (val)
    -- types: a1: string, a2: boolean
    local v1 = useTokens()
    local u7, u8 = ReactOtter.useAnimatedBinding(0)
    local u13 = React.useRef(ControlState.Default)
    local u17 = React.useRef(a2)
    local v2 = {a1, a2}

    React.useLayoutEffect(
        function()
            -- Line: 43
            -- upvalues: u17 (val), a2 (val), u13 (val), ControlState (upval), u8 (val), ReactOtter (upval)
            u17.current = a2
            local v1 = a2

            if v1 then
                local current = u13.current
                v1 = true

                if current ~= ControlState.Hover then
                    v1 = current == ControlState.Pressed
                end
            end

            local v2 = if not v1 then 0 else 1
            u8((ReactOtter.instant(v2)))
        end,
        v2
    )

    v2 = {u8}
    local v3 = React.useCallback(
        function(a1)
            -- Line: 50
            -- upvalues: u13 (val), u17 (val), ControlState (upval), u8 (val), ReactOtter (upval), u27 (upval)
            -- upvalues: u29 (upval)
            u13.current = a1

            if u17.current then
                local v1 = true

                if a1 ~= ControlState.Hover then
                    v1 = a1 == ControlState.Pressed
                end

                local v2 = if not v1 then 0 else 1
                local v3 = if not v1 then u29 else u27

                u8(ReactOtter.ease(v2, v3))
            end
        end,
        v2
    )
    local Default = if not FFlagMomentsCommentRowRedesign then
        v1.Color.Content.Emphasis
    else
        v1.Color.Content.Default
    local v4 = {u7, Default}

    return {
        onStateChanged = v3,
        textStyle = React.useMemo(
            function() -- Line: 61; upvalues: u7 (val), getColorStyleWithTransparency (upval), Default (val)
                return u7:map(function(a1)
                    -- Line: 62
                    -- upvalues: getColorStyleWithTransparency (upval), Default (upval)
                    -- types: a1: number
                    return getColorStyleWithTransparency(Default, a1 * 0.4)
                end)
            end,
            v4
        ),
    }
end