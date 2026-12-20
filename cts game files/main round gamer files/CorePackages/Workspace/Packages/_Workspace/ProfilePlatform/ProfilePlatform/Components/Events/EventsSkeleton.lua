-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Events.EventsSkeleton
-- Decompile time: 5.66 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Foundation = require(Parent.Foundation)
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local View = Foundation.View
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset
local GameCollections = require(Parent.GameCollections)
local CollectionCarousel = require(Parent.CollectionViews).CollectionCarousel
local useGetGameTileHeight = GameCollections.useGetGameTileHeight
local useDesignTokens = (require(Parent.Style)).useDesignTokens

return function(a1)
    -- Line: 21
    -- upvalues: useLocalization (val), TextKeys (val), useTextSizeOffset (val), useDesignTokens (val)
    -- upvalues: useGetGameTileHeight (val), React (val), View (val), Skeleton (val), Radius (val)
    -- upvalues: CollectionCarousel (val)
    -- types: a1: table
    local v1 = useLocalization({events = TextKeys.EventsListTitle})
    local v2 = useTextSizeOffset()
    local v3 = useDesignTokens()

    return React.createElement(
        CollectionCarousel,
        {
            hideHeaderButton = true,
            numColumns = 1,
            fractionalItemAmount = 0.33,
            sideMargin = 0,
            title = v1.events,
            items = React.useMemo(
                function() -- Line: 63; upvalues: a1 (val)
                    local v1 = {}
                    local numSkeletons = a1.numSkeletons

                    for i = 1, numSkeletons do
                        table.insert(v1, i)
                    end

                    return v1
                end,
                {a1.numSkeletons}
            ),
            renderItem = React.useCallback(
                function(a1, a2, a3)
                    -- Line: 38
                    -- upvalues: React (upval), View (upval), Skeleton (upval), Radius (upval)
                    -- types: a2: number
                    return (React.createElement(
                        View,
                        {tag = "col gap-medium radius-medium", LayoutOrder = a2, Size = a3},
                        {
                            ThumbnailSkeleton = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 1,
                                    Size = UDim2.fromScale(1, 0.6),
                                    radius = Radius.Medium,
                                }
                            ),
                            NameSkeleton = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 2,
                                    Size = UDim2.fromScale(0.8, 0.15),
                                    radius = Radius.Medium,
                                }
                            ),
                            ButtonSkeleton = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 3,
                                    Size = UDim2.fromScale(1, 0.1),
                                    radius = Radius.Medium,
                                }
                            ),
                        }
                    )), "Skeleton_" .. a2
                end,
                {}
            ),
            getItemHeight = useGetGameTileHeight(false, "Event", true, false, false, v2, v3.Size.Size_700 + v3.Size.Size_200),
            columnGap = v3.Size.Size_300,
        }
    )
end