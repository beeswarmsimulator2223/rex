-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.App.InExperienceAppChatProviders
-- Decompile time: 7.09 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local LocalizationService = game:GetService("LocalizationService")
local InExperienceSquadContract = require(AppChat.Contracts).SquadContract.InExperienceSquadContract
local Contexts = require(AppChat.Contexts)
local UnreadMessagesProvider = Contexts.UnreadMessagesProvider
local ParentContainerProvider = Contexts.ParentContainer.ParentContainerProvider
local ApolloProvider = (require(Parent.ApolloClient)).ApolloProvider
local Localization = require(Parent.RobloxAppLocales).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local RoactRodux = require(Parent.RoactRodux)
local SquadExternalContractProvider_2 = require(Parent.SquadsCore.SquadExternalContractProvider)
local SharedFlags = require(Parent.SharedFlags)
local SquadExternalContractProvider = SquadExternalContractProvider_2.SquadExternalContractProvider
local SquadLocationEnum = require(Parent.SquadsCore.Enums).SquadLocationEnum
local ProviderContainer = RoactUtils.Components.ProviderContainer
local UniversalAppPolicy = require(Parent.UniversalAppPolicy).UniversalAppPolicy
local AppFeaturePolicies = require(Parent.UniversalAppPolicy).AppFeaturePolicies
local ChatPolicies = (require(Parent.SocialPolicies)).ChatPolicies
local GetFFlagIsSquadEnabled = SharedFlags.GetFFlagIsSquadEnabled

return function(a1)
    -- Line: 46
    -- upvalues: React (val), ParentContainerProvider (val), UnreadMessagesProvider (val), RoactRodux (val)
    -- upvalues: ApolloProvider (val), UniversalAppPolicy (val), AppFeaturePolicies (val), ChatPolicies (val)
    -- upvalues: GetFFlagIsSquadEnabled (val), SquadExternalContractProvider (val), InExperienceSquadContract (val)
    -- upvalues: SquadLocationEnum (val), LocalizationProvider (val), Localization (val), LocalizationService (val)
    -- upvalues: ProviderContainer (val)
    -- types: a1: table
    return React.createElement(
        ProviderContainer,
        {
            providers = React.useMemo(
                function()
                    -- Line: 47
                    -- upvalues: ParentContainerProvider (upval), a1 (val), UnreadMessagesProvider (upval)
                    -- upvalues: RoactRodux (upval), ApolloProvider (upval), UniversalAppPolicy (upval)
                    -- upvalues: AppFeaturePolicies (upval), ChatPolicies (upval), GetFFlagIsSquadEnabled (upval)
                    -- upvalues: SquadExternalContractProvider (upval), InExperienceSquadContract (upval)
                    -- upvalues: SquadLocationEnum (upval), LocalizationProvider (upval), Localization (upval)
                    -- upvalues: LocalizationService (upval)
                    local v1 = {}
                    table.insert(
                        v1,
                        {class = ParentContainerProvider, props = a1.parentContainerContext}
                    )

                    table.insert(
                        v1,
                        {
                            class = UnreadMessagesProvider,
                            props = {dispatch = a1.updateAppChatUnreadMessagesCount},
                        }
                    )

                    table.insert(
                        v1,
                        {class = RoactRodux.StoreProvider, props = {store = a1.store}}
                    )

                    table.insert(
                        v1,
                        {class = ApolloProvider, props = {client = a1.apolloClient}}
                    )

                    table.insert(
                        v1,
                        {
                            class = UniversalAppPolicy.Provider,
                            props = {policy = {AppFeaturePolicies, ChatPolicies}},
                        }
                    )

                    if GetFFlagIsSquadEnabled() then
                        table.insert(
                            v1,
                            {
                                class = SquadExternalContractProvider,
                                props = {
                                    contract = InExperienceSquadContract,
                                    squadLocation = SquadLocationEnum.InExperience,
                                },
                            }
                        )
                    end

                    table.insert(
                        v1,
                        {
                            class = LocalizationProvider,
                            props = {
                                localization = Localization.new(LocalizationService.RobloxLocaleId),
                            },
                        }
                    )

                    return v1
                end,
                {}
            ),
        },
        a1.children
    )
end