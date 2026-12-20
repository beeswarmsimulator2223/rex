-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel.Components.Carousel.CarouselContainer
-- Decompile time: 2.47 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local React = require(Parent.React)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local Carousel = require(script.Parent.Carousel)
local Navigation = require(Parent.Navigation)
local useSocialCarouselAnalytics = require(SocialCarousel.Analytics.useSocialCarouselAnalytics)
local useTilesSeenCollection = require(SocialCarousel.Analytics.useTilesSeenCollection)
local AppPage = RobloxAppEnums.AppPage
local useNavigation = Navigation.useNavigation
local FFlagShowRequestsInCarouselForAllUsers = (require(Parent.SharedFlags)).FFlagShowRequestsInCarouselForAllUsers

return function(a1)
    -- Line: 20
    -- upvalues: useSocialCarouselAnalytics (val), useTilesSeenCollection (val), useNavigation (val), React (val)
    -- upvalues: AppPage (val), Carousel (val), FFlagShowRequestsInCarouselForAllUsers (val)
    -- types: a1: table
    local u2 = useSocialCarouselAnalytics()
    local u4 = useTilesSeenCollection()
    local u6 = useNavigation()
    local u10 = React.useRef({startIndex = 1, endIndex = 1})

    return React.createElement(
        Carousel,
        {
            onActivateHeader = React.useCallback(
                function() -- Line: 26; upvalues: u2 (val), u6 (val), AppPage (upval)
                    u2.friendsHeaderPressed()
                    u6.navigate(AppPage.CoHubMyConnections)
                end,
                {u6}
            ),
            onTileContentChanged = if not FFlagShowRequestsInCarouselForAllUsers then
                (React.useCallback(
                    function(a1, a2, a3) -- Line: 31; upvalues: u10 (val), u4 (val); types: a1: string, a2: number
                        local current = u10.current

                        if current.startIndex <= a2 and a2 <= current.endIndex then
                            u4.addTileToCollection(a1, a2, a3)
                        end
                    end,
                    {u4}
                ))
            else
                nil,
            appCompositionEnabled = a1.appCompositionEnabled,
            carouselFrameRef = if not FFlagShowRequestsInCarouselForAllUsers then nil else a1.carouselFrameRef,
        }
    )
end