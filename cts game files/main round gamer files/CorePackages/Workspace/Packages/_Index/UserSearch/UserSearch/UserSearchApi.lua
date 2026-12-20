-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.UserSearchApi
-- Decompile time: 1.75 ms

return {
    ["jest.config"] = script.Parent["jest.config"],
    UserSearchTile = require(script.Parent.Components.UserSearchTile),
    UserSearchScreen = require(script.Parent.Components.UserSearchScreen),
    UserSearchHydrationLayer = require(script.Parent.Components.UserSearchHydrationLayer),
    UserSearchResultsHeader = require(script.Parent.Components.UserSearchResultsHeader),
    ProfileInsightsContextFetchWrapper = require(script.Parent.Components.ProfileInsightsContextFetchWrapper),
    Analytics = require(script.Parent.Analytics),
    installReducer = require(script.Parent.Rodux.installReducer),
    RoduxKey = require(script.Parent.Common.Constants).RODUX_KEY,
}