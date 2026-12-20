-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.ViewAboutAction
-- Decompile time: 4.45 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local SharedFlags = require(Parent.SharedFlags)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local FFlagProfilePlatformNewProfileHeader = SharedFlags.FFlagProfilePlatformNewProfileHeader
local FFlagProfileAboutDetailsUseSheet = SharedFlags.FFlagProfileAboutDetailsUseSheet
local v1 = {}
local ViewAbout = Enums.ProfileActions.ViewAbout
v1[ViewAbout] = if not FFlagProfilePlatformNewProfileHeader then
    nil
else
    function(a1)
        -- Line: 25
        -- upvalues: Enums (val), ProfileTypes (val), EventNames (val), AppPage (val)
        -- upvalues: FFlagProfileAboutDetailsUseSheet (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
        -- upvalues: NavigateDown (val)
        local v1 = {text = a1.localized[Enums.ProfileActions.ViewAbout]}
        local v2 = {}

        v2[ProfileTypes.User] = function()
            -- Line: 29
            -- upvalues: a1 (val), EventNames (upval), AppPage (upval), FFlagProfileAboutDetailsUseSheet (upval)
            -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), NavigateDown (upval)
            a1.analytics.fireAnalyticsEvent(
                EventNames.CTAButtonViewFullProfile,
                {
                    buttonSurface = a1.buttonSurface,
                    btnContext = a1.profileWrapperContext.sourceInfo.source,
                }
            )

            local v1 = {
                name = AppPage.AboutDetailsSheet,
                extraProps = {
                    sections = a1.aboutSections,
                    profileName = if not FFlagProfileAboutDetailsUseSheet then nil else a1.aboutProfileName,
                },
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