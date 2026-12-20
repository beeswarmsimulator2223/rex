-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ServerTriggeredModals.ServerTriggeredModals.SduiV2.PromptsHandler.getEntryPointSurfaceConfig
-- Decompile time: 5.37 ms

local Parent = script:FindFirstAncestor("ServerTriggeredModals").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local PromptsEntryPoint = require(script.Parent.Parent.PromptsEntryPoint)
local SharedFlags = require(Parent.SharedFlags)
local v1 = game:DefineFastFlag("LuaAppPromptsHomepageConfigName", false)
local FFlagEdpGameLeavePromptsHandlerEnabled = SharedFlags.FFlagEdpGameLeavePromptsHandlerEnabled
local FFlagEdpOpenPromptsHandlerEnabled = SharedFlags.FFlagEdpOpenPromptsHandlerEnabled
local FFlagLuaAppEnableSduiHomePage = SharedFlags.FFlagLuaAppEnableSduiHomePage
local FFlagChatPushUpsellPromptsEnabled = SharedFlags.FFlagChatPushUpsellPromptsEnabled
local FFlagNotificationStreamPromptsHandlerEnabled = SharedFlags.FFlagNotificationStreamPromptsHandlerEnabled
local FFlagEventRsvpPushUpsellEnabled = SharedFlags.FFlagEventRsvpPushUpsellEnabled
local u31 = {}
local HomepageLaunch = PromptsEntryPoint.HomepageLaunch
u31[HomepageLaunch] = if v1 then
    {
        surfaceKey = "Prompts",
        appPage = AppPage.Home,
        configKey = "Prompts" .. PromptsEntryPoint.HomepageLaunch,
    }
else
    if not FFlagLuaAppEnableSduiHomePage then
        {
            appPage = AppPage.Home,
            surfaceKey = AppPage.Home,
            configKey = AppPage.Home,
        }
    else
        {
            surfaceKey = "Prompts",
            appPage = AppPage.Home,
            configKey = "Prompts" .. PromptsEntryPoint.HomepageLaunch,
        }
u31[PromptsEntryPoint.SelfUserProfileOpen] = {
    configKey = "ProfileCompletion",
    appPage = AppPage.ProfilePlatform,
    surfaceKey = AppPage.ProfilePlatform,
}
u31[PromptsEntryPoint.ChartsLaunch] = {
    surfaceKey = "ChartsPrompts",
    appPage = AppPage.Games,
    configKey = "Prompts" .. PromptsEntryPoint.ChartsLaunch,
}
local ExperienceDetailsPageSessionEnd = PromptsEntryPoint.ExperienceDetailsPageSessionEnd
u31[ExperienceDetailsPageSessionEnd] = if not FFlagEdpGameLeavePromptsHandlerEnabled then
    nil
else
    {
        surfaceKey = "ExperienceDetailsPrompts",
        appPage = AppPage.ExperienceDetail,
        configKey = "Prompts" .. PromptsEntryPoint.ExperienceDetailsPageSessionEnd,
    }
local ExperienceDetailsPageOpen = PromptsEntryPoint.ExperienceDetailsPageOpen
u31[ExperienceDetailsPageOpen] = if not FFlagEdpOpenPromptsHandlerEnabled then
    nil
else
    {
        surfaceKey = "ExperienceDetailsOpenPrompts",
        appPage = AppPage.ExperienceDetail,
        configKey = "Prompts" .. PromptsEntryPoint.ExperienceDetailsPageOpen,
    }
local ChatLandingOpen = PromptsEntryPoint.ChatLandingOpen
u31[ChatLandingOpen] = if not FFlagChatPushUpsellPromptsEnabled then
    nil
else
    {
        surfaceKey = "ChatLandingPrompts",
        appPage = AppPage.Chat,
        configKey = "Prompts" .. PromptsEntryPoint.ChatLandingOpen,
    }
local NotificationStreamOpen = PromptsEntryPoint.NotificationStreamOpen
u31[NotificationStreamOpen] = if not FFlagNotificationStreamPromptsHandlerEnabled then
    nil
else
    {
        surfaceKey = "NotificationStreamPrompts",
        appPage = AppPage.Notifications,
        configKey = "Prompts" .. PromptsEntryPoint.NotificationStreamOpen,
    }
local AppEventRsvpGoing = PromptsEntryPoint.AppEventRsvpGoing
u31[AppEventRsvpGoing] = if not FFlagEventRsvpPushUpsellEnabled then
    nil
else
    {
        surfaceKey = "EventRsvpGoingPrompts",
        appPage = AppPage.ExperienceDetail,
        configKey = "Prompts" .. PromptsEntryPoint.AppEventRsvpGoing,
    }

return function(a1, a2)
    -- Line: 112
    -- upvalues: u31 (val), FFlagEdpGameLeavePromptsHandlerEnabled (val), FFlagEdpOpenPromptsHandlerEnabled (val)
    -- types: a2: string?
    local v1 = u31[a1]
    local v2 = ("PromptsHandler: missing surface config for entry point \"%*\""):format(a1)

    assert(v1 ~= nil, v2)

    if not FFlagEdpGameLeavePromptsHandlerEnabled and not FFlagEdpOpenPromptsHandlerEnabled then
        return v1
    end

    if a2 ~= nil then
        return {
            appPage = v1.appPage,
            surfaceKey = v1.surfaceKey,
            configKey = ("%*-%*"):format(v1.configKey, a2),
        }
    end

    return v1
end