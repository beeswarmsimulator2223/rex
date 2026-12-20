-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Telemetry.ChatLanding.FriendsChatLandingTelemetryProviders
-- Decompile time: 1.63 ms

local Parent = script:FindFirstAncestor("FriendsChat").Parent
local React = require(Parent.React)
local ChatLandingTelemetryLayer = require(Parent.AppChat.ChatLandingTelemetryLayer)
local ChatLandingTelemetryState = require(Parent.AppChat.ChatLandingTelemetryState)
local useGetAndSetRef = require(Parent.AppChat.useGetAndSetRef)

return function(a1)
    -- Line: 20
    -- upvalues: useGetAndSetRef (val), React (val), ChatLandingTelemetryState (val), ChatLandingTelemetryLayer (val)
    -- types: a1: table
    local u3, v1 = useGetAndSetRef({})
    return React.createElement(
        ChatLandingTelemetryState.Provider,
        {value = {get = u3, set = v1}},
        {
            Layer = React.createElement(
                ChatLandingTelemetryLayer.Provider,
                {
                    value = React.useCallback(
                        function() -- Line: 22; upvalues: u3 (val)
                            local v1 = u3()
                            return {
                                chatLandingListCount = v1.chatLandingListCount,
                                pendingConversationCount = v1.pendingConversationCount,
                                unfilteredConversationCount = v1.unfilteredConversationCount,
                                searchSessionId = v1.searchSessionId,
                                activeFilters = v1.activeFilters,
                            }
                        end,
                        {u3}
                    ),
                },
                a1.children
            ),
        }
    )
end