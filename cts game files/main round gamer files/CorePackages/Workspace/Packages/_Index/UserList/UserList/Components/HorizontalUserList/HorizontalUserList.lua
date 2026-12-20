-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Components.HorizontalUserList.HorizontalUserList
-- Decompile time: 9.06 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local View = (require(Parent.Foundation)).View

require(UserList.Common.Types)

local Enums = require(UserList.Common.Enums)
local useCompactTileHeight = require(UserList.Common.useCompactTileHeight)
local Cryo = require(Parent.Cryo)
local CollectionViews = require(Parent.CollectionViews)
local CollectionCarousel = CollectionViews.CollectionCarousel
local useCollectionLayoutParams = CollectionViews.useCollectionLayoutParams
local usePageSideMargin = CollectionViews.usePageSideMargin
local CollectionItemSize = CollectionViews.CollectionViewTypes.CollectionItemSize
local useEntities = require(UserList.Hooks.useEntities)
local useEntitySelectionHandler = require(UserList.Hooks.useEntitySelectionHandler)
local useRenderEntity = require(UserList.Hooks.useRenderEntity)
local useIsWideMode = require(Parent.SocialCommon).Hooks.useIsWideMode
local u58 = game:DefineFastFlag("AdjustHorizontalUserListSizeForMobile", false)
local FFlagLuaAppCompositionAlways = require(Parent.SharedFlags).FFlagLuaAppCompositionAlways
local FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint = require(Parent.SharedFlags).FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint
local FFlagUserListRowSelectionOriginSource = require(UserList.Flags.FFlagUserListRowSelectionOriginSource)

return function(a1)
    -- Line: 55
    -- upvalues: FFlagLuaAppCompositionAlways (val), React (val), useIsWideMode (val), u58 (val)
    -- upvalues: CollectionItemSize (val), usePageSideMargin (val), useCollectionLayoutParams (val)
    -- upvalues: useCompactTileHeight (val), useEntities (val), useEntitySelectionHandler (val)
    -- upvalues: FFlagUserListRowSelectionOriginSource (val), useRenderEntity (val), Enums (val), Cryo (val)
    -- upvalues: FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint (val), View (val), CollectionCarousel (val)
    -- types: a1: table
    local appCompositionEnabled = FFlagLuaAppCompositionAlways or a1.appCompositionEnabled
    local v1, v2 = React.useState(nil)
    local v3 = React.useRef(nil)
    local v4 = a1.scrollingFrameRef or v3
    local v5 = useIsWideMode()
    local Small = if not u58 then
        CollectionItemSize.Small
    else
        if not v5 then CollectionItemSize.Medium else CollectionItemSize.Small
    local v6 = if FFlagLuaAppCompositionAlways then nil else usePageSideMargin(v1)
    local v7 = useCollectionLayoutParams(
        Small,
        v1,
        true,
        {sideMargin = if not appCompositionEnabled then v6 else nil}
    )
    local u49 = useCompactTileHeight()
    local v8 = {u49}
    local v9 = React.useCallback(
        function(a1) -- Line: 72; upvalues: u49 (val); types: a1: number
            return u49
        end,
        v8
    )
    local u81 = useRenderEntity({
        entitiesMap = (useEntities(a1.entities)).entitiesMap,
        onActivated = useEntitySelectionHandler(a1.onRowSelected, if not FFlagUserListRowSelectionOriginSource then nil else a1.rowSelectionConfig),
        renderRow = a1.renderRow,
        layoutMode = Enums.LayoutMode.Horizontal,
        configs = a1.listConfigs,
    })
    local v10 = {u81}
    local v11 = React.useCallback(
        function(a1, a2, a3, a4)
            -- Line: 90
            -- upvalues: u81 (val)
            -- types: a1: string, a2: number, a3: userdata, a4: number?
            return (u81(a1, a2, a3)), a1
        end,
        v10
    )
    local useMemo = React.useMemo
    local v12 = {a1.entities}
    local v13 = useMemo(
        function() -- Line: 97; upvalues: a1 (val)
            local v1 = {}

            for i, j in a1.entities do
                table.insert(v1, j.id)
            end

            return v1
        end,
        v12
    )
    local join = Cryo.Dictionary.join
    local collectionCarouselConfigs = a1.collectionCarouselConfigs or {}
    local v14 = {title = a1.header and a1.header.title or nil}
    v14.onActivateHeader = a1.header and a1.header.onTitleActivated or nil
    v14.headerMenuItems = if not FFlagLuaAppLegacyHomePersonalizedRecommendationsEntryPoint then
        nil
    else
        if not a1.header then nil else a1.header.menuItems
    v14.containerRef = v2
    v14.scrollingFrameRef = v4
    v14.items = v13
    v14.renderItem = v11
    v14.getItemHeight = v9
    v14.collectionItemSize = if not appCompositionEnabled then nil else Small
    v14.numColumns = if not appCompositionEnabled then v7.numColumns else nil
    v14.fractionalItemAmount = if not appCompositionEnabled then v7.fractionalItemAmount else nil
    v14.columnGap = if not appCompositionEnabled then v7.columnGap else nil
    v14.sideMargin = if not appCompositionEnabled then v7.sideMargin else nil
    v14.maxItemsToShow = v7.maxTilesToShow
    v14.scrollingEnabledOverride = a1.scrollEnabled

    return React.createElement(
        View,
        {tag = "size-0-full auto-x row", LayoutOrder = a1.layoutOrder},
        {
            React.createElement(
                CollectionCarousel,
                (join(
                    {},
                    collectionCarouselConfigs,
                    v14
                ))
            ),
        }
    )
end