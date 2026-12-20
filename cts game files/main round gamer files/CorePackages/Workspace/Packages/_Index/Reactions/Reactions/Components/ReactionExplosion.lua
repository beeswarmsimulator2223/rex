-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Components.ReactionExplosion
-- Decompile time: 6.83 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Parent = Reactions.Parent
local React = require(Parent.React)
local Reaction = require(Reactions.Components.Reaction)
local ReactionSize = require(Reactions.Enums.ReactionSize)

require(Reactions.Enums.ReactionType)

local reactionExplosionTicker = require(Reactions.Utils.reactionExplosionTicker)
local reactionExplosionMath = require(Reactions.Utils.reactionExplosionMath)
local Medium = ReactionSize.Medium
local u34 = Color3.new(1, 1, 1)
local u37 = React.memo(function(a1)
    -- Line: 37
    -- upvalues: React (val), reactionExplosionMath (val), u34 (val), Reaction (val), Medium (val)
    -- types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.progress, a1.particle}
    local v2 = useMemo(
        function() -- Line: 40; upvalues: a1 (val), reactionExplosionMath (upval), u34 (upval)
            local v1 = a1.progress:map(function(a1_2) -- Line: 41; upvalues: reactionExplosionMath (upval), a1 (upval)
                return reactionExplosionMath.solveParticle(a1_2, a1.particle)
            end)
            return {
                position = v1:map(function(a1) -- Line: 45
                    return UDim2.fromOffset(a1.x, a1.y)
                end),
                rotation = v1:map(function(a1) -- Line: 48
                    return a1.rotation
                end),
                scale = v1:map(function(a1) -- Line: 51
                    return a1.scale
                end),
                imageStyle = v1:map(function(a1) -- Line: 54; upvalues: u34 (upval)
                    return {Color3 = u34, Transparency = a1.transparency}
                end),
            }
        end,
        v1
    )

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = v2.position,
            Rotation = v2.rotation,
            Size = UDim2.fromOffset(32, 32),
        },
        {
            Glyph = React.createElement(
                Reaction,
                {
                    reactionType = a1.reactionType,
                    size = Medium,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(0.5, 0.5),
                    scale = v2.scale,
                    imageStyle = v2.imageStyle,
                }
            ),
        }
    )
end)

return React.memo(function(a1)
    -- Line: 92
    -- upvalues: reactionExplosionTicker (val), React (val), reactionExplosionMath (val), u37 (val)
    -- types: a1: table
    local u21, v1
    local ticker = a1.ticker

    if not ticker then
        ticker = reactionExplosionTicker.shared
    end

    local useMemo = React.useMemo
    local v2 = {a1.particleCount}
    local u10 = useMemo(
        function() -- Line: 95; upvalues: a1 (val), reactionExplosionMath (upval)
            return a1.particleCount
                or math.random(reactionExplosionMath.MIN_PARTICLES, reactionExplosionMath.MAX_PARTICLES)
        end,
        v2
    )
    local v3 = {u10}
    local v4 = React.useMemo(
        function() -- Line: 101; upvalues: u10 (val), reactionExplosionMath (upval)
            local v1, v2, v3, v4, v5
            local v6 = {}

            for i = 1, u10 do
                v1 = (i - 1) * (6.283185307179586 / u10)
                    + (math.random() - 0.5) * reactionExplosionMath.ANGLE_JITTER
                v2 = reactionExplosionMath.MAX_REACH
                    * (reactionExplosionMath.REACH_MIN_FACTOR
                        + math.random() * reactionExplosionMath.REACH_RANGE)
                v3 = if not (math.random() < 0.5) then 1 else -1
                v4 = (reactionExplosionMath.SPIN_MIN
                    + math.random() * reactionExplosionMath.SPIN_RANGE)
                    * v3
                v5 = reactionExplosionMath.SIZE_MIN
                    + math.random() * reactionExplosionMath.SIZE_RANGE
                v6[i] = {angle = v1, reach = v2, spin = v4, sizeScale = v5}
            end

            return v6
        end,
        v3
    )
    v2, u21 = React.useBinding(0)
    local u25 = React.useRef(a1.onComplete)
    u25.current = a1.onComplete
    local v5 = {ticker}

    React.useLayoutEffect(
        function() -- Line: 121; upvalues: ticker (val), reactionExplosionMath (upval), u21 (val), u25 (val)
            local u0 = nil
            local u1 = false
            local u2 = nil
            u2 = (ticker.add(function(a1)
                -- Line: 127
                -- upvalues: u0 (ref), reactionExplosionMath (upval), u21 (upval), u1 (ref), u2 (ref), u25 (upval)
                -- types: a1: number
                if u0 == nil then
                    u0 = a1
                end

                local v1 = math.clamp((a1 - u0) / reactionExplosionMath.DURATION, 0, 1)
                u21(v1)

                if v1 >= 1 and not u1 then
                    u1 = true
                    u2()

                    local current = u25.current

                    if current ~= nil then
                        current()
                    end
                end
            end))

            return u2
        end,
        v5
    )

    local v6 = {}

    for i, j in v4 do
        v1 = ("particle_%*"):format(i)
        v6[v1] = (React.createElement(
            u37,
            {reactionType = a1.reactionType, progress = v2, particle = j}
        ))
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = a1.position,
            Size = UDim2.fromOffset(0, 0),
        },
        v6
    )
end)