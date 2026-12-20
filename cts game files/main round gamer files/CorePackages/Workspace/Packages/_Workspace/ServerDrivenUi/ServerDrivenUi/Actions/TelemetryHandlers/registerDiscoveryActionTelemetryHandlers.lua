-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Actions.TelemetryHandlers.registerDiscoveryActionTelemetryHandlers
-- Decompile time: 4.03 ms

local Parent = script:FindFirstAncestor("ServerDrivenUi").Parent
local getSduiTelemetryHandlerNameRegistry = (require(Parent.SduiCoreSystem)).getSduiTelemetryHandlerNameRegistry
local SharedFlags = require(Parent.SharedFlags)
local FFlagLuaAppSduiSearchAutocomplete = SharedFlags.FFlagLuaAppSduiSearchAutocomplete
local FFlagLuaAppSduiGameTileFeedback = SharedFlags.FFlagLuaAppSduiGameTileFeedback

return function()
    -- Line: 11
    -- upvalues: getSduiTelemetryHandlerNameRegistry (val), FFlagLuaAppSduiGameTileFeedback (val)
    -- upvalues: FFlagLuaAppSduiSearchAutocomplete (val)
    getSduiTelemetryHandlerNameRegistry().registerTelemetryHandlers({
        LeavingRoblox = {
            lazyHandler = function() -- Line: 14
                return require(script.Parent.SduiLeavingRobloxTelemetryHandler)
            end,
        },
        SocialLinkClick = {
            lazyHandler = function() -- Line: 19
                return require(script.Parent.SduiOpenSocialLinkProfileTelemetryHandler)
            end,
        },
        EventJoined = {
            lazyHandler = function() -- Line: 24
                return require(script.Parent.SduiEventJoinedTelemetryHandler)
            end,
        },
        ShareEventIconClicked = {
            lazyHandler = function() -- Line: 29
                return require(script.Parent.SduiShareEventTelemetryHandler)
            end,
        },
        RequestRefundClick = {
            lazyHandler = function() -- Line: 34
                return require(script.Parent.SduiRequestRefundClickTelemetryHandler)
            end,
        },
        EdpStoreItemClick = {
            lazyHandler = function() -- Line: 39
                return require(script.Parent.SduiEdpStoreItemClickTelemetryHandler)
            end,
        },
        ExperienceDetailsJoinFriends = {
            lazyHandler = function() -- Line: 44
                return require(script.Parent.SduiExperienceDetailsJoinFriendsTelemetryHandler)
            end,
        },
        ExperienceDetailsCreatePrivateServer = {
            lazyHandler = function() -- Line: 49
                return require(script.Parent.SduiExperienceDetailsCreatePrivateServerTelemetryHandler)
            end,
        },
        EdpStorePurchaseAttempt = {
            lazyHandler = function() -- Line: 54
                return require(script.Parent.SduiEdpStorePurchaseAttemptTelemetryHandler)
            end,
        },
        GameDetailsSubpage = {
            lazyHandler = function() -- Line: 59
                return require(script.Parent.SduiGameDetailsSubpageTelemetryHandler)
            end,
        },
        GameTileOverflowMenu = if not FFlagLuaAppSduiGameTileFeedback then
            nil
        else
            {
                lazyHandler = function() -- Line: 65
                    return require(script.Parent.SduiGameTileOverflowMenuTelemetryHandler)
                end,
            },
        OpenSearchResultsWithQueryEdp = {
            lazyHandler = function() -- Line: 71
                return require(script.Parent.SduiOpenSearchResultsWithQueryEdpTelemetryHandler)
            end,
        },
        QuerySuggestionClicked = {
            lazyHandler = function() -- Line: 76
                return require(script.Parent.SduiQuerySuggestionClickedTelemetryHandler)
            end,
        },
        SearchSuggestionClicked = if not FFlagLuaAppSduiSearchAutocomplete then
            nil
        else
            {
                lazyHandler = function() -- Line: 82
                    return require(script.Parent.SduiSearchSuggestionClickedTelemetryHandler)
                end,
            },
    })
end