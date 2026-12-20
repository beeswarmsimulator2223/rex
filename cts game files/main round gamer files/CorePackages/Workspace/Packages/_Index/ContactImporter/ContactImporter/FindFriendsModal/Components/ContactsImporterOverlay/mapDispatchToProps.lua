-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.FindFriendsModal.Components.ContactsImporterOverlay.mapDispatchToProps
-- Decompile time: 1.96 ms

local Parent = script.Parent.Parent.Parent.Parent
local dependencies = require(Parent.dependencies)
local Parent_2 = Parent.Parent
local NetworkingUserSettings = dependencies.NetworkingUserSettings
local UpdateContactImporterModalLogic = dependencies.SocialModalsCommon.Actions.UpdateContactImporterModalLogic
local AppPage = require(Parent_2.RobloxAppEnums).AppPage
local NavigateDown = require(Parent_2.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent_2.SharedFlags).FFlagSignalsNavP3Dispatch
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent_2.RobloxAppNavigation).NavigationCommands
local ToastRodux = require(Parent_2.ToastRodux)

return function(a1)
    -- Line: 19
    -- upvalues: UpdateContactImporterModalLogic (val), NetworkingUserSettings (val), AppPage (val)
    -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateDown (val), ToastRodux (val)
    return {
        hideContactImporterModal = function() -- Line: 21; upvalues: a1 (val), UpdateContactImporterModalLogic (upval)
            return a1(
                UpdateContactImporterModalLogic({hasOSPermissions = true, shouldShowContactImporterUpsellModal = false})
            )
        end,
        getUserSettingsMetadata = function() -- Line: 27; upvalues: a1 (val), NetworkingUserSettings (upval)
            return a1(NetworkingUserSettings.GetUserSettingsMetadata.API())
        end,
        openLearnMoreLink = function()
            -- Line: 30
            -- upvalues: AppPage (upval), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), a1 (val)
            -- upvalues: NavigateDown (upval)
            local v1 = {
                detail = "https://en.help.roblox.com/hc/articles/7416652004884",
                name = AppPage.GenericWebPage,
                extraProps = {title = ""},
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            a1(NavigateDown(v1, nil))
        end,
        showToast = function(a1_2) -- Line: 44; upvalues: a1 (val), ToastRodux (upval)
            a1(
                ToastRodux.Actions.SetCurrentToastMessage({toastMessage = a1_2})
            )
        end,
    }
end