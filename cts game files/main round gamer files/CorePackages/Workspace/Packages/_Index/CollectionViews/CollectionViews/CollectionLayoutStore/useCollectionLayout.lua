-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CollectionViews.CollectionViews.CollectionLayoutStore.useCollectionLayout
-- Decompile time: 1.09 ms

local CollectionViews = script:FindFirstAncestor("CollectionViews")
local Parent = CollectionViews.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)
local AppComposition = require(Parent.AppComposition)
local CollectionItemSize = (require(CollectionViews.CollectionViewTypes)).CollectionItemSize
local CollectionLayoutStoreContext = require(CollectionViews.CollectionLayoutStore.CollectionLayoutStoreContext)
local getMainCollectionLayoutStore = require(CollectionViews.CollectionLayoutStore.getMainCollectionLayoutStore)

return function(a1)
    -- Line: 23
    -- upvalues: Foundation (val), CollectionItemSize (val), AppComposition (val), React (val)
    -- upvalues: CollectionLayoutStoreContext (val), getMainCollectionLayoutStore (val), SignalsReact (val)
    local u4 = Foundation.Hooks.useTokens()
    local Small = a1 or CollectionItemSize.Small
    local u10 = AppComposition.useCompositionLayout()
    local u18 = React.useContext(CollectionLayoutStoreContext)

    if not u18 then
        u18 = getMainCollectionLayoutStore(false)
    end

    local u26 = SignalsReact.useSignalState(u18.getItemsPerRow[Small])

    return React.useMemo(
        function() -- Line: 33; upvalues: u10 (val), u4 (val), u26 (val), u18 (val)
            return {
                margin = u10.margin,
                gutter = u10.gutter,
                carouselPeek = u10.carouselPeek,
                verticalGap = u4.Gap.Large,
                itemsPerRow = u26,
                getContainerWidth = u18.getContainerWidth,
                getDesignSpaceContainerWidth = u18.getDesignSpaceContainerWidth,
            }
        end,
        {u10, u26, u4, u18}
    )
end