-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.EditAppearanceActions
-- Decompile time: 8.82 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local Foundation = require(Parent.Foundation)
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local FFlagProfilePlatformEnableEditAppearanceMenu = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableEditAppearanceMenu)
local FFlagProfilePlatformEditBackgroundMenuItem = require(ProfilePlatform.Flags.FFlagProfilePlatformEditBackgroundMenuItem)
local FFlagProfilePlatformEnableEditLook = require(ProfilePlatform.Flags.FFlagProfilePlatformEnableEditLook)
local v1 = {}
local EditAppearance = Enums.ProfileActions.EditAppearance
v1[EditAppearance] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    function(a1) -- Line: 22; upvalues: Enums (val), ButtonVariant (val), ProfileTypes (val), EventNames (val)
        local v1 = {
            text = a1.localized[Enums.ProfileActions.EditAppearance],
            variant = ButtonVariant.Emphasis,
        }
        local v2 = {}

        v2[ProfileTypes.User] = function() -- Line: 27; upvalues: a1 (val), EventNames (upval)
            a1.analytics.fireAnalyticsEvent(
                EventNames.CTAButtonEditAppearance,
                {buttonSurface = a1.buttonSurface}
            )
        end

        v1.onActivated = v2

        return v1
    end

v1[Enums.ProfileActions.EditAvatar] = function(a1)
    -- Line: 37
    -- upvalues: Enums (val), FFlagProfilePlatformEnableEditAppearanceMenu (val), IconName (val), ProfileTypes (val)
    -- upvalues: EventNames (val)
    local v1 = {
        text = a1.localized[Enums.ProfileActions.EditAvatar],
        icon = if not FFlagProfilePlatformEnableEditAppearanceMenu then nil else IconName.Person,
    }
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 42
        -- upvalues: a1 (val), FFlagProfilePlatformEnableEditAppearanceMenu (upval), EventNames (upval)
        a1.analytics.fireAnalyticsEvent(
            if not FFlagProfilePlatformEnableEditAppearanceMenu then EventNames.CTAButtonEditAvatar else EventNames.EditAppearanceMenuEditAvatar,
            {buttonSurface = a1.buttonSurface}
        )

        a1.navigateTo.editAvatar()
    end

    v1.onActivated = v2

    return v1
end

local EditLook = Enums.ProfileActions.EditLook
v1[EditLook] = if not FFlagProfilePlatformEnableEditLook then
    nil
else
    function(a1) -- Line: 58; upvalues: Enums (val), IconName (val), ProfileTypes (val), EventNames (val)
        local v1 = {
            text = a1.localized[Enums.ProfileActions.EditLook],
            icon = IconName.Person,
        }
        local v2 = {}

        v2[ProfileTypes.User] = function() -- Line: 63; upvalues: a1 (val), EventNames (upval)
            a1.analytics.fireAnalyticsEvent(
                EventNames.CTAButtonEditLook,
                {buttonSurface = a1.buttonSurface}
            )

            a1.navigateTo.editAvatar()
        end

        v1.onActivated = v2

        return v1
    end
local EditEmotes = Enums.ProfileActions.EditEmotes
v1[EditEmotes] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    function(a1) -- Line: 75; upvalues: Enums (val), IconName (val), ProfileTypes (val), EventNames (val)
        local v1 = {
            text = a1.localized[Enums.ProfileActions.EditEmotes],
            icon = IconName.SquareFaceWavingHand,
        }
        local v2 = {}

        v2[ProfileTypes.User] = function() -- Line: 80; upvalues: a1 (val), EventNames (upval)
            a1.analytics.fireAnalyticsEvent(
                EventNames.EditAppearanceMenuEditEmote,
                {buttonSurface = a1.buttonSurface}
            )

            local editEmotes = a1.navigateTo.editEmotes

            if editEmotes then
                editEmotes()
            end
        end

        v1.onActivated = v2

        return v1
    end
local SwitchAvatar = Enums.ProfileActions.SwitchAvatar
v1[SwitchAvatar] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    function(a1) -- Line: 95; upvalues: Enums (val), IconName (val), ProfileTypes (val), EventNames (val)
        local v1 = {
            text = a1.localized[Enums.ProfileActions.SwitchAvatar],
            icon = IconName.PersonStandingArrowReverse,
        }
        local v2 = {}

        v2[ProfileTypes.User] = function() -- Line: 100; upvalues: a1 (val), EventNames (upval)
            a1.analytics.fireAnalyticsEvent(
                EventNames.EditAppearanceMenuSwitchAvatar,
                {buttonSurface = a1.buttonSurface}
            )

            local switchAvatar = a1.navigateTo.switchAvatar

            if switchAvatar then
                switchAvatar()
            end
        end

        v1.onActivated = v2

        return v1
    end
local EditBackground = Enums.ProfileActions.EditBackground
v1[EditBackground] = if not FFlagProfilePlatformEnableEditAppearanceMenu then
    nil
else
    if not FFlagProfilePlatformEditBackgroundMenuItem then
        nil
    else
        function(a1) -- Line: 116; upvalues: Enums (val), IconName (val), ProfileTypes (val), EventNames (val)
            local v1 = {
                text = a1.localized[Enums.ProfileActions.EditBackground],
                icon = IconName.Image,
            }
            local v2 = {}

            v2[ProfileTypes.User] = function() -- Line: 121; upvalues: a1 (val), EventNames (upval)
                a1.analytics.fireAnalyticsEvent(
                    EventNames.EditAppearanceMenuEditBackground,
                    {buttonSurface = a1.buttonSurface}
                )

                local editBackground = a1.navigateTo.editBackground

                if editBackground then
                    editBackground()
                end
            end

            v1.onActivated = v2

            return v1
        end

return v1