-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Stories["EditProfile.storybook"]
-- Decompile time: 5.44 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent

;(require(Parent.UIBlox)).init((require(Parent.Dev.RobloxAppUIBloxConfig)))

local React = require(Parent.React)
local ReactRoblox = require(Parent.ReactRoblox)
local RoactRodux = require(Parent.RoactRodux)
local Rodux = require(Parent.Rodux)
local Cryo = require(Parent.Cryo)
local Style = require(Parent.Style)
local ApolloClient = require(Parent.ApolloClient)
local Foundation = require(Parent.Foundation)
local mockLocale = require(Parent.Dev.SocialTestHelpers).StoryHelpers.mockLocale
local FoundationProvider = Foundation.FoundationProvider
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme
local DesignTokenProvider = require(Parent.Style).DesignTokenProvider
local mockApolloClient = require(Parent.GraphQLServer).ApolloClientTestUtils.mockApolloClient
local ColorMode = Foundation.Enums.ColorMode
local Device = Foundation.Enums.Device
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local u64 = {language = "en-us"}
local u65 = {Light = ColorMode.Light, Dark = ColorMode.Dark}
local u68 = {Console = Device.Console, Desktop = Device.Desktop}

local function u71(a1) -- Line: 43; upvalues: Rodux (val), Cryo (val)
    return Rodux.Store.new(
        function() -- Line: 44; upvalues: Cryo (upval), a1 (val)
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
    name = "EditProfile",
    storyRoot = EditProfile,
    roact = React,
    reactRoblox = ReactRoblox,
    roactRodux = RoactRodux,
    mapDefinition = function(a1) -- Line: 66; upvalues: Cryo (val), u64 (val)
        return Cryo.Dictionary.join(
            a1,
            {
                controls = Cryo.Dictionary.join(
                    u64,
                    a1.controls or {}
                ),
            }
        )
    end,
    mapStory = function(a1)
        -- Line: 70
        -- upvalues: u65 (val), React (val), StyleProviderWithDefaultTheme (val), RoactRodux (val), u71 (val)
        -- upvalues: UniversalAppPolicy (val), ApolloClient (val), mockApolloClient (val), FoundationProvider (val)
        -- upvalues: u68 (val), DesignTokenProvider (val), mockLocale (val)
        return function(a1_2)
            -- Line: 71
            -- upvalues: u65 (upval), React (upval), StyleProviderWithDefaultTheme (upval), RoactRodux (upval)
            -- upvalues: u71 (upval), UniversalAppPolicy (upval), ApolloClient (upval), mockApolloClient (upval)
            -- upvalues: FoundationProvider (upval), u68 (upval), DesignTokenProvider (upval), mockLocale (upval)
            -- upvalues: a1 (val)
            return React.createElement(
                StyleProviderWithDefaultTheme,
                {withDarkTheme = true, withUiModeSupport = false},
                {
                    storeProvider = React.createElement(
                        RoactRodux.StoreProvider,
                        {
                            store = u71(
                                a1_2.definition.state or {}
                            ),
                        },
                        {
                            policyProvider = React.createElement(
                                UniversalAppPolicy.RoactAppPolicy.Provider,
                                {policy = {UniversalAppPolicy.AppFeaturePolicies}},
                                {
                                    apolloClient = React.createElement(
                                        ApolloClient.ApolloProvider,
                                        {client = mockApolloClient({})},
                                        {
                                            foundationProvider = React.createElement(
                                                FoundationProvider,
                                                {colorMode = u65[a1_2.theme], device = u68[a1_2.platform], preferences = a1_2.settings},
                                                {designTokenProvider = React.createElement(
                                                    DesignTokenProvider,
                                                    {tokenMappers = {}},
                                                    {Child = mockLocale(a1, a1_2)}
                                                )}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            )
        end
    end,
}