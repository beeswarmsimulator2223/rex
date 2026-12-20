-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.usePageSideMargin
-- Decompile time: 1.51 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local CollectionItemSize = require(CollectionViews.CollectionViewTypes).CollectionItemSize
local useCollectionLayoutParams = require(CollectionViews.useCollectionLayoutParams)
local FormFactor = require(Parent.FormFactor).Enums.FormFactor
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local DiscoveryTypes = require(Parent.DiscoveryTypes)
local AppComposition = require(Parent.AppComposition)
local FFlagLuaAppCompositionAlways = (require(Parent.SharedFlags)).FFlagLuaAppCompositionAlways
local GAME_CAROUSEL_SIDE_COMPACT_PADDING = DiscoveryTypes.Constants.GAME_CAROUSEL_SIDE_COMPACT_PADDING
local GAME_CAROUSEL_SIDE_WIDE_PADDING = DiscoveryTypes.Constants.GAME_CAROUSEL_SIDE_WIDE_PADDING

return function(a1, a2)
    -- Line: 17
    -- upvalues: AppComposition (val), FFlagLuaAppCompositionAlways (val), useSelector (val), useAppPolicy (val)
    -- upvalues: FormFactor (val), GAME_CAROUSEL_SIDE_COMPACT_PADDING (val), GAME_CAROUSEL_SIDE_WIDE_PADDING (val)
    -- upvalues: useCollectionLayoutParams (val), CollectionItemSize (val)
    -- types: a1: userdata?, a2: boolean?
    local margin = AppComposition.useCompositionLayout().margin

    if FFlagLuaAppCompositionAlways then
        return margin
    end

    local v1 = useSelector(function(a1) -- Line: 25
        return a1.FormFactor
    end)
    local v2 = useCollectionLayoutParams(
        CollectionItemSize.Small,
        a1,
        false,
        if not useAppPolicy(function(a1) -- Line: 29
            return a1.useGridPageLayout()
        end) then
            {
                sideMargin = if v1 ~= FormFactor.COMPACT then
                    GAME_CAROUSEL_SIDE_WIDE_PADDING
                else
                    GAME_CAROUSEL_SIDE_COMPACT_PADDING,
            }
        else
            nil
    )

    if a2 then
        return margin
    end

    return v2.sideMargin
end