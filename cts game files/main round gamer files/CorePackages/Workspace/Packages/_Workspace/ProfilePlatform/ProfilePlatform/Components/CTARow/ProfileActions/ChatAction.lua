-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.CTARow.ProfileActions.ChatAction
-- Decompile time: 3.15 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local GuiService = game:GetService("GuiService")
local Foundation = require(Parent.Foundation)
local SocialCommon = require(Parent.SocialCommon)
local ButtonVariant = Foundation.Enums.ButtonVariant
local ChatEntryPointNames = SocialCommon.Enums.ChatEntryPointNames
local EnteredChatFromEntryPoint = require(Parent.AppChat.EnteredChatFromEntryPoint)
local NotificationTypeList = GuiService:GetNotificationTypeList()
local Enums = require(ProfilePlatform.Common.Enums)

require(ProfilePlatform.Components.CTARow.Types)

local EventNames = require(ProfilePlatform.Analytics.EventNames)
local ProfileTypes = Enums.ProfileTypes
local v1 = {}

v1[Enums.ProfileActions.Chat] = function(a1)
    -- Line: 19
    -- upvalues: Enums (val), ButtonVariant (val), ProfileTypes (val), EventNames (val), EnteredChatFromEntryPoint (val)
    -- upvalues: ChatEntryPointNames (val), GuiService (val), NotificationTypeList (val)
    local v1 = {
        text = a1.localized[Enums.ProfileActions.Chat],
        variant = ButtonVariant.Standard,
    }
    local v2 = {}

    v2[ProfileTypes.User] = function()
        -- Line: 24
        -- upvalues: a1 (val), Enums (upval), EventNames (upval), EnteredChatFromEntryPoint (upval)
        -- upvalues: ChatEntryPointNames (upval), GuiService (upval), NotificationTypeList (upval)
        if a1.buttonSurface ~= Enums.ButtonSurface.ContextualMenu then
            a1.analytics.fireAnalyticsEvent(
                EventNames.CTAButtonChat,
                {buttonSurface = a1.buttonSurface}
            )
        else
            a1.analytics.fireAnalyticsEvent(
                EventNames.ContextualMenuButtonChat,
                {buttonSurface = a1.buttonSurface}
            )
        end

        a1.dispatch(EnteredChatFromEntryPoint(ChatEntryPointNames.ProfilePeekView))
        GuiService:BroadcastNotification(a1.profileId, NotificationTypeList.LAUNCH_CONVERSATION)
    end

    v1.onActivated = v2

    return v1
end

return v1