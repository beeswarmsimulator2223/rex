-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKCarouselComponent.usePYMKCarouselItemList
-- Decompile time: 1.59 ms

local Parent = script.Parent.Parent.Parent
local React = (require(Parent.dependencies)).React
local BtnValues = (require(Parent.Analytics)).BtnValues
local getFIntPYMKSeeAllTileLimit = require(Parent.Flags.getFIntPYMKSeeAllTileLimit)

require(Parent.Common.DirectRecommendationTypes)

return function(a1)
    -- Line: 18
    -- upvalues: React (val), BtnValues (val), getFIntPYMKSeeAllTileLimit (val)
    -- types: a1: table
    return React.useMemo(
        function() -- Line: 24; upvalues: a1 (val), BtnValues (upval), getFIntPYMKSeeAllTileLimit (upval)
            if not a1.findFriendsTileEnabled and not a1.seeAllTileEnabled then
                return a1.recommendationIds
            end

            local v1 = table.clone(a1.recommendationIds)

            if a1.findFriendsTileEnabled then
                table.insert(
                    v1,
                    1,
                    {isButtonTile = true, id = BtnValues.FindFriends.rawValue()}
                )

                if a1.recommendationCount == 0 then
                    table.insert(
                        v1,
                        {id = "_findFriendsTooltip", isTooltip = true}
                    )
                end
            end

            if a1.seeAllTileEnabled then
                local recommendationCount = a1.recommendationCount

                if getFIntPYMKSeeAllTileLimit() < recommendationCount then
                    table.insert(
                        v1,
                        {isButtonTile = true, id = BtnValues.SeeAll.rawValue()}
                    )
                end
            end

            return v1
        end,
        {a1.recommendationIds, a1.findFriendsTileEnabled}
    )
end