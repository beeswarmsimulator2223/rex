-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceSave.AvatarExperienceSave.Requests.saveProfileConfiguration
-- Decompile time: 3.10 ms

local v1, v2
local AvatarEditorService = game:GetService("AvatarEditorService")
local Parent = script:FindFirstAncestor("AvatarExperienceSave").Parent
local Promise = require(Parent.Promise)

require(Parent.LuauPolyfill)

local AvatarExperienceAnalytics = require(Parent.AvatarExperienceAnalytics)
local AvatarExperienceFlags = require(Parent.AvatarExperienceFlags)
local buildProfileConfigurationApplyConfig = require(script.Parent.buildProfileConfigurationApplyConfig)
local reportAvatarEventCounterNoAnalyticsArgument = AvatarExperienceAnalytics.reportAvatarEventCounterNoAnalyticsArgument
local reportAvatarEditorServiceCounter = AvatarExperienceAnalytics.reportAvatarEditorServiceCounter
local AVATAR_EDITOR_SERVICE_ERRORS = AvatarExperienceAnalytics.Constants.AVATAR_EDITOR_SERVICE_ERRORS
local AVATAR_EDITOR_SERVICE_EVENTS = AvatarExperienceAnalytics.Constants.AVATAR_EDITOR_SERVICE_EVENTS
local AVATAR_EDITOR_SERVICE_COUNTER_STATUS = AvatarExperienceAnalytics.Constants.AVATAR_EDITOR_SERVICE_COUNTER_STATUS
local FFlagAXAvatarEditorServiceTelemetryV2 = AvatarExperienceFlags.FFlagAXAvatarEditorServiceTelemetryV2
local FFlagAXDeprecateAvatarEditorServiceTelemetryV1 = AvatarExperienceFlags.FFlagAXDeprecateAvatarEditorServiceTelemetryV1

return function(a1)
    -- Line: 40
    -- upvalues: Promise (val), AvatarExperienceFlags (val), buildProfileConfigurationApplyConfig (val)
    -- upvalues: FFlagAXAvatarEditorServiceTelemetryV2 (val), reportAvatarEditorServiceCounter (val)
    -- upvalues: AVATAR_EDITOR_SERVICE_EVENTS (val), AVATAR_EDITOR_SERVICE_COUNTER_STATUS (val)
    -- upvalues: AvatarEditorService (val), FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (val)
    -- upvalues: reportAvatarEventCounterNoAnalyticsArgument (val), AVATAR_EDITOR_SERVICE_ERRORS (val)
    return Promise.new(function(a1_2, a2)
        -- Line: 43
        -- upvalues: AvatarExperienceFlags (upval), buildProfileConfigurationApplyConfig (upval), a1 (val)
        -- upvalues: FFlagAXAvatarEditorServiceTelemetryV2 (upval), reportAvatarEditorServiceCounter (upval)
        -- upvalues: AVATAR_EDITOR_SERVICE_EVENTS (upval), AVATAR_EDITOR_SERVICE_COUNTER_STATUS (upval)
        -- upvalues: AvatarEditorService (upval), FFlagAXDeprecateAvatarEditorServiceTelemetryV1 (upval)
        -- upvalues: reportAvatarEventCounterNoAnalyticsArgument (upval), AVATAR_EDITOR_SERVICE_ERRORS (upval)
        local v1 = if not AvatarExperienceFlags.FFlagAXProfileConfigurationMultiFieldApply then
            {BackgroundAssetId = a1}
        else
            buildProfileConfigurationApplyConfig(a1)

        if FFlagAXAvatarEditorServiceTelemetryV2 then
            reportAvatarEditorServiceCounter(AVATAR_EDITOR_SERVICE_EVENTS.NoPromptApplyProfileConfiguration, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Request)
        end

        local v2 = AvatarEditorService:NoPromptApplyProfileConfiguration(v1)

        while not v2 do
            if FFlagAXAvatarEditorServiceTelemetryV2 then
                reportAvatarEditorServiceCounter(AVATAR_EDITOR_SERVICE_EVENTS.NoPromptApplyProfileConfiguration, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Error)
            end

            AvatarEditorService.PromptApplyProfileConfigurationCompleted:Wait()

            if not FFlagAXDeprecateAvatarEditorServiceTelemetryV1 then
                reportAvatarEventCounterNoAnalyticsArgument(AVATAR_EDITOR_SERVICE_ERRORS.NoPromptApplyProfileConfiguration)
            end

            if FFlagAXAvatarEditorServiceTelemetryV2 then
                reportAvatarEditorServiceCounter(AVATAR_EDITOR_SERVICE_EVENTS.NoPromptApplyProfileConfiguration, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Request)
            end

            v2 = AvatarEditorService:NoPromptApplyProfileConfiguration(v1)
        end

        local v3 = AvatarEditorService.PromptApplyProfileConfigurationCompleted:Wait()

        if v3 == Enum.AvatarPromptResult.Success then
            if FFlagAXAvatarEditorServiceTelemetryV2 then
                reportAvatarEditorServiceCounter(AVATAR_EDITOR_SERVICE_EVENTS.NoPromptApplyProfileConfiguration, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Success)
            end

            v4({avatarPromptResult = v3})

            return
        end

        if not FFlagAXDeprecateAvatarEditorServiceTelemetryV1 then
            reportAvatarEventCounterNoAnalyticsArgument(AVATAR_EDITOR_SERVICE_ERRORS.PromptApplyProfileConfigurationCompleted)
        end

        if FFlagAXAvatarEditorServiceTelemetryV2 then
            reportAvatarEditorServiceCounter(AVATAR_EDITOR_SERVICE_EVENTS.NoPromptApplyProfileConfiguration, AVATAR_EDITOR_SERVICE_COUNTER_STATUS.Error, v3)
        end

        v5({avatarPromptResult = v3})
    end)
end