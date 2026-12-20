-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.PlaceholderGameGrid
-- Decompile time: 4.40 ms

local GameCollections = script:FindFirstAncestor("GameCollections")
local Parent = GameCollections.Parent
local React = require(Parent.React)
local GameTileConstants = (require(Parent.GameTile)).GameTileConstants
local Responsive = require(Parent.Responsive)
local usePreferredInput = Responsive.usePreferredInput
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local CollectionViews = require(Parent.CollectionViews)
local CollectionGrid = CollectionViews.CollectionGrid
local useCollectionLayout = CollectionViews.useCollectionLayout
local useGetGameTileHeight = require(GameCollections.useGetGameTileHeight)
local useGameCollectionLayoutParams = require(GameCollections.useGameCollectionLayoutParams)
local getGameTileCollectionItemSize = require(Parent.GameTile).getGameTileCollectionItemSize
local FFlagLuaAppCompositionAlways = (require(Parent.SharedFlags)).FFlagLuaAppCompositionAlways
local u40 = {}

local function renderItem(a1, a2, a3, a4) -- Line: 41
    return nil, "placeholder"
end

return React.memo(function(a1)
    -- Line: 48
    -- upvalues: useAppPolicy (val), usePreferredInput (val), Responsive (val), FFlagLuaAppCompositionAlways (val)
    -- upvalues: getGameTileCollectionItemSize (val), React (val), useGameCollectionLayoutParams (val)
    -- upvalues: useCollectionLayout (val), GameTileConstants (val), useGetGameTileHeight (val), u40 (val)
    -- upvalues: CollectionGrid (val), renderItem (val)
    -- types: a1: table
    local v1
    local v2 = useAppPolicy(function(a1) -- Line: 50
        return a1.useGridPageLayout()
    end)
    local v3 = usePreferredInput()
    local isHoverSupportEnabled = a1.isHoverSupportEnabled
        and v2 and v3 == Responsive.Input.Pointer
    local v4 = a1.gameTileLayoutType or "Narrow"
    local appCompositionEnabled = FFlagLuaAppCompositionAlways

    if not appCompositionEnabled then
        appCompositionEnabled = a1.appCompositionEnabled
    end

    local v5, v6 = React.useState(nil)
    React.useRef(v5).current = v5
    local u50 = useGameCollectionLayoutParams(
        v4,
        v5,
        false,
        if not v2 then {sideMargin = a1.sideMargin} else nil
    )
    local itemsPerRow = (useCollectionLayout(if not appCompositionEnabled then nil else getGameTileCollectionItemSize(v4))).itemsPerRow
    local numColumns = if not appCompositionEnabled then u50.numColumns else itemsPerRow
    local v7 = a1.shouldHideTileTitle or false
    local v8 = a1.shouldHideTileMetadata or false
    local v9 = useGetGameTileHeight(isHoverSupportEnabled, v4, a1.containedTile or false, v8, v7, nil, nil, GameTileConstants.TileTextLines[v4] and GameTileConstants.TileTextLines[v4].titleTextLines)

    if not FFlagLuaAppCompositionAlways then
        local u102 = React.useRef(0)
        local useEffect = React.useEffect
        local v10 = {u50.numColumns, a1.onItemsPerRowChanged, u102, appCompositionEnabled}

        useEffect(
            function() -- Line: 101; upvalues: appCompositionEnabled (val), u50 (val), u102 (val), a1 (val)
                if not appCompositionEnabled and u50.numColumns ~= u102.current then
                    u102.current = u50.numColumns

                    if a1.onItemsPerRowChanged then
                        a1.onItemsPerRowChanged(u50.numColumns)
                    end
                end
            end,
            v10
        )
    end

    local u122 = math.clamp(a1.numRows, 0, 4)

    return React.createElement(
        React.Fragment,
        nil,
        {
            GameGrid = React.createElement(
                CollectionGrid,
                {
                    hideHeaderButton = true,
                    collectionItemSize = if not appCompositionEnabled then nil else v1,
                    title = if not (u122 > 0) then nil else a1.title,
                    headerComponent = a1.headerComponent,
                    containerRef = v6,
                    verticalScrollingFrameRef = a1.verticalScrollingFrameRef,
                    items = React.useMemo(
                        function() -- Line: 124; upvalues: numColumns (val), u122 (val), u40 (upval)
                            local v1 = {}
                            local v2 = numColumns * u122

                            for i = 1, v2 do
                                table.insert(v1, u40)
                            end

                            return v1
                        end,
                        {numColumns, u122}
                    ),
                    renderItem = renderItem,
                    getItemHeight = v9,
                    numColumns = if not appCompositionEnabled then u50.numColumns else nil,
                    columnGap = if not appCompositionEnabled then u50.columnGap else nil,
                    sideMargin = if not appCompositionEnabled then u50.sideMargin else nil,
                }
            ),
        }
    )
end)