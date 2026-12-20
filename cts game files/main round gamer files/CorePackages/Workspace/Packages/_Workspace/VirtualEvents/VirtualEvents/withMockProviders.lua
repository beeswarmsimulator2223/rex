-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.withMockProviders
-- Decompile time: 11.19 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local ApolloClient = require(VirtualEvents.Parent.ApolloClient)
local GraphQLServer = require(VirtualEvents.Parent.GraphQLServer)
local React = require(VirtualEvents.Parent.React)
local Rodux = require(VirtualEvents.Parent.Rodux)
local RoactNavigation = require(VirtualEvents.Parent.RoactNavigation)
local RoactRodux = require(VirtualEvents.Parent.RoactRodux)
local RobloxAppLocales = require(VirtualEvents.Parent.RobloxAppLocales)
local Localization = require(VirtualEvents.Parent.Localization)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local DesignTokenProvider = require(VirtualEvents.Parent.Style).DesignTokenProvider
local VirtualEventsState = require(VirtualEvents.Parent.VirtualEventsState)
local MockContentProvider = UIBlox.UnitTestHelpers.MockContentProvider
local Foundation = require(VirtualEvents.Parent.Foundation)
local FoundationProvider = Foundation.FoundationProvider
local ColorMode = Foundation.Enums.ColorMode
local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
local Constants = UIBlox.App.Style.Constants
local ContentProvider = UIBlox.App.Context.ContentProvider
local u72 = Rodux.combineReducers({VirtualEvents = VirtualEventsState.installReducer()})

return function(a1, a2)
    -- Line: 34
    -- upvalues: Rodux (val), u72 (val), React (val), RoactRodux (val), ContentProvider (val), MockContentProvider (val)
    -- upvalues: Localization (val), RobloxAppLocales (val), FoundationProvider (val), ColorMode (val)
    -- upvalues: AppStyleProvider (val), Constants (val), RoactNavigation (val), DesignTokenProvider (val)
    -- upvalues: GraphQLServer (val), ApolloClient (val)
    -- types: a1: table, a2: table?
    local store = (if not a2 then nil else a2.store)
        or Rodux.Store.new(
            u72,
            if not a2 then nil else a2.initialStoreState,
            {Rodux.thunkMiddleware}
        )
    local v1 = {}
    local createElement = React.createElement
    local StoreProvider = RoactRodux.StoreProvider
    local v2 = {}
    local createElement_2 = React.createElement
    local Provider = ContentProvider.Provider
    local v3 = {value = MockContentProvider.new()}
    local v4 = {}
    local createElement_3 = React.createElement
    local LocalizationProvider = Localization.LocalizationProvider
    local v5 = {localization = RobloxAppLocales.Localization.new("en-us")}
    local v6 = {}
    local createElement_4 = React.createElement
    local v7 = {colorMode = ColorMode.Dark}
    local v8 = {}
    local createElement_5 = React.createElement
    local v9 = {style = {themeName = ColorMode.Dark, fontName = Constants.FontName.Gotham}}
    local v10 = {}
    local createElement_6 = React.createElement
    local Provider_2 = RoactNavigation.Provider
    local v11 = {
        DesignTokenProvider = React.createElement(
            DesignTokenProvider,
            {tokenMappers = {}},
            {Children = React.createElement(React.Fragment, nil, a1)}
        ),
    }
    v10.NavigationProvider = createElement_6(
        Provider_2,
        {
            value = {
                isFocused = function() -- Line: 63
                    return true
                end,
                goBack = function() -- Line: 66
                end,
                addListener = function() -- Line: 67
                    return {
                        remove = function() -- Line: 69
                        end,
                    }
                end,
            },
        },
        v11
    )
    v8.StyleProvider = createElement_5(AppStyleProvider, v9, v10)
    v6.FoundationProvider = createElement_4(FoundationProvider, v7, v8)
    v4.LocalizationProvider = createElement_3(LocalizationProvider, v5, v6)
    v2.ContentProvider = createElement_2(Provider, v3, v4)
    v1.StoreProvider = createElement(
        StoreProvider,
        {store = store},
        v2
    )

    if a2 then
        if a2.mockResolvers then
            local u107 = GraphQLServer.GraphQLServer.new({mockResolvers = a2.mockResolvers})
            v1 = {
                ApolloProvider = React.createElement(
                    ApolloClient.ApolloProvider,
                    {
                        client = ApolloClient.ApolloClient.new({
                            cache = ApolloClient.InMemoryCache.new({}),
                            link = ApolloClient.HttpLink.new({
                                uri = "/api",
                                fetch = function(a1, a2) -- Line: 97; upvalues: u107 (val)
                                    return u107:fetchLocal(a2)
                                end,
                            }),
                        }),
                    },
                    v1
                ),
            }
        end

        if a2.mockNavigation then
            v1 = {
                NavigationProvider = React.createElement(
                    RoactNavigation.Provider,
                    {value = a2.mockNavigation},
                    v1
                ),
            }
        end
    end

    return React.createElement(React.Fragment, nil, v1)
end