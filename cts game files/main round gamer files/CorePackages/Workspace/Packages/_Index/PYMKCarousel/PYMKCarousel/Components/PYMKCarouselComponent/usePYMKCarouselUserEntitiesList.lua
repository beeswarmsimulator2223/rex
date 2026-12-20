-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKCarouselComponent.usePYMKCarouselUserEntitiesList
-- Decompile time: 1.23 ms

local Parent = script.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local Dash = require(Parent_2.Dash)
local EntityType = require(Parent_2.UserList).Enums.EntityType
local RecommendationContextType = dependencies.RoduxFriends.Enums.RecommendationContextType

require(Parent.Common.DirectRecommendationTypes)

return function(a1) -- Line: 15; upvalues: React (val), Dash (val), RecommendationContextType (val), EntityType (val)
    return React.useMemo(
        function()
            -- Line: 16
            -- upvalues: Dash (upval), a1 (val), RecommendationContextType (upval), EntityType (upval)
            return Dash.map(
                Dash.filter(
                    a1,
                    function(a1) -- Line: 18
                        return not a1.isButtonTile and not a1.isTooltip
                    end
                ),
                function(a1) -- Line: 22; upvalues: RecommendationContextType (upval), EntityType (upval)
                    local v1 = {id = a1.id}
                    local Contact = if a1.recommendationContextType
                        ~= RecommendationContextType.Contacts then
                        EntityType.User
                    else
                        EntityType.Contact
                    v1.type = Contact

                    return v1
                end
            )
        end,
        {a1}
    )
end