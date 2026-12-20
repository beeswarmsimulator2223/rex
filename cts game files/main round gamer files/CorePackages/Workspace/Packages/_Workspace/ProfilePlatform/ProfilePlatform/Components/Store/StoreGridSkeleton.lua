-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Store.StoreGridSkeleton
-- Decompile time: 3.17 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local SquareCollectionGridView = require(ProfilePlatform.BaseComponents.CollectionGridViews.SquareCollectionGridView)
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Foundation = require(Parent.Foundation)
local Skeleton = Foundation.Skeleton
local Radius = Foundation.Enums.Radius
local View = Foundation.View

local function u30(a1) -- Line: 21; types: a1: number
    return a1 + 49
end

return function(a1)
    -- Line: 25
    -- upvalues: useLocalization (val), TextKeys (val), React (val), View (val), Skeleton (val), Radius (val)
    -- upvalues: SquareCollectionGridView (val), u30 (val)
    -- types: a1: table
    return React.createElement(
        SquareCollectionGridView,
        {
            layoutOrder = a1.layoutOrder,
            items = React.useMemo(
                function() -- Line: 55; upvalues: a1 (val)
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
                    -- Line: 30
                    -- upvalues: React (upval), View (upval), Skeleton (upval), Radius (upval)
                    -- types: a2: number
                    return (React.createElement(
                        View,
                        {tag = "col gap-small radius-medium", LayoutOrder = a2, Size = a3},
                        {
                            ThumbnailSkeleton = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 1,
                                    Size = UDim2.fromScale(1, 0.7),
                                    radius = Radius.Medium,
                                }
                            ),
                            NameSkeleton = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 2,
                                    Size = UDim2.fromScale(0.8, 0.09),
                                    radius = Radius.Medium,
                                }
                            ),
                            ButtonSkeleton = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 3,
                                    Size = UDim2.fromScale(0.6, 0.09),
                                    radius = Radius.Medium,
                                }
                            ),
                        }
                    )), "Skeleton_" .. a2
                end,
                {}
            ),
            getItemHeight = u30,
            title = (useLocalization({store = TextKeys.Store})).store,
            overrides = {numColumns = a1.numColumns or 3},
        }
    )
end