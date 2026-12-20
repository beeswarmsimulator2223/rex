-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PYMKCarousel.PYMKCarousel.Components.PYMKCarouselComponent.useContactsContext
-- Decompile time: 2.55 ms

local PYMKCarousel = script:FindFirstAncestor("PYMKCarousel")
local dependencies = require(PYMKCarousel.dependencies)
local Parent = PYMKCarousel.Parent
local React = require(Parent.React)
local tutils = require(Parent.tutils)
local useSelector = dependencies.Hooks.useSelector
local RoduxFriends = dependencies.RoduxFriends
local RecommendationContextType = RoduxFriends.Enums.RecommendationContextType

require(PYMKCarousel.Common.DirectRecommendationTypes)

local FFlagLuaAppEnableSduiHomePage = require(Parent.SharedFlags).FFlagLuaAppEnableSduiHomePage
local FFlagPymkCarouselExtendProps = (require(Parent.SharedFlags)).FFlagPymkCarouselExtendProps

return function(a1, a2)
    -- Line: 33
    -- upvalues: FFlagLuaAppEnableSduiHomePage (val), FFlagPymkCarouselExtendProps (val), useSelector (val)
    -- upvalues: RoduxFriends (val), tutils (val), React (val), RecommendationContextType (val)
    -- types: a2: table?
    local u20

    if FFlagLuaAppEnableSduiHomePage then
        u20 = a2 or {}
    elseif not FFlagPymkCarouselExtendProps then
        u20 = useSelector(
            function(a1) -- Line: 48; upvalues: RoduxFriends (upval)
                local v1 = tostring(a1.LocalUserId)
                return RoduxFriends.Selectors.selectRecommendationsForUserId(a1)(v1) or {}
            end,
            tutils.shallowEqual
        )
    else
        local shallowEqual = tutils.shallowEqual
        local v1 = useSelector(
            function(a1) -- Line: 42; upvalues: RoduxFriends (upval)
                local v1 = tostring(a1.LocalUserId)
                return RoduxFriends.Selectors.selectRecommendationsForUserId(a1)(v1) or {}
            end,
            shallowEqual
        )
        u20 = a2 or v1
    end

    return (React.useMemo(
        function() -- Line: 54; upvalues: a1 (val), RecommendationContextType (upval), u20 (ref)
            local id, v1
            local v2 = {}
            local v3 = nil
            local v4 = nil

            for i, j in a1, v3, v4 do
                if j.recommendationContextType == RecommendationContextType.Contacts then
                    id = j.id
                    v1 = u20[id]

                    if v1 then
                        v2[id] = {
                            isLoading = false,
                            name = v1.entityDisplayName or "",
                            avatarThumbnailUrl = v1.thumbnailEntities and v1.thumbnailEntities.headshotImageUrl or "",
                        }
                    end
                end
            end

            return {contacts = v2}
        end,
        {a1, u20}
    ))
end