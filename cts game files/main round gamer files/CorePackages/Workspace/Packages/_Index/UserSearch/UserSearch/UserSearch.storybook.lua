-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch["UserSearch.storybook"]
-- Decompile time: 4.58 ms

local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local Roact = require(Parent.Roact)
local Dash = require(Parent.Dash)
local UIBlox = require(Parent.UIBlox)
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local mockLocale = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local ApolloClient = require(Parent.ApolloClient)
local mockApolloClient = require(Parent.GraphQLServer).ApolloClientTestUtils.mockApolloClient

UIBlox.init((require(Parent.Dev.RobloxAppUIBloxConfig)))

local AppStyleProvider = UIBlox.App.Style.AppStyleProvider
Roact.setGlobalConfig({elementTracing = true})

local u48 = {
    Default = {themeName = "Light", fontName = "Gotham"},
    Light = {themeName = "Light", fontName = "Gotham"},
    Dark = {themeName = "Dark", fontName = "Gotham"},
}
local u52 = {language = "en-us"}

local function u53(a1) -- Line: 44; upvalues: Rodux (val)
    return Rodux.Store.new(
        function() -- Line: 45; upvalues: a1 (val)
            return a1
        end,
        {},
        {Rodux.thunkMiddleware}
    )
end

return {
    name = "UserSearch",
    storyRoot = UserSearch,
    roact = Roact,
    mapDefinition = function(a1) -- Line: 54; upvalues: Dash (val), u52 (val); types: a1: table
        local v1 = Dash.join(
            u52,
            a1.controls or {}
        )
        local join_2 = Dash.join
        local v2 = {controls = v1}
        local state = a1.state or {}
        v2.state = state

        return join_2(a1, v2)
    end,
    mapStory = function(a1)
        -- Line: 61
        -- upvalues: Roact (val), AppStyleProvider (val), u48 (val), RoactRodux (val), u53 (val), ApolloClient (val)
        -- upvalues: mockApolloClient (val), mockLocale (val)
        return function(a1_2)
            -- Line: 62
            -- upvalues: Roact (upval), AppStyleProvider (upval), u48 (upval), RoactRodux (upval), u53 (upval)
            -- upvalues: ApolloClient (upval), mockApolloClient (upval), mockLocale (upval), a1 (val)
            local state = a1_2.definition.state or {}
            local createElement = Roact.createElement
            local v1 = AppStyleProvider
            local v2 = {}
            local Default = a1_2 and u48[a1_2.theme] or u48.Default
            v2.style = Default

            return createElement(
                v1,
                v2,
                {
                    storeProvider = Roact.createElement(
                        RoactRodux.StoreProvider,
                        {store = u53(state)},
                        {
                            apolloClient = Roact.createElement(
                                ApolloClient.ApolloProvider,
                                {client = mockApolloClient({})},
                                {Child = mockLocale(a1, a1_2)}
                            ),
                        }
                    ),
                }
            )
        end
    end,
}