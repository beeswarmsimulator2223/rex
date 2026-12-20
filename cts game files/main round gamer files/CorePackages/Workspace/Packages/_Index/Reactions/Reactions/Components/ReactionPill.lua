-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Components.ReactionPill
-- Decompile time: 5.69 ms

local TweenService = game:GetService("TweenService")
local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)
local Reaction = require(Reactions.Components.Reaction)
local ReactionSize = require(Reactions.Enums.ReactionSize)

require(Reactions.Enums.ReactionType)

local abbreviateReactionCount = require(Reactions.Utils.abbreviateReactionCount)
local StateLayerAffordance = Foundation.Enums.StateLayerAffordance
local Text = Foundation.Text
local View = Foundation.View
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

local function easeOut(a1) -- Line: 42; upvalues: TweenService (val); types: a1: number
    return TweenService:GetValue(a1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
end

local function getPopScale(a1) -- Line: 46; upvalues: easeOut (val); types: a1: number
    if a1 < 0.6 then
        return (math.lerp(0.88, 1.08, (easeOut(a1 / 0.6))))
    end

    return (math.lerp(1.08, 1, (easeOut((a1 - 0.6) / 0.4))))
end

local function getPopOpacity(a1) -- Line: 53; upvalues: easeOut (val); types: a1: number
    if a1 < 0.6 then
        return (math.lerp(0.55, 1, (easeOut(a1 / 0.6))))
    end

    return 1
end

local function CountText(a1)
    -- Line: 67
    -- upvalues: useTokens (val), ReactOtter (val), React (val), Text (val), getPopScale (val), easeOut (val)
    -- types: a1: table
    local Default = useTokens().Color.Content.Default
    local v1, u14 = ReactOtter.useAnimatedBinding(if not a1.isAnimated then 1 else 0)
    local useLayoutEffect = React.useLayoutEffect
    local v2 = {a1.isAnimated}

    useLayoutEffect(
        function() -- Line: 71; upvalues: a1 (val), u14 (val), ReactOtter (upval)
            if a1.isAnimated then
                u14(
                    (ReactOtter.ease(
                        1,
                        {duration = 0.24}
                    ))
                )
            end
        end,
        v2
    )

    return React.createElement(
        Text,
        {
            tag = "auto-xy text-label-small content-default",
            LayoutOrder = 2,
            Text = a1.text,
            scale = if not a1.isAnimated then nil else v1:map(getPopScale),
            textStyle = if not a1.isAnimated then
                nil
            else
                v1:map(function(a1) -- Line: 81; upvalues: Default (val), easeOut (upval); types: a1: number
                    local v1 = {Color3 = Default.Color3}
                    local v2 = 1 - (Default.Transparency or 0)
                    v1.Transparency = 1
                        - v2
                            * (if not (a1 < 0.6) then 1 else math.lerp(0.55, 1, (easeOut(a1 / 0.6))))

                    return v1
                end),
            testId = a1.testId,
        }
    )
end

local function PoppingCount(a1)
    -- Line: 100
    -- upvalues: usePreferences (val), React (val), CountText (val)
    -- types: a1: table
    local reducedMotion = (usePreferences()).reducedMotion
    local v1, u8 = React.useState(0)
    local u12 = React.useRef(a1.count)
    local useLayoutEffect = React.useLayoutEffect
    local v2 = {a1.count}

    useLayoutEffect(
        function() -- Line: 105; upvalues: u12 (val), a1 (val), u8 (val)
            if u12.current ~= a1.count then
                u12.current = a1.count
                u8(function(a1) -- Line: 108; types: a1: number
                    return a1 + 1
                end)
            end
        end,
        v2
    )

    local createElement = React.createElement
    v2 = {key = tostring(v1), text = a1.localizeCount(a1.count)}
    local v3 = false

    if v1 > 0 then
        v3 = not reducedMotion
    end

    v2.isAnimated = v3
    v2.testId = a1.testId

    return createElement(CountText, v2)
end

return React.memo(function(a1)
    -- Line: 123
    -- upvalues: React (val), View (val), StateLayerAffordance (val), Reaction (val), ReactionSize (val)
    -- upvalues: PoppingCount (val), abbreviateReactionCount (val)
    -- types: a1: table
    local v1
    local v2 = a1.testId or "reaction-pill"
    local count = a1.count

    if count == 0 then
        return nil
    end

    local v3 = a1.isSelected == true
    local createElement = React.createElement
    local v4 = {
        tag = {
            ["row align-y-center gap-xsmall auto-xy padding-small stroke-standard radius-circle"] = true,
            ["stroke-action-standard bg-shift-300"] = v3,
            ["stroke-default bg-surface-100"] = not v3,
        },
    }
    v4.stateLayer = if not v3 then nil else {affordance = StateLayerAffordance.None}
    v4.onActivated = a1.onActivated
    v4.LayoutOrder = a1.layoutOrder
    v4.testId = v2
    local v5 = {}
    local createElement_2 = React.createElement
    local v6 = {
        LayoutOrder = 1,
        reactionType = a1.reactionType,
        size = ReactionSize.XSmall,
        testId = ("%*--reaction"):format(v2),
    }
    v5.Reaction = createElement_2(Reaction, v6)

    if count == nil then
        v1 = nil
    else
        local createElement_3 = React.createElement
        v6 = {count = count}
        local localizeCount = a1.localizeCount or abbreviateReactionCount
        v6.localizeCount = localizeCount
        v6.testId = ("%*--count"):format(v2)
        v1 = createElement_3(PoppingCount, v6)
    end

    v5.Count = v1

    return createElement(View, v4, v5)
end)