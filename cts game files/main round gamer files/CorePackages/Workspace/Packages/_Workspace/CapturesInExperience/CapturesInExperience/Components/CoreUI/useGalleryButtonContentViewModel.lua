-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Components.CoreUI.useGalleryButtonContentViewModel
-- Decompile time: 7.45 ms

local Parent_2 = script.Parent.Parent.Parent
local Parent = Parent_2.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)

require(script.Parent.GalleryButtonContentView)
require(Parent_2.Types)

local useTokens = Foundation.Hooks.useTokens
local u24 = {dampingRatio = 1, frequency = 4}

local function getOtherSlot(a1) -- Line: 30
    if a1 == 1 then
        return 2
    end

    return 1
end

local function getThumbnailProgress(a1, a2) -- Line: 34; types: a1: table
    if a2 == 1 then
        return a1.thumbnail1
    end

    return a1.thumbnail2
end

local function getProgressGoal(a1) -- Line: 38; upvalues: ReactOtter (val), u24 (val); types: a1: boolean
    return ReactOtter.spring(if not a1 then 0 else 1, u24)
end

local function createThumbnailBindings(a1, a2) -- Line: 42
    return {
        style = a1:map(function(a1) -- Line: 44; upvalues: a2 (val); types: a1: table
            local v1 = {Color3 = Color3.new(1, 1, 1)}
            local thumbnail1 = if a2 ~= 1 then a1.thumbnail2 else a1.thumbnail1
            v1.Transparency = 1 - math.clamp(thumbnail1, 0, 1)

            return v1
        end),
        scale = a1:map(function(a1) -- Line: 50; upvalues: a2 (val); types: a1: table
            return (math.lerp(0.5, 1, (math.clamp(if a2 ~= 1 then a1.thumbnail2 else a1.thumbnail1, 0, 1))))
        end),
    }
end

return function(a1)
    -- Line: 58
    -- upvalues: useTokens (val), React (val), ReactOtter (val), u24 (val), createThumbnailBindings (val)
    local v1 = useTokens()
    local u6, u7 = React.useState(1)
    local v2, u12 = React.useState({a1})
    local u16 = React.useRef(1)
    local u20 = React.useRef(a1)
    local v3 = {a1, u6}
    local v4 = React.useCallback(
        function() -- Line: 68; upvalues: u12 (val), a1 (val), u6 (val)
            u12(function(a1_2) -- Line: 69; upvalues: a1 (upval), u6 (upval)
                if not a1 then
                    return {}
                end

                local v1 = {}
                v1[u6] = a1_2[u6]

                return v1
            end)
        end,
        v3
    )
    local u45, u46 = ReactOtter.useAnimatedBinding(
        {thumbnail2 = 0, icon = if not a1 then 0 else 1, thumbnail1 = if not a1 then 0 else 1},
        v4
    )
    local v5 = {a1}

    React.useEffect(
        function()
            -- Line: 83
            -- upvalues: u20 (val), a1 (val), u16 (val), u12 (val), u7 (val), u46 (val), ReactOtter (upval), u24 (upval)
            local current_2 = u20.current
            u20.current = a1

            if current_2 == a1 then
                return
            end

            local current = u16.current

            if current_2 and a1 then
                current = if current ~= 1 then 1 else 2
                u16.current = current
            end

            if a1 then
                u12(function(a1_2) -- Line: 97; upvalues: current (ref), a1 (upval)
                    local v1 = table.clone(a1_2)
                    v1[current] = a1

                    return v1
                end)
            end

            u7(current)

            local v1 = {}
            local v2 = if not (a1 ~= nil) then 0 else 1
            v1.icon = ReactOtter.spring(v2, u24)
            local v3 = false

            if a1 ~= nil then
                v3 = current == 1
            end

            v2 = if not v3 then 0 else 1
            v1.thumbnail1 = ReactOtter.spring(v2, u24)
            v3 = false

            if a1 ~= nil then
                v3 = current == 2
            end

            v2 = if not v3 then 0 else 1
            v1.thumbnail2 = ReactOtter.spring(v2, u24)

            u46(v1)
        end,
        v5
    )

    local Emphasis = v1.Color.Content.Emphasis
    local v6 = {u45, Emphasis}
    local v7 = React.useMemo(
        function() -- Line: 113; upvalues: u45 (val), Emphasis (val), createThumbnailBindings (upval)
            return {
                iconStyle = u45:map(function(a1) -- Line: 115; upvalues: Emphasis (upval); types: a1: table
                    return {
                        Color3 = Emphasis.Color3,
                        Transparency = math.lerp(Emphasis.Transparency, 1, (math.clamp(a1.icon, 0, 1))),
                    }
                end),
                iconScale = u45:map(function(a1) -- Line: 121; types: a1: table
                    return (math.lerp(1, 0.5, (math.clamp((a1.icon - 0.1) / 0.9, 0, 1))))
                end),
                thumbnails = {createThumbnailBindings(u45, 1), (createThumbnailBindings(u45, 2))},
            }
        end,
        v6
    )

    return {
        activeSlot = u6,
        slotCaptures = v2,
        iconStyle = v7.iconStyle,
        iconScale = v7.iconScale,
        thumbnails = v7.thumbnails,
    }
end