-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Events.EventsContainer
-- Decompile time: 19.94 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local VirtualEvents = require(Parent.VirtualEvents)
local EventsListCarousel = VirtualEvents.EventsListCarousel
local Enums = require(ProfilePlatform.Common.Enums)
local EventNames = require(ProfilePlatform.Analytics.EventNames)
local Cryo = require(Parent.Cryo)

require(Parent.Signals)

local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)
local useProfileAnalyticsContext = require(ProfilePlatform.Contexts.useProfileAnalyticsContext)
local LaunchGame = require(ProfilePlatform.Parent.GameLaunch).LaunchGame
local useNavigation = require(ProfilePlatform.Parent.Navigation).useNavigation

require(ProfilePlatform.Parent.GraphQLServer)

local useRoactService = (require(Parent.RobloxAppHooks)).useRoactService
local AppGame = (require(Parent.RoactServiceTags)).AppGame
local React = require(Parent.React)
local HorizontalPageMargin = require(Parent.UIBlox).App.Container.HorizontalPageMargin
local createGroupEventsStore = require(ProfilePlatform.Stores.createGroupEventsStore)
local useSignalState = (require(Parent.SignalsReact)).useSignalState
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local FFlagLuaAppSduiEventDetailsEnabled = (require(Parent.SharedFlags)).FFlagLuaAppSduiEventDetailsEnabled
local navigateToEventDetails = require(Parent.VirtualEvents).navigateToEventDetails
local useApolloClient = (require(Parent.ApolloClient)).useApolloClient
local RoactNavigation = require(Parent.RoactNavigation)
local EventsSkeleton = require(ProfilePlatform.Components.Events.EventsSkeleton)
local FFlagEnableCommunityProfileLoadingSkeletons = require(ProfilePlatform.Flags.FFlagEnableCommunityProfileLoadingSkeletons)

return function(a1)
    -- Line: 63
    -- upvalues: useProfileJsonComponent (val), Enums (val), useProfileWrapperContext (val), useRoactService (val)
    -- upvalues: AppGame (val), useNavigation (val), useApolloClient (val), useProfileAnalyticsContext (val)
    -- upvalues: React (val), createGroupEventsStore (val), useSignalState (val), EventNames (val), VirtualEvents (val)
    -- upvalues: Cryo (val), FFlagLuaAppSduiEventDetailsEnabled (val), navigateToEventDetails (val), AppPage (val)
    -- upvalues: LaunchGame (val), FFlagEnableCommunityProfileLoadingSkeletons (val), HorizontalPageMargin (val)
    -- upvalues: RoactNavigation (val), EventsSkeleton (val), EventsListCarousel (val)
    -- types: a1: table
    local u5 = useProfileJsonComponent(Enums.Components.Events)
    local u10 = tonumber((useProfileWrapperContext()).profileId)
    local u13 = useRoactService(AppGame)
    local u15 = useNavigation()
    local u17 = useApolloClient()
    local u19 = useProfileAnalyticsContext()
    local v1 = {u10}
    local u25 = React.useMemo(
        function() -- Line: 73; upvalues: createGroupEventsStore (upval), u10 (val)
            return createGroupEventsStore(u10)
        end,
        v1
    )
    local u28 = useSignalState(u25.getEvents)
    local v2 = {u28, u5}
    v1 = React.useMemo(
        function() -- Line: 80; upvalues: u28 (val), u5 (val)
            local v1
            local v2 = {}

            if u28 == nil then
                return v2
            end

            local v3 = {}

            for i, v in ipairs(u28) do
                v3[v.id] = v
            end

            local _ipairs = ipairs

            for i2, i3 in _ipairs(
                if not u5 then {} else u5.events
            ) do
                v1 = v3[i3.id]

                if v1 ~= nil then
                    table.insert(v2, v1)
                end
            end

            return v2
        end,
        v2
    )
    local v3 = #v1 > 0 and tonumber(v1[1].universeId) or 0
    local v4 = {u25}
    v2 = React.useCallback(
        function(a1, a2)
            -- Line: 110
            -- upvalues: u19 (val), EventNames (upval), VirtualEvents (upval), u25 (val), u17 (val), Cryo (upval)
            u19.fireAnalyticsEvent(
                EventNames.EventRSVP,
                {virtualEventId = a1.id, status = a2}
            )

            VirtualEvents.fireVirtualEventRSVP({
                channel = "communityPeekView",
                virtualEventId = a1.id,
                universeId = tostring(a1.universeId),
                status = a2,
            })

            u25.updateRsvpStatus(a1, a2)

            u17.cache:modify({
                id = "VirtualEvent:" .. a1.id,
                fields = {
                    userRsvpStatus = function(a1, a2_2, a3) -- Line: 126; upvalues: a2 (val)
                        return a2
                    end,
                    rsvpCounters = function(a1, a2_2, a3) -- Line: 129; upvalues: a2 (val), Cryo (upval); types: a2_2: table
                        return Cryo.Dictionary.join(
                            a2_2,
                            {going = a2_2.going + (if a2 ~= "going" then -1 else 1)}
                        )
                    end,
                },
            })
        end,
        v4
    )
    local v5 = {u15}
    local v6 = React.useCallback(
        function(a1)
            -- Line: 141
            -- upvalues: u19 (val), EventNames (upval), FFlagLuaAppSduiEventDetailsEnabled (upval)
            -- upvalues: navigateToEventDetails (upval), u15 (val), AppPage (upval)
            u19.fireAnalyticsEvent(
                EventNames.EventOpened,
                {virtualEventId = a1.id}
            )

            if FFlagLuaAppSduiEventDetailsEnabled then
                navigateToEventDetails(u15, a1.id, (tostring(a1.universeId)))
                return
            end

            u15.navigate(
                AppPage.EventDetails,
                {extraProps = {currentTime = DateTime.now(), virtualEventId = a1.id}}
            )
        end,
        v5
    )
    v4 = React.useCallback(
        function(a1)
            -- Line: 157
            -- upvalues: u19 (val), EventNames (upval), VirtualEvents (upval), LaunchGame (upval), u13 (val)
            u19.fireAnalyticsEvent(
                EventNames.EventJoined,
                {virtualEventId = a1.id}
            )

            VirtualEvents.fireVirtualEventJoined({
                channel = "communityPeekView",
                virtualEventId = a1.id,
                universeId = tostring(a1.universeId),
            })

            LaunchGame(
                a1.placeId,
                nil,
                {eventId = a1.id},
                u13
            )
        end,
        {}
    )
    v5 = React.useCallback(
        function(a1) -- Line: 169; upvalues: VirtualEvents (upval)
            VirtualEvents.fireVirtualEventImpression({
                channel = "communityPeekView",
                virtualEventId = a1.id,
                universeId = a1.universeId,
            })
        end,
        {}
    )
    local v7 = if not FFlagEnableCommunityProfileLoadingSkeletons then
        false
    else
        useSignalState(u25.isLoading)
    local createElement = React.createElement
    local v8 = {
        backgroundTransparency = 1,
        useAutomaticSizing = true,
        size = UDim2.new(1, 0, 0, 0),
        layoutOrder = a1.layoutOrder,
    }
    local v9 = {
        NavEvents = React.createElement(
            RoactNavigation.NavigationEvents,
            {
                onDidFocus = function() -- Line: 188; upvalues: u25 (val)
                    u25.refetch()
                end,
            }
        ),
    }
    local v10 = if not FFlagEnableCommunityProfileLoadingSkeletons or not v7 then
        React.createElement(
            EventsListCarousel,
            {
                peekViewFormat = true,
                referralSource = "communityPeekView",
                virtualEvents = v1,
                onTileActivated = v6,
                onRsvpChanged = v2,
                onJoinEvent = v4,
                onEventImpression = v5,
                universeId = v3,
            }
        )
    else
        React.createElement(
            EventsSkeleton,
            {numSkeletons = #u5.events}
        )
    v9.EventsCarousel = v10

    return createElement(HorizontalPageMargin, v8, v9)
end