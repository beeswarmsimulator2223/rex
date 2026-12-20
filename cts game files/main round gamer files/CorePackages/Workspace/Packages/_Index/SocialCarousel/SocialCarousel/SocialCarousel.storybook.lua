-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCarousel.SocialCarousel["SocialCarousel.storybook"]
-- Decompile time: 6.72 ms

local SocialCarousel = script:FindFirstAncestor("SocialCarousel")
local Parent = SocialCarousel.Parent
local Roact = require(Parent.Dev.Roact)
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local UIBlox = require(Parent.UIBlox)
local Cryo = require(Parent.Cryo)
local Style = require(Parent.Style)
local ApolloClient = require(Parent.ApolloClient)
local Foundation = require(Parent.Foundation)
local RoactNavigation = require(Parent.RoactNavigation)
local mockLocale = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local RobloxAppUIBloxConfig = require(Parent.Dev.RobloxAppUIBloxConfig)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy).UniversalAppPolicy

UIBlox.init(RobloxAppUIBloxConfig)

local FoundationProvider = Foundation.FoundationProvider
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local mockApolloClient = require(Parent.GraphQLServer).ApolloClientTestUtils.mockApolloClient
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device

Roact.setGlobalConfig({elementTracing = true})

local u69 = {language = "en-us"}
local u70 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u73 = {Console = Device.Console, Desktop = Device.Desktop}

local function u76(a1) -- Line: 44; upvalues: Rodux (val), Cryo (val)
    return Rodux.Store.new(
        function() -- Line: 45; upvalues: Cryo (upval), a1 (val)
            return Cryo.Dictionary.join(
                a1,
                {
                    ScreenSize = Vector2.new(600, 600),
                    TopBar = {topBarHeight = 0},
                    GlobalGuiInset = {left = 0, top = 0, right = 0, bottom = 0},
                }
            )
        end,
        {},
        {Rodux.thunkMiddleware}
    )
end

return {
    name = "SocialCarousel",
    storyRoot = SocialCarousel,
    roact = Roact,
    roactRodux = RoactRodux,
    mapDefinition = function(a1) -- Line: 66; upvalues: Cryo (val), u69 (val)
        return Cryo.Dictionary.join(
            a1,
            {
                controls = Cryo.Dictionary.join(
                    u69,
                    a1.controls or {}
                ),
            }
        )
    end,
    mapStory = function(a1)
        -- Line: 70
        -- upvalues: u70 (val), Roact (val), StyleProviderWithDefaultTheme (val), UniversalAppPolicy (val)
        -- upvalues: RoactNavigation (val), RoactRodux (val), u76 (val), ApolloClient (val), mockApolloClient (val)
        -- upvalues: FoundationProvider (val), u73 (val), DesignTokenProvider (val), mockLocale (val)
        return function(a1_2)
            -- Line: 71
            -- upvalues: u70 (upval), Roact (upval), StyleProviderWithDefaultTheme (upval), UniversalAppPolicy (upval)
            -- upvalues: RoactNavigation (upval), RoactRodux (upval), u76 (upval), ApolloClient (upval)
            -- upvalues: mockApolloClient (upval), FoundationProvider (upval), u73 (upval), DesignTokenProvider (upval)
            -- upvalues: mockLocale (upval), a1 (val)
            local v1 = u70[a1_2.theme]
            local state = a1_2.definition.state or {}
            local createElement = Roact.createElement
            local v2 = StyleProviderWithDefaultTheme
            local v3 = {}
            local createElement_2 = Roact.createElement
            local Provider = UniversalAppPolicy.Provider
            local v4 = {}
            local createElement_3 = Roact.createElement
            local Provider_2 = RoactNavigation.Provider
            local v5 = {
                storeProvider = Roact.createElement(
                    RoactRodux.StoreProvider,
                    {store = u76(state)},
                    {
                        apolloClient = Roact.createElement(
                            ApolloClient.ApolloProvider,
                            {client = mockApolloClient({})},
                            {
                                foundationProvider = Roact.createElement(
                                    FoundationProvider,
                                    {
                                        colorMode = v1,
                                        device = u73[a1_2.platform],
                                        preferences = a1_2.settings,
                                    },
                                    {
                                        designTokenProvider = Roact.createElement(
                                            DesignTokenProvider,
                                            {tokenMappers = {}},
                                            {Child = mockLocale(a1, a1_2)}
                                        ),
                                    }
                                ),
                            }
                        ),
                    }
                ),
            }
            v4.navigationProvider = createElement_3(
                Provider_2,
                {
                    value = {
                        state = {routeName = "appPage"},
                        isFocused = function() -- Line: 94
                            return false
                        end,
                        addListener = function() -- Line: 97
                            return {
                                remove = function() -- Line: 99
                                end,
                            }
                        end,
                        getParam = function(a1, a2) -- Line: 102
                            return a2
                        end,
                        navigate = function() -- Line: 105
                        end,
                    },
                },
                v5
            )
            v3[1] = createElement_2(
                Provider,
                {
                    policy = {
                        function() -- Line: 80
                            return {
                                useGridPageLayout = function() -- Line: 82
                                    return true
                                end,
                            }
                        end,
                    },
                },
                v4
            )

            return createElement(
                v2,
                {withDarkTheme = true, withUiModeSupport = false},
                v3
            )
        end
    end,
}