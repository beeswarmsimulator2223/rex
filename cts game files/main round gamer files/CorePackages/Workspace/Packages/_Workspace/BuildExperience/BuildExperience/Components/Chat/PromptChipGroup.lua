-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.PromptChipGroup
-- Decompile time: 19.95 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local AnimatedChipGroupContainer = require(script.Parent.AnimatedChipGroup.AnimatedChipGroupContainer)

require(BuildExperience.Chat.chatTypes)

local FFlagBuildExperienceFTUXChipExhaustedTelemetry = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipExhaustedTelemetry)
local FIntBuildExperienceFTUXChipExhaustedThresholdPx = require(BuildExperience.Flags.FIntBuildExperienceFTUXChipExhaustedThresholdPx)
local FFlagBuildExperienceFTUXChipLoadInAnimation = require(BuildExperience.Flags.FFlagBuildExperienceFTUXChipLoadInAnimation)
local FFlagBuildFTUXChipInfiniteScroll = require(BuildExperience.Flags.FFlagBuildFTUXChipInfiniteScroll)
local FFlagBuildFTUXChipFullBleed = require(BuildExperience.Flags.FFlagBuildFTUXChipFullBleed)
local ChipGroup = Foundation.ChipGroup
local ChipGroupVariant = Foundation.Enums.ChipGroupVariant
local ChipSize = Foundation.Enums.ChipSize
local IconName = Foundation.Enums.IconName
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens

local function getIconName(a1) -- Line: 40; upvalues: IconName (val)
    if a1.value == "2D" then
        return IconName.SquareCheck
    end

    if a1.value == "3D" then
        return IconName.CubeVertexes
    end

    return IconName.PlusLarge
end

local function useChipExhaustionListener(a1)
    -- Line: 49
    -- upvalues: React (val), FFlagBuildFTUXChipInfiniteScroll (val)
    -- upvalues: FIntBuildExperienceFTUXChipExhaustedThresholdPx (val)
    -- types: a1: table
    local u4 = React.useRef(nil)
    local u8 = React.useRef(false)
    local u12 = React.useRef(false)
    local u16 = React.useRef(a1.promptChips)
    local useEffect = React.useEffect
    local v1 = {a1.promptChips}

    useEffect(
        function() -- Line: 55; upvalues: u16 (val), a1 (val), u8 (val), u12 (val)
            if u16.current ~= a1.promptChips then
                u8.current = false
                u12.current = false
            end

            u16.current = a1.promptChips
        end,
        v1
    )

    local useEffect_2 = React.useEffect
    v1 = {a1.onExhausted, a1.promptChips, a1.isLoading}

    useEffect_2(
        function()
            -- Line: 63
            -- upvalues: a1 (val), u4 (val), FFlagBuildFTUXChipInfiniteScroll (upval), u12 (val)
            -- upvalues: FIntBuildExperienceFTUXChipExhaustedThresholdPx (upval), u8 (val), u16 (val)
            local onExhausted = a1.onExhausted

            if onExhausted == nil then
                return
            end

            local current = u4.current

            if current == nil then
                return
            end

            local ScrollingFrame = current:FindFirstChildWhichIsA("ScrollingFrame", true)

            if ScrollingFrame == nil then
                return
            end

            local function checkExhaustion()
                -- Line: 79
                -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), a1 (upval), u12 (upval), ScrollingFrame (val)
                -- upvalues: FIntBuildExperienceFTUXChipExhaustedThresholdPx (upval), u8 (upval), onExhausted (val)
                -- upvalues: u16 (upval)
                local X, promptChips, v1

                if not FFlagBuildFTUXChipInfiniteScroll then
                    v1 = ScrollingFrame.AbsoluteCanvasSize.X
                        - ScrollingFrame.AbsoluteWindowSize.X

                    if v1 > 0 then
                        X = ScrollingFrame.CanvasPosition.X

                        if v1 - FIntBuildExperienceFTUXChipExhaustedThresholdPx <= X then
                            if not u8.current then
                                u8.current = true
                                promptChips = a1.promptChips

                                onExhausted(function(a1)
                                    -- Line: 98
                                    -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), u16 (upval)
                                    -- upvalues: promptChips (val), u8 (upval), u12 (upval)
                                    if FFlagBuildFTUXChipInfiniteScroll
                                        and not a1
                                        and u16.current == promptChips then
                                        u8.current = false
                                        u12.current = true
                                    end
                                end)
                            end
                        elseif FFlagBuildFTUXChipInfiniteScroll
                            and 0 < ScrollingFrame.AbsoluteWindowSize.X
                            and v1 <= 0
                            and not u8.current then
                            u8.current = true
                            promptChips = a1.promptChips

                            onExhausted(function(a1)
                                -- Line: 98
                                -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), u16 (upval), promptChips (val)
                                -- upvalues: u8 (upval), u12 (upval)
                                if FFlagBuildFTUXChipInfiniteScroll
                                    and not a1
                                    and u16.current == promptChips then
                                    u8.current = false
                                    u12.current = true
                                end
                            end)
                        end
                    elseif FFlagBuildFTUXChipInfiniteScroll
                        and 0 < ScrollingFrame.AbsoluteWindowSize.X
                        and v1 <= 0
                        and not u8.current then
                        u8.current = true
                        promptChips = a1.promptChips

                        onExhausted(function(a1)
                            -- Line: 98
                            -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), u16 (upval), promptChips (val)
                            -- upvalues: u8 (upval), u12 (upval)
                            if FFlagBuildFTUXChipInfiniteScroll
                                and not a1
                                and u16.current == promptChips then
                                u8.current = false
                                u12.current = true
                            end
                        end)
                    end

                    return
                end

                if not a1.isLoading and #a1.promptChips ~= 0 and not u12.current then
                    v1 = ScrollingFrame.AbsoluteCanvasSize.X
                        - ScrollingFrame.AbsoluteWindowSize.X

                    if v1 > 0 then
                        X = ScrollingFrame.CanvasPosition.X

                        if v1 - FIntBuildExperienceFTUXChipExhaustedThresholdPx <= X then
                            if not u8.current then
                                u8.current = true
                                promptChips = a1.promptChips

                                onExhausted(function(a1)
                                    -- Line: 98
                                    -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), u16 (upval)
                                    -- upvalues: promptChips (val), u8 (upval), u12 (upval)
                                    if FFlagBuildFTUXChipInfiniteScroll
                                        and not a1
                                        and u16.current == promptChips then
                                        u8.current = false
                                        u12.current = true
                                    end
                                end)
                            end
                        elseif FFlagBuildFTUXChipInfiniteScroll
                            and 0 < ScrollingFrame.AbsoluteWindowSize.X
                            and v1 <= 0
                            and not u8.current then
                            u8.current = true
                            promptChips = a1.promptChips

                            onExhausted(function(a1)
                                -- Line: 98
                                -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), u16 (upval), promptChips (val)
                                -- upvalues: u8 (upval), u12 (upval)
                                if FFlagBuildFTUXChipInfiniteScroll
                                    and not a1
                                    and u16.current == promptChips then
                                    u8.current = false
                                    u12.current = true
                                end
                            end)
                        end
                    elseif FFlagBuildFTUXChipInfiniteScroll
                        and 0 < ScrollingFrame.AbsoluteWindowSize.X
                        and v1 <= 0
                        and not u8.current then
                        u8.current = true
                        promptChips = a1.promptChips

                        onExhausted(function(a1)
                            -- Line: 98
                            -- upvalues: FFlagBuildFTUXChipInfiniteScroll (upval), u16 (upval), promptChips (val)
                            -- upvalues: u8 (upval), u12 (upval)
                            if FFlagBuildFTUXChipInfiniteScroll
                                and not a1
                                and u16.current == promptChips then
                                u8.current = false
                                u12.current = true
                            end
                        end)
                    end
                end
            end

            local u17 = (ScrollingFrame:GetPropertyChangedSignal("CanvasPosition")):Connect(function()
                -- Line: 110
                -- upvalues: u12 (upval), ScrollingFrame (val), FIntBuildExperienceFTUXChipExhaustedThresholdPx (upval)
                -- upvalues: checkExhaustion (val)
                if not u12.current then
                    checkExhaustion()
                    return
                end

                local v1 = ScrollingFrame.AbsoluteCanvasSize.X
                    - ScrollingFrame.AbsoluteWindowSize.X

                if v1 > 0
                    and ScrollingFrame.CanvasPosition.X
                        < v1 - FIntBuildExperienceFTUXChipExhaustedThresholdPx then
                    u12.current = false
                end
            end)
            local u27 = if not FFlagBuildFTUXChipInfiniteScroll then
                nil
            else
                (ScrollingFrame:GetPropertyChangedSignal("AbsoluteCanvasSize")):Connect(checkExhaustion)
            local u39 = if not FFlagBuildFTUXChipInfiniteScroll then
                nil
            else
                (ScrollingFrame:GetPropertyChangedSignal("AbsoluteWindowSize")):Connect(checkExhaustion)

            if FFlagBuildFTUXChipInfiniteScroll then
                checkExhaustion()
            end

            return function() -- Line: 133; upvalues: u17 (val), u27 (val), u39 (val)
                u17:Disconnect()

                if u27 then
                    u27:Disconnect()
                end

                if u39 then
                    u39:Disconnect()
                end
            end
        end,
        v1
    )

    return u4
end

return function(a1)
    -- Line: 147
    -- upvalues: useTokens (val), FFlagBuildExperienceFTUXChipExhaustedTelemetry (val)
    -- upvalues: FFlagBuildFTUXChipInfiniteScroll (val), useChipExhaustionListener (val), IconName (val), React (val)
    -- upvalues: Skeleton (val), Radius (val), View (val), FFlagBuildFTUXChipFullBleed (val)
    -- upvalues: FFlagBuildExperienceFTUXChipLoadInAnimation (val), AnimatedChipGroupContainer (val), ChipGroup (val)
    -- upvalues: ChipSize (val), ChipGroupVariant (val)
    -- types: a1: table
    local SquareCheck, createElement_3, createElement_4, v1, v2, v3, v4
    local v5 = useTokens()
    local v6 = if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
        useChipExhaustionListener(a1)
    else
        if not FFlagBuildFTUXChipInfiniteScroll then nil else useChipExhaustionListener(a1)
    local v7 = {}
    local v8 = nil
    local v9 = nil

    for i, j in a1.promptChips, v8, v9 do
        local onActivated = a1.onActivated
        v1 = {text = j.value}
        SquareCheck = if j.value ~= "2D" then
            if j.value ~= "3D" then IconName.PlusLarge else IconName.CubeVertexes
        else
            IconName.SquareCheck
        v1.leading = SquareCheck
        v1.onActivated = if onActivated == nil then
            nil
        else
            function() -- Line: 159; upvalues: onActivated (val), j (val)
                onActivated(j)
            end
        v7[i] = v1
    end

    local v10 = {}

    if a1.isLoading and not FFlagBuildFTUXChipInfiniteScroll then
        for k = 1, 3 do
            v3 = ("Skeleton%*"):format(k)
            v10[v3] = (React.createElement(
                Skeleton,
                {
                    LayoutOrder = k,
                    radius = Radius.Circle,
                    Size = UDim2.fromOffset(v5.Size.Size_2800, v5.Size.Size_800),
                    testId = ("PromptChipGroup.Skeleton%*"):format(k),
                }
            ))
        end
    end

    local createElement_2 = React.createElement
    local v11 = {testId = "PromptChipGroup", LayoutOrder = a1.LayoutOrder}
    v11.tag = if not FFlagBuildFTUXChipFullBleed then
        "col size-full-0 auto-y padding-bottom-large padding-top-small clip"
    else
        "col size-full-0 auto-y padding-bottom-large padding-top-small"
    v3 = {}

    if not a1.isLoading then
        if FFlagBuildExperienceFTUXChipLoadInAnimation then
            if #v7 > 0 then
                createElement_4 = React.createElement
                v2 = {
                    chips = v7,
                    chipGroupRef = v6,
                    animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
                }
                v2.skeletonCount = if not a1.isLoading then
                    0
                else
                    if not FFlagBuildFTUXChipInfiniteScroll then 3 else if not (#v7 > 0) then 3 else 1
                v4 = createElement_4(AnimatedChipGroupContainer, v2)
            elseif not a1.isLoading then
                createElement_3 = React.createElement
                v2 = {
                    testId = "PromptChipGroup.Chips",
                    chips = v7,
                    size = ChipSize.Medium,
                    variant = ChipGroupVariant.Row,
                }
                v2.ref = if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
                    v6
                else
                    if not FFlagBuildFTUXChipInfiniteScroll then nil else v6
                v4 = createElement_3(ChipGroup, v2)
            else
                createElement_4 = React.createElement
                v2 = {
                    chips = v7,
                    chipGroupRef = v6,
                    animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
                }
                v2.skeletonCount = if not a1.isLoading then
                    0
                else
                    if not FFlagBuildFTUXChipInfiniteScroll then 3 else if not (#v7 > 0) then 3 else 1
                v4 = createElement_4(AnimatedChipGroupContainer, v2)
            end
        elseif not FFlagBuildFTUXChipInfiniteScroll then
            createElement_3 = React.createElement
            v2 = {
                testId = "PromptChipGroup.Chips",
                chips = v7,
                size = ChipSize.Medium,
                variant = ChipGroupVariant.Row,
            }
            v2.ref = if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
                v6
            else
                if not FFlagBuildFTUXChipInfiniteScroll then nil else v6
            v4 = createElement_3(ChipGroup, v2)
        elseif #v7 > 0 then
            createElement_4 = React.createElement
            v2 = {
                chips = v7,
                chipGroupRef = v6,
                animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
            }
            v2.skeletonCount = if not a1.isLoading then
                0
            else
                if not FFlagBuildFTUXChipInfiniteScroll then 3 else if not (#v7 > 0) then 3 else 1
            v4 = createElement_4(AnimatedChipGroupContainer, v2)
        elseif not a1.isLoading then
            createElement_3 = React.createElement
            v2 = {
                testId = "PromptChipGroup.Chips",
                chips = v7,
                size = ChipSize.Medium,
                variant = ChipGroupVariant.Row,
            }
            v2.ref = if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
                v6
            else
                if not FFlagBuildFTUXChipInfiniteScroll then nil else v6
            v4 = createElement_3(ChipGroup, v2)
        else
            createElement_4 = React.createElement
            v2 = {
                chips = v7,
                chipGroupRef = v6,
                animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
            }
            v2.skeletonCount = if not a1.isLoading then
                0
            else
                if not FFlagBuildFTUXChipInfiniteScroll then 3 else if not (#v7 > 0) then 3 else 1
            v4 = createElement_4(AnimatedChipGroupContainer, v2)
        end
    elseif not FFlagBuildFTUXChipInfiniteScroll then
        v4 = React.createElement(
            View,
            {tag = "row gap-small size-full-0 auto-y", testId = "PromptChipGroup.Skeletons"},
            v10
        )
    elseif FFlagBuildExperienceFTUXChipLoadInAnimation then
        if #v7 > 0 then
            createElement_4 = React.createElement
            v2 = {
                chips = v7,
                chipGroupRef = v6,
                animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
            }
            v2.skeletonCount = if not a1.isLoading then
                0
            else
                if not FFlagBuildFTUXChipInfiniteScroll then 3 else if not (#v7 > 0) then 3 else 1
            v4 = createElement_4(AnimatedChipGroupContainer, v2)
        elseif not a1.isLoading then
            createElement_3 = React.createElement
            v2 = {
                testId = "PromptChipGroup.Chips",
                chips = v7,
                size = ChipSize.Medium,
                variant = ChipGroupVariant.Row,
            }
            v2.ref = if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
                v6
            else
                if not FFlagBuildFTUXChipInfiniteScroll then nil else v6
            v4 = createElement_3(ChipGroup, v2)
        else
            createElement_4 = React.createElement
            v2 = {
                chips = v7,
                chipGroupRef = v6,
                animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
            }
            v2.skeletonCount = if not a1.isLoading then
                0
            else
                if not FFlagBuildFTUXChipInfiniteScroll then 3 else if not (#v7 > 0) then 3 else 1
            v4 = createElement_4(AnimatedChipGroupContainer, v2)
        end
    elseif not FFlagBuildFTUXChipInfiniteScroll then
        createElement_3 = React.createElement
        v2 = {
            testId = "PromptChipGroup.Chips",
            chips = v7,
            size = ChipSize.Medium,
            variant = ChipGroupVariant.Row,
        }
        v2.ref = if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
            v6
        else
            if not FFlagBuildFTUXChipInfiniteScroll then nil else v6
        v4 = createElement_3(ChipGroup, v2)
    elseif #v7 > 0 then
        createElement_4 = React.createElement
        v2 = {
            chips = v7,
            chipGroupRef = v6,
            animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
        }
        v2.skeletonCount = if not a1.isLoading then
            0
        else
            if not FFlagBuildFTUXChipInfiniteScroll then 3 else if not (#v7 > 0) then 3 else 1
        v4 = createElement_4(AnimatedChipGroupContainer, v2)
    elseif not a1.isLoading then
        createElement_3 = React.createElement
        v2 = {
            testId = "PromptChipGroup.Chips",
            chips = v7,
            size = ChipSize.Medium,
            variant = ChipGroupVariant.Row,
        }
        v2.ref = if FFlagBuildExperienceFTUXChipExhaustedTelemetry then
            v6
        else
            if not FFlagBuildFTUXChipInfiniteScroll then nil else v6
        v4 = createElement_3(ChipGroup, v2)
    else
        createElement_4 = React.createElement
        v2 = {
            chips = v7,
            chipGroupRef = v6,
            animateChips = FFlagBuildExperienceFTUXChipLoadInAnimation,
        }
        v2.skeletonCount = if not a1.isLoading then
            0
        else
            if not FFlagBuildFTUXChipInfiniteScroll then 3 else if not (#v7 > 0) then 3 else 1
        v4 = createElement_4(AnimatedChipGroupContainer, v2)
    end

    v3.Content = v4

    return createElement_2(View, v11, v3)
end