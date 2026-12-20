-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Experiences.ExperiencesSkeleton
-- Decompile time: 8.99 ms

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
local useTextSizeOffset = Foundation.Hooks.useTextSizeOffset
local u32 = {numColumns = 3}

local function getTextSizeAdjustedSquareExperienceTileHeight(a1) -- Line: 23; types: a1: number
    return function(a1_2) -- Line: 24; upvalues: a1 (val); types: a1_2: number
        return a1_2 + 80 + a1 * 3
    end
end

return function(a1)
    -- Line: 29
    -- upvalues: useLocalization (val), TextKeys (val), useTextSizeOffset (val), React (val), View (val), Skeleton (val)
    -- upvalues: Radius (val), SquareCollectionGridView (val), u32 (val)
    -- types: a1: table
    local v1 = useLocalization({experiences = TextKeys.Experiences})
    local u10 = useTextSizeOffset()

    return (React.createElement(
        SquareCollectionGridView,
        {
            layoutOrder = a1.layoutOrder,
            items = React.useMemo(
                function() -- Line: 65; upvalues: a1 (val)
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
                    -- Line: 40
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
                                    Size = UDim2.fromScale(1, 0.6),
                                    radius = Radius.Medium,
                                }
                            ),
                            NameSkeleton = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 2,
                                    Size = UDim2.fromScale(0.8, 0.18),
                                    radius = Radius.Medium,
                                }
                            ),
                            ButtonSkeleton = React.createElement(
                                Skeleton,
                                {
                                    LayoutOrder = 3,
                                    Size = UDim2.fromScale(0.6, 0.08),
                                    radius = Radius.Medium,
                                }
                            ),
                        }
                    )), "Skeleton_" .. a2
                end,
                {}
            ),
            getItemHeight = React.useMemo(
                function() -- Line: 36; upvalues: u10 (ref)
                    local u0 = u10
                    return function(a1) -- Line: 24; upvalues: u0 (val); types: a1: number
                        return a1 + 80 + u0 * 3
                    end
                end,
                {u10}
            ),
            title = v1.experiences,
            overrides = u32,
        }
    ))
end