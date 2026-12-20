-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.TradeItemsAction
-- Decompile time: 4.67 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Http = require(Parent.Http)
local SharedFlags = require(Parent.SharedFlags)
local RobloxAppEnums = require(Parent.RobloxAppEnums)
local Url = Http.Url
local AppPage = RobloxAppEnums.AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local FFlagProfilePlatformEnableTradeItems = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableTradeItems)
local v1 = {}
local TradeItems = Enums.ProfileActions.TradeItems
v1[TradeItems] = if not FFlagProfilePlatformEnableTradeItems then
    nil
else
    function(a1)
        -- Line: 28
        -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), AppPage (val), Url (val), TextKeys (val)
        -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val)
        local v1 = {text = a1.localized[Enums.ProfileActions.TradeItems]}
        local v2 = {}

        v2[ProfileTypes.User] = function()
            -- Line: 32
            -- upvalues: a1 (val), Enums (upval), EventNames (upval), AppPage (upval), Url (upval), TextKeys (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDown (upval)
            if a1.buttonSurface ~= Enums.ButtonSurface.ContextualMenu then
                a1.analytics.fireAnalyticsEvent(
                    EventNames.CTAButtonTradeItems,
                    {buttonSurface = a1.buttonSurface}
                )
            else
                a1.analytics.fireAnalyticsEvent(
                    EventNames.ContextualMenuButtonTradeItems,
                    {buttonSurface = a1.buttonSurface}
                )
            end

            local v1 = {
                name = AppPage.GenericWebPage,
                detail = ("%*users/%*/trade"):format(Url.BASE_URL, a1.profileId),
                extraProps = {titleKey = TextKeys.TradeItems},
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            a1.dispatch(NavigateDown(v1))
        end

        v1.onActivated = v2

        return v1
    end

return v1