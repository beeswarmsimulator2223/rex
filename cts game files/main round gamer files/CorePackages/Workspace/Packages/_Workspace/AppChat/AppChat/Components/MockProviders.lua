-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.MockProviders
-- Decompile time: 5.43 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local ProviderContainer = require(Parent.RoactUtils).Components.ProviderContainer
local Style = require(Parent.Style)
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme
local LocalizationProvider = (require(Parent.Localization)).LocalizationProvider
local UIBlox = require(Parent.UIBlox)
local FoundationProvider = require(Parent.Foundation).FoundationProvider
local LayerCollectorProvider = UIBlox.Core.Layout.LayerCollector.LayerCollectorProvider
local Signal = require(Parent.AppCommonLib).Signal
local Cryo = require(Parent.Cryo)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local SocialPolicies = require(Parent.SocialPolicies)
local UserProfiles = require(Parent.UserProfiles)
local ApolloClient = require(Parent.ApolloClient)
local mockApolloClient = (require(Parent.GraphQLServer)).ApolloClientTestUtils.mockApolloClient
local MockUserData = require(AppChat.Users.MockUserData)
local RealtimeProvider = require(Parent.RealtimeDelivery).RealtimeProvider
local InteractionFeedback = require(Parent.InteractionFeedback)
local HapticFeedbackConfig = require(AppChat.Utils.HapticFeedback).HapticFeedbackConfig
local Rodux = require(Parent.Rodux)
local RoactRodux = require(Parent.RoactRodux)
local RoactNavigation = require(Parent.RoactNavigation)
local u82 = {withUiModeSupport = false, withLayerCollector = true, withApolloProvider = true}

return function(a1)
    -- Line: 57
    -- upvalues: Cryo (val), u82 (val), RealtimeProvider (val), FoundationProvider (val)
    -- upvalues: StyleProviderWithDefaultTheme (val), LocalizationProvider (val), Signal (val)
    -- upvalues: LayerCollectorProvider (val), RoactRodux (val), Rodux (val), UniversalAppPolicy (val)
    -- upvalues: SocialPolicies (val), Style (val), mockApolloClient (val), MockUserData (val), UserProfiles (val)
    -- upvalues: ApolloClient (val), InteractionFeedback (val), HapticFeedbackConfig (val), RoactNavigation (val)
    -- upvalues: React (val), ProviderContainer (val)
    -- types: a1: table
    local new, rodux, store, v1
    local u6 = Cryo.Dictionary.union(u82, a1)
    local v2 = {}

    if u6.realtime then
        table.insert(
            v2,
            {class = RealtimeProvider, props = {realtime = u6.realtime}}
        )
    end

    table.insert(
        v2,
        {class = FoundationProvider, props = {device = "Desktop", theme = u6.themeName}}
    )

    table.insert(
        v2,
        {
            class = StyleProviderWithDefaultTheme,
            props = {
                withDarkTheme = u6.themeName ~= "Light",
                withUiModeSupport = u6.withUiModeSupport,
            },
        }
    )

    table.insert(
        v2,
        {
            class = LocalizationProvider,
            props = {
                localization = {
                    Format = function(a1, a2) -- Line: 90; types: a2: string
                        return a2
                    end,
                    changed = Signal.new(),
                },
            },
        }
    )

    if u6.withLayerCollector then
        table.insert(
            v2,
            {class = LayerCollectorProvider, props = {}}
        )
    end

    local v3 = {class = RoactRodux.StoreProvider}
    local v4 = {}

    if not u6.rodux then
        new = Rodux.Store.new
        rodux = u6.rodux and u6.rodux.state
        v1 = {Rodux.thunkMiddleware}
        store = new(
            function() -- Line: 108; upvalues: u6 (val)
                return u6.rodux and u6.rodux.state or {}
            end,
            rodux,
            v1
        )
    else
        store = u6.rodux.store

        if not store then
            new = Rodux.Store.new
            rodux = u6.rodux and u6.rodux.state
            v1 = {Rodux.thunkMiddleware}
            store = new(
                function() -- Line: 108; upvalues: u6 (val)
                    return u6.rodux and u6.rodux.state or {}
                end,
                rodux,
                v1
            )
        end
    end

    v4.store = store
    v3.props = v4

    table.insert(v2, v3)

    table.insert(
        v2,
        {
            class = UniversalAppPolicy.RoactAppPolicy.Provider,
            props = {
                policy = {UniversalAppPolicy.AppFeaturePolicies, SocialPolicies.ChatPolicies},
            },
        }
    )

    table.insert(
        v2,
        {class = Style.DesignTokenProvider, props = {tokenMappers = {}}}
    )

    if u6.withApolloProvider then
        local v5 = mockApolloClient({})
        UserProfiles.TestUtils.writeProfileDataToCache(v5, (MockUserData.createMockApolloProfiles()))

        table.insert(
            v2,
            {class = ApolloClient.ApolloProvider, props = {client = v5}}
        )
    end

    table.insert(
        v2,
        {
            class = InteractionFeedback.InteractionFeedbackContext.Provider,
            props = {value = HapticFeedbackConfig},
        }
    )

    table.insert(
        v2,
        {
            class = RoactNavigation.Provider,
            props = {
                value = {
                    state = {routeName = "", key = "", params = {}},
                    dispatch = function() -- Line: 157
                    end,
                    goBack = function() -- Line: 158
                    end,
                    addListener = function() -- Line: 159
                        return {
                            remove = function() -- Line: 160
                            end,
                        }
                    end,
                    isFocused = function() -- Line: 162
                    end,
                    setParams = function() -- Line: 163
                    end,
                    getParam = function() -- Line: 164
                    end,
                    replace = function() -- Line: 165
                    end,
                    push = function() -- Line: 166
                    end,
                    getScreenProps = function() -- Line: 167
                    end,
                },
            },
        }
    )

    return React.createElement(
        ProviderContainer,
        {providers = v2},
        u6.children
    )
end