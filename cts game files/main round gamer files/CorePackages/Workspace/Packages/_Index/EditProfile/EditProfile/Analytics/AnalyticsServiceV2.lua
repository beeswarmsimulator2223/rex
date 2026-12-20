-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfile.EditProfile.Analytics.AnalyticsServiceV2
-- Decompile time: 2.44 ms

local EditProfile = script:FindFirstAncestor("EditProfile")
local Parent = EditProfile.Parent
local TelemetryService = game:GetService("TelemetryService")
local Cryo = require(Parent.Cryo)
local Constants = require(EditProfile.Common.Constants)
local u20 = {
    EditProfileOpened = "EditProfileOpened",
    DisplayNameModalOpened = "DisplayNameModalOpened",
    DisplayNameModalLoaded = "DisplayNameModalLoaded",
    DisplayNameSaved = "DisplayNameSaved",
    DisplayNameTooShort = "DisplayNameTooShort",
    FilteredDisplayName = "FilteredDisplayName",
    EditUsernameOpened = "EditUsernameOpened",
    UsernameSaved = "UsernameSaved",
    DescriptionPINBlocked = "DescriptionPINBlocked",
    OpenAvatarMarketplace = "OpenAvatarMarketplace",
}
local u21 = {
    eventName = "EditProfileEvent",
    description = "Event to track edit profile",
    links = "https://github.rbx.com/Roblox/proto-schemas/blob/master/production/eventstream/social/edit_profile/lua_edit_profile_button_events.proto",
    lastUpdated = {2025, 1, 20},
    backends = {"EventIngest", "Points"},
}
u21.throttlingPercentage = game:DefineFastInt("EditProfileThrottleHundredthsPercent", 10000)

local function sendAnalyticsEvent(a1, a2)
    -- Line: 68
    -- upvalues: Cryo (val), TelemetryService (val), u21 (val)
    -- types: a1: table?, a2: table
    TelemetryService:LogEvent(
        u21,
        {
            customFields = Cryo.Dictionary.join(
                a1 or {},
                a2
            ),
            standardizedFields = {Enum.TelemetryStandardizedField.AddSessionInfo},
        }
    )
end

return {
    TelemetryEventType = u20,
    sendEditProfileOpened = function() -- Line: 89; upvalues: sendAnalyticsEvent (val), u20 (val)
        sendAnalyticsEvent(
            {page = "EditProfilePage"},
            {sub_event_type = u20.EditProfileOpened}
        )
    end,
    sendDisplayNameModalOpened = function() -- Line: 93; upvalues: sendAnalyticsEvent (val), u20 (val)
        sendAnalyticsEvent(
            {btn = "openEditDisplayName"},
            {sub_event_type = u20.DisplayNameModalOpened}
        )
    end,
    sendDisplayNameModalLoaded = function(a1) -- Line: 100; upvalues: sendAnalyticsEvent (val), u20 (val); types: a1: number?
        sendAnalyticsEvent(
            {page = "EditDisplayNameModal", statValue = a1},
            {sub_event_type = u20.DisplayNameModalLoaded, statValue = a1}
        )
    end,
    sendDisplayNameSaved = function(a1, a2) -- Line: 107; upvalues: sendAnalyticsEvent (val), u20 (val); types: a1: string?, a2: number?
        sendAnalyticsEvent(
            {btn = "saveDisplayName", displayName = a1, statValue = a2},
            {sub_event_type = u20.DisplayNameSaved, displayName = a1, statValue = a2}
        )
    end,
    sendDisplayNameTooShort = function(a1) -- Line: 114; upvalues: sendAnalyticsEvent (val), u20 (val); types: a1: string?
        sendAnalyticsEvent(
            {displayName = a1},
            {sub_event_type = u20.DisplayNameTooShort, displayName = a1}
        )
    end,
    sendFilteredDisplayName = function(a1) -- Line: 121; upvalues: sendAnalyticsEvent (val), u20 (val); types: a1: string?
        sendAnalyticsEvent(
            {displayName = a1},
            {sub_event_type = u20.FilteredDisplayName, displayName = a1}
        )
    end,
    sendEditUsernameOpened = function() -- Line: 128; upvalues: sendAnalyticsEvent (val), u20 (val)
        sendAnalyticsEvent(
            {btn = "openEditUsername"},
            {sub_event_type = u20.EditUsernameOpened}
        )
    end,
    sendUsernameSaved = function(a1) -- Line: 132; upvalues: sendAnalyticsEvent (val), u20 (val); types: a1: number?
        sendAnalyticsEvent(
            {statValue = a1},
            {sub_event_type = u20.UsernameSaved, statValue = a1}
        )
    end,
    sendOpenAvatarMarketplace = function() -- Line: 145; upvalues: sendAnalyticsEvent (val), u20 (val)
        sendAnalyticsEvent(
            {btn = "openAvatarMarketplace"},
            {sub_event_type = u20.OpenAvatarMarketplace}
        )
    end,
    sendError = function(a1) -- Line: 139; upvalues: Constants (val), sendAnalyticsEvent (val), u20 (val); types: a1: number
        if a1 == Constants.DescriptionErrorCodes.PinLocked then
            sendAnalyticsEvent(
                nil,
                {sub_event_type = u20.DescriptionPINBlocked}
            )
        end
    end,
}