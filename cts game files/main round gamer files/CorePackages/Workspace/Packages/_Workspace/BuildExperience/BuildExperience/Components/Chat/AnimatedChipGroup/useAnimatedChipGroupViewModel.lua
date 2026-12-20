-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.AnimatedChipGroup.useAnimatedChipGroupViewModel
-- Decompile time: 6.17 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local AppComposition = require(Parent.AppComposition)
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)

require(script.Parent.AnimatedChipGroupView)

local FFlagBuildFTUXChipFullBleed = require(BuildExperience.Flags.FFlagBuildFTUXChipFullBleed)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded = require(BuildExperience.Flags.FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded)
local usePreferences = Foundation.Hooks.usePreferences
local useTokens = Foundation.Hooks.useTokens

return function(a1)
    -- Line: 31
    -- upvalues: usePreferences (val), useTokens (val), FFlagBuildFTUXChipFullBleed (val), AppComposition (val)
    -- upvalues: FFlagBuildFTUXChipInfiniteScroll (val), FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded (val)
    -- upvalues: React (val), Motion (val)
    -- types: a1: table
    local v1
    local reducedMotion = usePreferences().reducedMotion
    local v2 = useTokens()
    local margin = if not FFlagBuildFTUXChipFullBleed then
        nil
    else
        AppComposition.useCompositionLayout().margin
    local u127 = #a1.chips
    local skeletonCount = a1.skeletonCount

    if FFlagBuildFTUXChipInfiniteScroll and FFlagBuildExperienceKeepFTUXChipSkeletonUntilLoaded then
        local u21, u22 = React.useState(0)
        skeletonCount = math.max(a1.skeletonCount, u21)
        local useEffect = React.useEffect
        local v3 = {a1.skeletonCount, u127, u21}

        useEffect(
            function() -- Line: 40; upvalues: a1 (val), u127 (val), u21 (val), u22 (val)
                local v1 = if a1.skeletonCount ~= 1 then 0 else if not (u127 > 0) then 0 else 1

                if u21 ~= v1 then
                    u22(v1)
                end
            end,
            v3
        )
    end

    local v4 = if not a1.animateChips then
        0
    else
        if not (u127 > 0) then 0 else (u127 - 1) * 0.15 + 0.25
    local u151, u159 = Motion.useMotion({seconds = if not reducedMotion then 0 else v4})
    local current = React.useRef({count = 0, duration = 0, startTimes = {}}).current

    if u127 < current.count then
        current.count = 0
        current.startTimes = {}
        current.duration = 0
    end

    if a1.animateChips then
        local startTimes, v5, v6
        local v7 = if not reducedMotion then
            u151.seconds:getValue()
        else
            if current.duration ~= 0 then u151.seconds:getValue() else 0

        for i = current.count + 1, u127 do
            v5 = current.startTimes[i - 1]
            startTimes = current.startTimes
            v6 = if v5 ~= nil then math.max(v7, v5 + 0.15) else v7
            startTimes[i] = v6
        end

        if current.count < u127 then
            current.duration = current.startTimes[u127] + 0.25
        end
    end

    current.count = u127
    local duration = if not a1.animateChips then 0 else current.duration
    local useEffect_2 = React.useEffect
    local v8 = {u159, duration, reducedMotion, u151.seconds}

    useEffect_2(
        function() -- Line: 75; upvalues: duration (val), u151 (val), u159 (val), Motion (upval), reducedMotion (val)
            local v1 = math.max(0, duration - (u151.seconds:getValue()))
            u159(
                Motion.createState(
                    {seconds = duration},
                    {
                        default = Motion.transition({
                            duration = if not reducedMotion then v1 else 0,
                            easingStyle = Enum.EasingStyle.Linear,
                        }),
                    }
                )
            )
        end,
        v8
    )

    local v9 = {}

    for j in a1.chips do
        local u195 = current.startTimes[j] or 0
        v1 = {
            hasStarted = u151.seconds:map(function(a1_2) -- Line: 91; upvalues: a1 (val), u195 (val); types: a1_2: number
                return not a1.animateChips or u195 <= a1_2
            end),
            groupTransparency = u151.seconds:map(function(a1_2) -- Line: 94; upvalues: a1 (val), u195 (val); types: a1_2: number
                if not a1.animateChips then
                    return 0
                end

                return 1 - math.clamp((a1_2 - u195) / 0.25, 0, 1)
            end),
        }
        v9[j] = v1
    end

    return {
        chips = a1.chips,
        chipGroupRef = a1.chipGroupRef,
        chipAnimationStates = v9,
        skeletonCount = skeletonCount,
        tokens = v2,
        edgeMargin = margin,
    }
end