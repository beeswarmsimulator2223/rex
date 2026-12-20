-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.renderCoreScriptGameInviteModalContainer
-- Decompile time: 4.38 ms

local CoreGui = game:GetService("CoreGui")
local Parent = script.Parent
local Components = Parent.Components
local Parent_2 = Parent.Parent
local React = require(Parent_2.React)
local RoactRodux = require(Parent_2.RoactRodux)
local ReactRoblox = require(Parent_2.ReactRoblox)
local Style = require(Parent_2.Style)
local UniversalAppPolicy = require(Parent_2.UniversalAppPolicy)
local ApolloProvider = require(Parent_2.ApolloClient).ApolloProvider
local GameInviteConstants = require(Parent.GameInviteConstants)
local GameInviteModal = require(Components.GameInviteModal)

require(Parent.gameInviteModalType)

local AppFeaturePolicies = UniversalAppPolicy.AppFeaturePolicies
local RoactAppPolicy = UniversalAppPolicy.RoactAppPolicy
local StyleProviderWithDefaultTheme = Style.StyleProviderWithDefaultTheme
local Localization = require(Parent_2.InExperienceLocales).Localization
local LocalizationProvider = require(Parent_2.Localization).LocalizationProvider
local LocalizationService = game:GetService("LocalizationService")
local FoundationProvider = require(Parent_2.Foundation).FoundationProvider

game:DefineFastFlag("FixGameInviteModalLoadTimeIncrease", false)

local u76 = nil

if not game:GetFastFlag("FixGameInviteModalLoadTimeIncrease") then
    u76 = require(Parent_2.RobloxApolloClient).initializeApolloClient({})
end

return function(a1)
    -- Line: 34
    -- upvalues: Parent (val), CoreGui (val), React (val), LocalizationProvider (val), Localization (val)
    -- upvalues: LocalizationService (val), RoactRodux (val), RoactAppPolicy (val), AppFeaturePolicies (val)
    -- upvalues: StyleProviderWithDefaultTheme (val), ApolloProvider (val), u76 (ref), GameInviteModal (val)
    -- upvalues: GameInviteConstants (val), ReactRoblox (val), FoundationProvider (val)
    local GameInviteStore = require(Parent.State.GameInviteStore)
    local Folder = Instance.new("Folder")
    Folder.Name = "GameInvite"
    Folder.Parent = CoreGui
    local v1 = React.createElement(
        LocalizationProvider,
        {localization = Localization.new(LocalizationService.RobloxLocaleId)},
        {
            React.createElement(
                RoactRodux.StoreProvider,
                {store = GameInviteStore},
                {
                    PolicyProvider = React.createElement(
                        RoactAppPolicy.Provider,
                        {policy = {AppFeaturePolicies}},
                        {
                            StyleProvider = React.createElement(
                                StyleProviderWithDefaultTheme,
                                {},
                                {
                                    ApolloClientProvider = React.createElement(
                                        ApolloProvider,
                                        {
                                            client = if not game:GetFastFlag("FixGameInviteModalLoadTimeIncrease") then
                                                u76
                                            else
                                                a1,
                                        },
                                        {
                                            GameInviteModalWrapper = React.createElement(
                                                GameInviteModal,
                                                {displayOrder = -1, renderLocation = GameInviteConstants.RenderLocation.CoreScripts}
                                            ),
                                        }
                                    ),
                                }
                            ),
                        }
                    ),
                }
            ),
        }
    )
    local v2 = ReactRoblox.createRoot(Folder)

    v2:render(
        (React.createElement(
            FoundationProvider,
            nil,
            {v1}
        ))
    )

    return v2
end