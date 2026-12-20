-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildChatCarousel.useBuildChatCarouselViewModel
-- Decompile time: 19.40 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local ReactOtter = require(Parent.ReactOtter)

require(script.Parent.BuildChatCarouselTypes)

local buildChatCarouselSnap = require(script.Parent.buildChatCarouselSnap)
local useBuildChatCarouselDrag = require(script.Parent.useBuildChatCarouselDrag)
local FFlagBuildChatCardCarouselTelemetry = require(BuildExperience.Flags.FFlagBuildChatCardCarouselTelemetry)
local useTokens = Foundation.Hooks.useTokens
local u36 = {frequency = 3, dampingRatio = 1}

return function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), React (val), ReactOtter (val), buildChatCarouselSnap (val), u36 (val)
    -- upvalues: FFlagBuildChatCardCarouselTelemetry (val), useBuildChatCarouselDrag (val)
    local Medium = useTokens().Gap.Medium
    local u6 = #a1.cards
    local u10, u11 = React.useState(1)
    local v1, u16 = React.useState(Vector2.zero)
    local v2 = v1:Max(Vector2.zero)
    local u24, u25 = ReactOtter.useAnimatedBinding(0)
    local u29 = React.useRef(0)
    local u33 = React.useRef(1)
    local u37 = React.useRef(false)
    local u56 = React.useRef({
        selectedIndex = 1,
        selectedKeyIndex = 1,
        selectedKey = if a1.cards[1] == nil then nil else a1.cards[1].key,
        cards = a1.cards,
        setComposerText = a1.setComposerText,
        onSelectedIndexChanged = a1.onSelectedIndexChanged,
        cardWidth = v2.X,
    })
    u56.current.cards = a1.cards
    u56.current.setComposerText = a1.setComposerText
    u56.current.onSelectedIndexChanged = a1.onSelectedIndexChanged
    u56.current.cardWidth = v2.X
    local v3 = {Medium}
    local u71 = React.useCallback(
        function(a1)
            -- Line: 58
            -- upvalues: u56 (val), buildChatCarouselSnap (upval), Medium (val)
            -- types: a1: number
            return buildChatCarouselSnap.offsetForIndex(a1, u56.current.cardWidth, Medium)
        end,
        v3
    )
    local v4 = {u71, u25}
    local u79 = React.useCallback(
        function(a1, a2)
            -- Line: 63
            -- upvalues: u71 (val), u25 (val), ReactOtter (upval), u36 (upval)
            -- types: a1: number, a2: boolean
            local v1 = u71(a1)

            if a2 then
                u25((ReactOtter.instant(v1)))
                return
            end

            u25((ReactOtter.spring(v1, u36)))
        end,
        v4
    )
    local v5 = {u79}
    local u86 = React.useCallback(
        function(a1, a2)
            -- Line: 74
            -- upvalues: u56 (val), buildChatCarouselSnap (upval), u79 (val)
            -- upvalues: FFlagBuildChatCardCarouselTelemetry (upval), u11 (val)
            -- types: a1: number, a2: boolean?
            local current = u56.current
            local v1 = buildChatCarouselSnap.clampIndex(a1, #current.cards)

            u79(v1, false)

            if v1 == current.selectedIndex then
                if a2 and current.onSelectedIndexChanged ~= nil then
                    current.onSelectedIndexChanged(v1, #current.cards)
                end

                return
            end

            local selectedIndex = if not FFlagBuildChatCardCarouselTelemetry then
                nil
            else
                current.selectedIndex
            current.selectedIndex = v1

            u11(v1)

            if current.onSelectedIndexChanged ~= nil then
                if selectedIndex == nil then
                    current.onSelectedIndexChanged(v1, #current.cards)
                else
                    current.onSelectedIndexChanged(v1, #current.cards, selectedIndex)
                end
            end

            local v2 = current.cards[v1]
            current.selectedKey = if v2 == nil then nil else v2.key
            current.selectedKeyIndex = v1

            if v2 ~= nil and v2.onSelected ~= nil then
                v2.onSelected(current.setComposerText)
            end
        end,
        v5
    )
    local useEffect = React.useEffect
    local v6 = {v2.X, u6, u79}

    useEffect(
        function() -- Line: 103; upvalues: u56 (val), buildChatCarouselSnap (upval), u6 (val), u11 (val), u79 (val)
            local current = u56.current
            local v1 = buildChatCarouselSnap.clampIndex(current.selectedIndex, u6)

            if v1 ~= current.selectedIndex then
                current.selectedIndex = v1
                u11(v1)
            end

            u79(v1, true)
        end,
        v6
    )

    v6 = {u6}
    React.useEffect(
        function() -- Line: 114; upvalues: u56 (val), u6 (val)
            local current = u56.current

            if current.onSelectedIndexChanged ~= nil then
                current.onSelectedIndexChanged(current.selectedIndex, u6)
            end
        end,
        v6
    )

    v4 = a1.cards[u10]
    local key = if v4 == nil then nil else v4.key
    local v7 = {key, u10}

    React.useEffect(
        function() -- Line: 126; upvalues: u56 (val), key (val), u10 (val)
            local current = u56.current

            if key == current.selectedKey then
                return
            end

            local v1 = current.selectedKeyIndex == u10
            current.selectedKey = key
            current.selectedKeyIndex = u10
            local v2 = current.cards[u10]

            if v1 and v2 ~= nil and v2.onSelected ~= nil then
                v2.onSelected(current.setComposerText)
            end
        end,
        v7
    )

    v6 = useBuildChatCarouselDrag({
        onDragStarted = function()
            -- Line: 141
            -- upvalues: u56 (val), u24 (val), u29 (val), u33 (val), buildChatCarouselSnap (upval), Medium (val)
            -- upvalues: u37 (val), u25 (val), ReactOtter (upval)
            local current = u56.current
            local v1 = u24:getValue()
            u29.current = v1
            local selectedIndex = if not (0 < current.cardWidth) then
                current.selectedIndex
            else
                buildChatCarouselSnap.nearestIndexForOffset(v1, current.cardWidth + Medium, #current.cards)
            u33.current = selectedIndex
            u37.current = false

            u25((ReactOtter.instant(v1)))
        end,
        onDragChanged = function(a1)
            -- Line: 153
            -- upvalues: u56 (val), u37 (val), u71 (val), u33 (val), u29 (val), buildChatCarouselSnap (upval), u25 (val)
            -- upvalues: ReactOtter (upval)
            -- types: a1: number
            local current = u56.current
            u37.current = true
            local v1 = u71(u33.current)
            local v2 = u29.current + a1 - v1
            local v3 = buildChatCarouselSnap.applyEdgeResistance(v2, u33.current, #current.cards)

            u25((ReactOtter.instant(v1 + v3)))
        end,
        onDragEnded = function(a1, a2)
            -- Line: 162
            -- upvalues: u56 (val), u37 (val), u86 (val), u29 (val), u71 (val), u33 (val), buildChatCarouselSnap (upval)
            -- upvalues: Medium (val)
            -- types: a1: number, a2: number
            local current = u56.current

            if not u37.current then
                u86(current.selectedIndex)
                return
            end

            local v1 = u29.current + a1 - u71(u33.current)
            u86(buildChatCarouselSnap.resolveSnapIndex(u33.current, v1, a2, current.cardWidth + Medium, #current.cards, a1), true)
        end,
    })

    return {
        LayoutOrder = a1.LayoutOrder,
        testId = a1.testId,
        cards = a1.cards,
        selectedIndex = u10,
        cardSize = v2,
        stripOffset = u24,
        onViewportSizeChanged = React.useCallback(
            function(a1) -- Line: 184; upvalues: u16 (val); types: a1: userdata
                u16(a1.AbsoluteSize)
            end,
            {}
        ),
        onDragInputBegan = v6,
    }
end