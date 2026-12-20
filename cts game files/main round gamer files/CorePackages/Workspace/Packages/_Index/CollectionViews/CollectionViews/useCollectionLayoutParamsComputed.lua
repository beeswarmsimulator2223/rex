-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.useCollectionLayoutParamsComputed
-- Decompile time: 5.09 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local useBreakpointXOrSmaller = Responsive.useBreakpointXOrSmaller
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local Signals = require(Parent.Signals)
local Display = require(Parent.Display)
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local u37 = game:DefineFastFlag("LuaAppFixComputedSideMarginResponsiveBreakpoint", false)
local CollectionLayoutCalculators = require(CollectionViews.CollectionLayoutCalculators)

require(CollectionViews.CollectionViewTypes)

local GAME_CAROUSEL_SIDE_COMPACT_PADDING = DiscoveryTypes.Constants.GAME_CAROUSEL_SIDE_COMPACT_PADDING
local GAME_CAROUSEL_SIDE_WIDE_PADDING = DiscoveryTypes.Constants.GAME_CAROUSEL_SIDE_WIDE_PADDING

return function(a1, a2)
    -- Line: 28
    -- upvalues: CollectionLayoutCalculators (val), useTokens (val), usePreferredInput (val), useAppPolicy (val)
    -- upvalues: React (val), Signals (val), useBreakpointXOrSmaller (val), u37 (val), Responsive (val), Display (val)
    -- upvalues: GAME_CAROUSEL_SIDE_COMPACT_PADDING (val), GAME_CAROUSEL_SIDE_WIDE_PADDING (val)
    -- types: a1: userdata?, a2: number?
    local u2 = CollectionLayoutCalculators
    local u4 = useTokens()
    local u6 = usePreferredInput()
    local u9 = useAppPolicy(function(a1) -- Line: 35
        return a1.useGridPageLayout()
    end)
    local u14, v1 = React.useMemo(
        function() -- Line: 39; upvalues: Signals (upval)
            return Signals.createSignal(false)
        end,
        {}
    )

    v1((useBreakpointXOrSmaller(if not u37 then Responsive.Keys.Medium else Responsive.Keys.Small)))

    local u35 = React.useMemo(
        function() -- Line: 47; upvalues: Signals (upval), Display (upval)
            return Signals.createComputed(function(a1) -- Line: 48; upvalues: Display (upval)
                local v1 = Display.GetDisplayStore(a1).getViewportSize(a1)
                return v1 and v1.X or 0
            end)
        end,
        {}
    )
    local u40, u41 = React.useMemo(
        function() -- Line: 56; upvalues: u35 (val), Signals (upval)
            return Signals.createSignal((u35(false)))
        end,
        {}
    )
    local v2 = {u35, u40, u14, a2, u2, u4, u9}
    local u58 = React.useMemo(
        function()
            -- Line: 62
            -- upvalues: Signals (upval), a2 (val), u9 (val), u14 (val), GAME_CAROUSEL_SIDE_COMPACT_PADDING (upval)
            -- upvalues: GAME_CAROUSEL_SIDE_WIDE_PADDING (upval), u35 (val), u40 (val), u2 (val), u4 (val)
            return Signals.createComputed(function(a1)
                -- Line: 63
                -- upvalues: a2 (upval), u9 (upval), u14 (upval), GAME_CAROUSEL_SIDE_COMPACT_PADDING (upval)
                -- upvalues: GAME_CAROUSEL_SIDE_WIDE_PADDING (upval), u35 (upval), u40 (upval), u2 (upval), u4 (upval)
                if a2 then
                    return a2
                end

                if u9 then
                    return u2.calculateSideMargin(u40(a1), u4, (u35(a1)))
                end

                if u14(a1) then
                    return GAME_CAROUSEL_SIDE_COMPACT_PADDING
                end

                return GAME_CAROUSEL_SIDE_WIDE_PADDING
            end)
        end,
        v2
    )
    local v3 = {u35, u40, u2, u4}
    local u67 = React.useMemo(
        function() -- Line: 87; upvalues: Signals (upval), u35 (val), u40 (val), u2 (val), u4 (val)
            return Signals.createComputed(function(a1)
                -- Line: 88
                -- upvalues: u35 (upval), u40 (upval), u2 (upval), u4 (upval)
                return u2.calculateColumnGap(u40(a1), u4, (u35(a1)))
            end)
        end,
        v3
    )
    local v4 = {u40, u58, u67, u2, u4}
    local u77 = React.useCallback(
        function(a1) -- Line: 95; upvalues: Signals (upval), u40 (val), u58 (val), u67 (val), u2 (val), u4 (val)
            return Signals.createComputed(function(a1_2)
                -- Line: 96
                -- upvalues: u40 (upval), u58 (upval), u67 (upval), u2 (upval), a1 (val), u4 (upval)
                return u2.calculateNumColumns(u40(a1_2), u58(a1_2), u67(a1_2), a1, u4)
            end)
        end,
        v4
    )
    local v5 = {u41}
    local u83 = React.useCallback(
        function(a1) -- Line: 105; upvalues: u41 (val); types: a1: userdata
            u41(a1.X)
        end,
        v5
    )
    local v6 = {u83, a1}

    React.useEffect(
        function() -- Line: 113; upvalues: a1 (val), u83 (val)
            local u15 = nil

            if a1 then
                u83(a1.AbsoluteSize)

                u15 = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 117
                    -- upvalues: u83 (upval), a1 (upval)
                    u83(a1.AbsoluteSize)
                end)
            end

            return function() -- Line: 121; upvalues: u15 (ref)
                if u15 then
                    u15:Disconnect()
                end
            end
        end,
        v6
    )

    return (React.useCallback(
        function(a1)
            -- Line: 129
            -- upvalues: Signals (upval), u77 (val), u67 (val), u58 (val), u2 (val), u6 (val), u4 (val)
            return Signals.createComputed(function(a1_2)
                -- Line: 130
                -- upvalues: u77 (upval), a1 (val), u67 (upval), u58 (upval), u2 (upval), u6 (upval), u4 (upval)
                local v1 = u77(a1)(a1_2)
                local v2 = u67(a1_2)
                local v3 = u58(a1_2)

                return {
                    numColumns = v1,
                    fractionalItemAmount = u2.calculateFractionalItemAmount(a1, u6),
                    columnGap = v2,
                    sideMargin = v3,
                    verticalPadding = u2.calculateVerticalPadding(u4, a1),
                    maxTilesToShow = u2.calculateMaxTilesToShow(u6),
                }
            end)
        end,
        {u77, u67, u58, u6, u4, u2}
    ))
end