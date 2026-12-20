-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.Hooks.useIndicatorScrollAnimation
-- Decompile time: 4.95 ms

local MediaGallery = script:FindFirstAncestor("MediaGallery")
local Parent = MediaGallery.Parent
local Otter = require(Parent.Otter)
local React = require(Parent.React)

require(Parent.ReactOtter)
require(Parent.AppCommonLib)

local MAX_VISIBLE_INDICATORS = require(MediaGallery.MediaGalleryConstants).MAX_VISIBLE_INDICATORS

local function getFirstVisibleIndex(a1, a2, a3)
    -- Line: 21
    -- upvalues: MAX_VISIBLE_INDICATORS (val)
    -- types: a1: number, a2: number, a3: string
    if a1 <= MAX_VISIBLE_INDICATORS then
        return 1
    end

    if a3 == "Right" then
        return (math.max(1, (math.min(a2, a1 - 2)) - MAX_VISIBLE_INDICATORS + 2 + 1))
    end

    return (math.min(a1 - MAX_VISIBLE_INDICATORS + 1, (math.max(a2, 3)) - 2))
end

return function(a1) -- Line: 54; upvalues: React (val), MAX_VISIBLE_INDICATORS (val), Otter (val); types: a1: table
    local v1, u5 = React.useState(a1.startIndex)
    local v2, u10 = React.useState(a1.startIndex)
    local u14, u15 = React.useState(1)
    local u22, u23 = React.useBinding(Vector2.new(0, 0))
    local u27, u28 = React.useState(false)
    local v3, u33 = React.useBinding(0)
    local useCallback = React.useCallback
    local v4 = {a1.indicatorSize, a1.indicatorPadding}
    local u40 = useCallback(
        function(a1_2) -- Line: 63; upvalues: a1 (val); types: a1_2: number
            return Vector2.new((a1_2 - 1) * (a1.indicatorSize + a1.indicatorPadding), 0)
        end,
        v4
    )
    local useEffect = React.useEffect
    local v5 = {a1.numberOfItems, a1.startIndex, u40}

    useEffect(
        function()
            -- Line: 70
            -- upvalues: a1 (val), MAX_VISIBLE_INDICATORS (upval), u23 (val), u40 (val), u15 (val), u33 (val), u10 (val)
            -- upvalues: u5 (val)
            local v1
            local numberOfItems = a1.numberOfItems
            local startIndex = a1.startIndex

            u23(u40(if not (numberOfItems <= MAX_VISIBLE_INDICATORS) then math.max(1, (math.min(startIndex, numberOfItems - 2)) - MAX_VISIBLE_INDICATORS + 2 + 1) else 1))
            u15(v1)
            u33(1)
            u10(a1.startIndex)
            u5(a1.startIndex)
        end,
        v5
    )

    local useEffect_2 = React.useEffect
    v5 = {a1.numberOfItems, a1.scrolledSignal}

    useEffect_2(
        function()
            -- Line: 83
            -- upvalues: a1 (val), u5 (val), u10 (val), u15 (val), MAX_VISIBLE_INDICATORS (upval), u28 (val)
            local u5_2 = a1.scrolledSignal:connect(function(a1_2)
                -- Line: 84
                -- upvalues: u5 (upval), u10 (upval), u15 (upval), a1 (upval), MAX_VISIBLE_INDICATORS (upval)
                -- upvalues: u28 (upval)
                -- types: a1_2: number
                u5(function(a1_3)
                    -- Line: 85
                    -- upvalues: a1_2 (val), u10 (upval), u15 (upval), a1 (upval), MAX_VISIBLE_INDICATORS (upval)
                    -- upvalues: u28 (upval)
                    local v1 = if not (a1_3 < a1_2) then "Left" else "Right"
                    u10(a1_3)

                    local v2 = u15
                    local numberOfItems = a1.numberOfItems

                    v2(if numberOfItems <= MAX_VISIBLE_INDICATORS then 1 else if v1 ~= "Right" then math.min(numberOfItems - MAX_VISIBLE_INDICATORS + 1, (math.max(a1_2, 3)) - 2) else math.max(1, (math.min(a1_2, numberOfItems - 2)) - MAX_VISIBLE_INDICATORS + 2 + 1))
                    u28(true)

                    return a1_2
                end)
            end)
            return function() -- Line: 94; upvalues: u5_2 (ref)
                if u5_2 ~= nil then
                    u5_2:disconnect()

                    u5_2 = nil
                end
            end
        end,
        v5
    )

    local useEffect_3 = React.useEffect
    v5 = {a1.useSpring, a1.springConfig, u27, u14, u40}

    useEffect_3(
        function()
            -- Line: 107
            -- upvalues: u27 (val), Otter (upval), a1 (val), u22 (val), u40 (val), u14 (val), u33 (val), u23 (val)
            -- upvalues: u28 (val)
            if not u27 then
                return
            end

            local u4 = Otter.createSingleMotor(0)
            u4:setGoal(if not a1.useSpring then Otter.instant(1) else Otter.spring(1, a1.springConfig))

            local u25 = u22:getValue()
            local u28_2 = u40(u14)

            u4:onStep(function(a1)
                -- Line: 118
                -- upvalues: u33 (upval), u23 (upval), u25 (val), u28_2 (val)
                -- types: a1: number
                u33(a1)
                u23(u25:Lerp(u28_2, a1))
            end)

            u4:onComplete(function() -- Line: 123; upvalues: u28 (upval)
                u28(false)
            end)

            return function() -- Line: 127; upvalues: u4 (val)
                u4:destroy()
            end
        end,
        v5
    )

    return {
        currentItemIndex = v1,
        previousItemIndex = v2,
        firstVisibleIndex = u14,
        animationProgressBinding = v3,
        canvasPositionBinding = u22,
    }
end