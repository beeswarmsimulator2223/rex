-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.TestProviders
-- Decompile time: 5.34 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local Rodux = require(CorePackages.Packages.Rodux)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local UIBlox = require(CorePackages.Packages.UIBlox)
local Foundation = require(CorePackages.Packages.Foundation)
local Parent = script.Parent
local Reducers = Parent.Reducers
local Reducer = require(Reducers.Reducer)
local Connection = script.Parent.Components.Connection
local Provider = (require(Connection.LayoutValues)).Provider
local PlayerList = require(CorePackages.Workspace.Packages.PlayerList)
local LayoutValuesContext = PlayerList.Common.LayoutValuesContext
local LeaderboardStoreContext = PlayerList.LeaderboardStoreContext
local u56 = (require(CorePackages.Workspace.Packages.LeaderboardStore)).dev.createMockLeaderboardStore()()
local ApolloProvider = (require(CorePackages.Packages.ApolloClient)).ApolloProvider
local mockApolloClient = (require(CorePackages.Workspace.Packages.GraphQLServer)).ApolloClientTestUtils.mockApolloClient
local Array = require(CorePackages.Packages.LuauPolyfill).Array
local CreateLayoutValues = require(Parent.CreateLayoutValues)

return function(a1)
    -- Line: 37
    -- upvalues: Rodux (val), Reducer (val), mockApolloClient (val), Array (val), Roact (val), RoactRodux (val)
    -- upvalues: ApolloProvider (val), Provider (val), CreateLayoutValues (val), UIBlox (val), Foundation (val)
    -- upvalues: LayoutValuesContext (val), LeaderboardStoreContext (val), u56 (val)
    local v1 = Rodux.Store.new(Reducer)
    local v2 = mockApolloClient({
        mockResolvers = {
            Query = {
                userProfiles = function(a1, a2, a3, a4) -- Line: 42; upvalues: Array (upval)
                    return (Array.map(
                        a2.userIds,
                        function(a1) -- Line: 43
                            return {
                                userId = a1,
                                names = {
                                    alias = ("alias%*"):format(a1),
                                    combinedName = ("combinedName%*"):format(a1),
                                    contactName = ("contactName%*"):format(a1),
                                    displayName = ("displayName%*"):format(a1),
                                    username = ("username%*"):format(a1),
                                    platformName = ("platformName%*"):format(a1),
                                    inExperienceCombinedName = ("inExperienceCombinedName%*"):format(a1),
                                },
                            }
                        end
                    ))
                end,
            },
            UserProfile = {
                id = function(a1) -- Line: 61
                    return (tostring(a1.userId))
                end,
                names = function(a1) -- Line: 64
                    return a1.names
                end,
            },
        },
    })
    local createElement = Roact.createElement
    local StoreProvider = RoactRodux.StoreProvider
    local v3 = {store = a1.store or v1}
    local v4 = {}
    local createElement_2 = Roact.createElement
    local v5 = {client = a1.client or v2}
    local v6 = {}
    local createElement_3 = Roact.createElement
    local v7 = {}
    local layoutValues = a1.layoutValues or CreateLayoutValues(false)
    v7.layoutValues = layoutValues
    local v8 = {}
    local createElement_4 = Roact.createElement
    local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
    local v9 = {style = a1.style}
    local v10 = {}
    local createElement_5 = Roact.createElement
    local FoundationProvider = Foundation.FoundationProvider
    local v11 = {colorMode = Foundation.Enums.ColorMode.Dark}
    local v12 = {}
    local createElement_6 = Roact.createElement
    local Provider_2 = LayoutValuesContext.Provider
    local v13 = {}
    local layoutValues_2 = a1.layoutValues or CreateLayoutValues(false)
    v13.value = layoutValues_2
    local v14 = {}
    local createElement_7 = Roact.createElement
    local Provider_3 = LeaderboardStoreContext.Provider
    local v15 = {}
    local leaderboardStore = a1.leaderboardStore or u56
    v15.value = leaderboardStore
    v14.LeaderboardStoreProvider = createElement_7(Provider_3, v15, a1.children)
    v12.LayoutValuesProvider = createElement_6(Provider_2, v13, v14)
    v10.FoundationProvider = createElement_5(FoundationProvider, v11, v12)
    v8.ThemeProvider = createElement_4(AppStyleProvider, v9, v10)
    v6.LayoutValuesProvider_DEPRECATED = createElement_3(Provider, v7, v8)
    v4.ApolloProvider = createElement_2(ApolloProvider, v5, v6)

    return createElement(StoreProvider, v3, v4)
end