-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventDetailsPageLoader
-- Decompile time: 12.20 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local ApolloClient = require(VirtualEvents.Parent.ApolloClient)
local AppUserLayers = require(VirtualEvents.Parent.ExperimentLayers).AppUserLayers
local Cryo = require(VirtualEvents.Parent.Cryo)
local React = require(VirtualEvents.Parent.React)
local useUserExperiment = (require(VirtualEvents.Parent.RoactAppExperiment)).useUserExperiment
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local Foundation = require(VirtualEvents.Parent.Foundation)
local useLocalization = require(VirtualEvents.Parent.Localization).Hooks.useLocalization
local EventDetailsPage = require(VirtualEvents.Components.EventDetailsPage)
local EventDetailsVerticalPage = require(VirtualEvents.Components.EventDetailsVerticalPage)
local EventNotFoundModal = require(VirtualEvents.Components.EventNotFoundModal)
local requests = require(VirtualEvents.requests)
local getRetrievalStatusFromApolloQuery = require(VirtualEvents.Common.getRetrievalStatusFromApolloQuery)
local useQuery = ApolloClient.useQuery
local LoadingStateContainer = UIBlox.App.Container.LoadingStateContainer
local RetrievalStatus = UIBlox.App.Loading.Enum.RetrievalStatus
local EmptyState = UIBlox.App.Indicator.EmptyState
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local FFlagLuaAppCreatorSuccessVirtualEventsLayerUseRoactExperiment = require(VirtualEvents.Flags.FFlagLuaAppCreatorSuccessVirtualEventsLayerUseRoactExperiment)
local FFlagLuaAppFixEventNotFoundErrorStateExit = require(VirtualEvents.Flags.FFlagLuaAppFixEventNotFoundErrorStateExit)

return function(a1)
    -- Line: 33
    -- upvalues: useQuery (val), requests (val), getRetrievalStatusFromApolloQuery (val), useLocalization (val)
    -- upvalues: FFlagLuaAppCreatorSuccessVirtualEventsLayerUseRoactExperiment (val), useUserExperiment (val)
    -- upvalues: AppUserLayers (val), React (val), LoadingStateContainer (val), RetrievalStatus (val), Cryo (val)
    -- upvalues: Foundation (val), AppStyleProvider (val), EventDetailsVerticalPage (val), EventDetailsPage (val)
    -- upvalues: FFlagLuaAppFixEventNotFoundErrorStateExit (val), EventNotFoundModal (val), EmptyState (val)
    local u7 = useQuery(
        requests.GET_VIRTUAL_EVENT,
        {variables = {virtualEventId = a1.virtualEventId}}
    )
    local mockNetworkStatus = getRetrievalStatusFromApolloQuery(u7)
    local u13 = useLocalization({notFound = "Feature.VirtualEvents.EventNotFound"})

    if a1.mockNetworkStatus then
        mockNetworkStatus = a1.mockNetworkStatus
    end

    local u27 = nil
    local u28 = nil

    if FFlagLuaAppCreatorSuccessVirtualEventsLayerUseRoactExperiment then
        local v1, v2 = useUserExperiment(
            {AppUserLayers.CreatorSuccessVirtualEvents},
            function(a1) -- Line: 54; upvalues: AppUserLayers (upval)
                local v1 = a1[AppUserLayers.CreatorSuccessVirtualEvents] or {}
                return v1.EnableEventDetailsNewModal, v1.NotifyMeUseEmphasisVariant
            end,
            true
        )
        u27 = v1
        u28 = v2
    end

    return (React.createElement(
        LoadingStateContainer,
        {
            dataStatus = RetrievalStatus.fromRawValue(mockNetworkStatus),
            renderOnLoaded = function()
                -- Line: 64
                -- upvalues: Cryo (upval), a1 (val), u7 (val)
                -- upvalues: FFlagLuaAppCreatorSuccessVirtualEventsLayerUseRoactExperiment (upval), u28 (ref), u27 (ref)
                -- upvalues: React (upval), Foundation (upval), AppStyleProvider (upval)
                -- upvalues: EventDetailsVerticalPage (upval), EventDetailsPage (upval)
                local v1 = Cryo.Dictionary.join(
                    a1,
                    {
                        virtualEvent = u7.data.virtualEvent,
                        virtualEventId = Cryo.None,
                        notifyMeUseEmphasisVariant = if not FFlagLuaAppCreatorSuccessVirtualEventsLayerUseRoactExperiment then false else u28,
                    }
                )

                if if not FFlagLuaAppCreatorSuccessVirtualEventsLayerUseRoactExperiment then false else u27 then
                    return React.createElement(
                        React.Fragment,
                        nil,
                        {
                            FoundationProvider = React.createElement(
                                Foundation.FoundationProvider,
                                {colorMode = Foundation.Enums.ColorMode.Dark},
                                {
                                    AppStyleProvider = React.createElement(
                                        AppStyleProvider,
                                        {style = {themeName = "dark"}},
                                        {
                                            EventDetailsPage = React.createElement(EventDetailsVerticalPage, v1),
                                        }
                                    ),
                                }
                            ),
                        }
                    )
                end

                return React.createElement(
                    React.Fragment,
                    nil,
                    {EventDetailsPage = React.createElement(EventDetailsPage, v1)}
                )
            end,
            renderOnFailed = function()
                -- Line: 98
                -- upvalues: FFlagLuaAppFixEventNotFoundErrorStateExit (upval), React (upval)
                -- upvalues: EventNotFoundModal (upval), a1 (val), EmptyState (upval), u13 (val)
                if FFlagLuaAppFixEventNotFoundErrorStateExit then
                    return (React.createElement(
                        EventNotFoundModal,
                        {onClose = a1.onClose}
                    ))
                end

                return (React.createElement(
                    React.Fragment,
                    nil,
                    {
                        EventNotFound = React.createElement(
                            EmptyState,
                            {text = u13.notFound}
                        ),
                    }
                ))
            end,
        }
    ))
end