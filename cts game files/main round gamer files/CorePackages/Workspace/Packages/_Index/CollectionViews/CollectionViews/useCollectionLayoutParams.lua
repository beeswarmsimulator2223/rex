-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.useCollectionLayoutParams
-- Decompile time: 6.82 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local React = require(Parent.React)
local useDesignTokens = (require(Parent.Style)).useDesignTokens
local useTokens = require(Parent.Foundation).Hooks.useTokens
local usePreferredInput = (require(Parent.Responsive)).usePreferredInput
local Display = require(Parent.Display)
local useStore = require(Parent.RoactUtils).Hooks.RoactRodux.useStore
local CollectionLayoutCalculators = require(CollectionViews.CollectionLayoutCalculators)
local calculateItemWidth = require(CollectionViews.calculateItemWidth)

require(CollectionViews.CollectionViewTypes)

local FFlagLuaAppLayoutParamsInContext = require(Parent.SharedFlags).FFlagLuaAppLayoutParamsInContext
local FFlagSduiComponentsUseFoundationTokens = require(Parent.SharedFlags).FFlagSduiComponentsUseFoundationTokens
local u53 = game:DefineFastFlag("LuaAppUseDisplayStoreForCollectionLayoutParams", false)

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 36
    -- upvalues: useStore (val), u53 (val), Display (val), CollectionLayoutCalculators (val)
    -- upvalues: FFlagLuaAppLayoutParamsInContext (val), FFlagSduiComponentsUseFoundationTokens (val), useTokens (val)
    -- upvalues: useDesignTokens (val), usePreferredInput (val), React (val), calculateItemWidth (val)
    -- types: a2: userdata?, a3: boolean?, a4: table?, a6: userdata?
    local columnGap, fractionalItemAmount, loadMoreThreshold, numColumns, sideMargin
    local u7 = useStore()
    local ScreenSize = if not u53 then
        u7:getState().ScreenSize
    else
        Display.GetDisplayStore(false).getViewportSize(false)

    if not ScreenSize then
        ScreenSize = Vector2.new(0, 0)
    end

    local u30 = a5

    if not u30 then
        u30 = CollectionLayoutCalculators
    end

    if not a4 then
        sideMargin = nil
    else
        sideMargin = a4.sideMargin

        if not sideMargin then
            sideMargin = nil
        end
    end

    if not a4 then
        columnGap = nil
    else
        columnGap = a4.columnGap

        if not columnGap then
            columnGap = nil
        end
    end

    if not a4 then
        numColumns = nil
    else
        numColumns = a4.numColumns

        if not numColumns then
            numColumns = nil
        end
    end

    if not a4 then
        fractionalItemAmount = nil
    else
        fractionalItemAmount = a4.fractionalItemAmount

        if not fractionalItemAmount then
            fractionalItemAmount = nil
        end
    end

    if not a4 then
        loadMoreThreshold = nil
    else
        loadMoreThreshold = a4.loadMoreThreshold

        if not loadMoreThreshold then
            loadMoreThreshold = nil
        end
    end

    local verticalPadding = a4 and a4.verticalPadding or nil
    local u58 = if FFlagLuaAppLayoutParamsInContext then
        useTokens()
    else
        if not FFlagSduiComponentsUseFoundationTokens then useDesignTokens() else useTokens()
    local u62 = usePreferredInput()
    local v1 = verticalPadding or u30.calculateVerticalPadding(u58, a1)
    local v2 = u30.calculateMaxTilesToShow(u62)
    local u111 = React.useRef(nil)

    if u111.current == nil then
        u111.current = a6 or ScreenSize
    end

    local X = u111.current.X
    local u173, u174 = React.useState(function()
        -- Line: 82
        -- upvalues: sideMargin (val), u30 (val), X (val), u58 (val), ScreenSize (val)
        return sideMargin or u30.calculateSideMargin(X, u58, ScreenSize.X)
    end)
    local u191, u192 = React.useState(function()
        -- Line: 85
        -- upvalues: columnGap (val), u30 (val), X (val), u58 (val), ScreenSize (val)
        return columnGap or u30.calculateColumnGap(X, u58, ScreenSize.X)
    end)
    local u208, u209 = React.useState(function()
        -- Line: 88
        -- upvalues: fractionalItemAmount (val), u30 (val), a1 (val), u62 (val)
        return fractionalItemAmount or u30.calculateFractionalItemAmount(a1, u62)
    end)
    local u224, u225 = React.useState(function()
        -- Line: 92
        -- upvalues: numColumns (val), u30 (val), X (val), u173 (val), u191 (val), a1 (val), u58 (val)
        return numColumns or u30.calculateNumColumns(X, u173, u191, a1, u58)
    end)
    local v3, u237 = React.useState(function() -- Line: 96; upvalues: loadMoreThreshold (val), u30 (val), X (val)
        return loadMoreThreshold or u30.calculateLoadMoreThreshold(X)
    end)
    local v4, u260 = React.useState(function()
        -- Line: 101
        -- upvalues: a3 (val), calculateItemWidth (upval), u224 (val), u191 (val), u173 (val), X (val), u208 (val)
        if a3 then
            return calculateItemWidth(u224, u191, u173, X, u208)
        end

        return 1
    end)
    local v5 = {
        a1,
        a3,
        columnGap,
        sideMargin,
        numColumns,
        fractionalItemAmount,
        loadMoreThreshold,
        u58,
        u7,
    }
    local u292 = React.useCallback(
        function(a1_2)
            -- Line: 110
            -- upvalues: u53 (upval), Display (upval), u7 (val), sideMargin (val), u30 (val), u58 (val), u174 (val)
            -- upvalues: columnGap (val), u192 (val), numColumns (val), a1 (val), u225 (val), fractionalItemAmount (val)
            -- upvalues: u62 (val), u209 (val), loadMoreThreshold (val), u237 (val), u111 (val), a3 (val)
            -- upvalues: calculateItemWidth (upval), u260 (val)
            -- types: a1_2: userdata
            local X = a1_2.X
            local X_2 = if not u53 then
                u7:getState().ScreenSize and u7:getState().ScreenSize.X or 0
            else
                Display.GetDisplayStore(false).getViewportSize(false)
                    and Display.GetDisplayStore(false).getViewportSize(false).X
                    or 0
            local v1 = sideMargin or u30.calculateSideMargin(X, u58, X_2)

            u174(v1)

            local v2 = columnGap or u30.calculateColumnGap(X, u58, X_2)
            u192(v2)

            local v3 = numColumns or u30.calculateNumColumns(X, v1, v2, a1, u58)
            u225(v3)

            local v4 = fractionalItemAmount or u30.calculateFractionalItemAmount(a1, u62)
            u209(v4)
            u237(loadMoreThreshold or u30.calculateLoadMoreThreshold(X))

            u111.current = a1_2

            if a3 then
                u260((calculateItemWidth(v3, v2, v1, X, v4)))
            end
        end,
        v5
    )
    local v6 = {u292, a2}

    React.useEffect(
        function() -- Line: 170; upvalues: a2 (val), u292 (val)
            local u15 = nil

            if a2 then
                u292(a2.AbsoluteSize)

                u15 = (a2:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 174
                    -- upvalues: u292 (upval), a2 (upval)
                    u292(a2.AbsoluteSize)
                end)
            end

            return function() -- Line: 178; upvalues: u15 (ref)
                if u15 then
                    u15:Disconnect()
                end
            end
        end,
        v6
    )

    return {
        numColumns = u224,
        fractionalItemAmount = u208,
        columnGap = u191,
        sideMargin = u173,
        verticalPadding = v1,
        maxTilesToShow = v2,
        itemWidth = v4,
        loadMoreThreshold = v3,
    }
end