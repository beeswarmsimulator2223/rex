-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceAnalytics.AvatarExperienceAnalytics.sendPassthroughUnifiedEventLog
-- Decompile time: 4.43 ms

local Parent = script:FindFirstAncestor("AvatarExperienceAnalytics").Parent
local Cryo = require(Parent.Cryo)
local mutedError = require(Parent.Loggers).mutedError
local UnifiedLoggingSurface = require(Parent.AvatarExperienceNavigation).Enums.UnifiedLoggingSurface
local FFlagAXInExperienceNotificationsPassthrough = require(script.Parent.FFlagAXInExperienceNotificationsPassthrough)
local UnifiedEventTypes = require(script.Parent.Generated.UnifiedEventTypes)
local sendUnifiedEventLog = require(script.Parent.sendUnifiedEventLog)
local sendUnifiedEventLogForInstance = require(script.Parent.sendUnifiedEventLogForInstance)
local FFlagAXUnifiedEventStrictPayloads = require(Parent.AvatarExperienceFlags).FFlagAXUnifiedEventStrictPayloads

local function toUnifiedEventFields(a1) -- Line: 21
    return a1
end

local function reportIfNotPassthrough(a1, a2)
    -- Line: 31
    -- upvalues: UnifiedLoggingSurface (val), FFlagAXInExperienceNotificationsPassthrough (val), UnifiedEventTypes (val)
    -- upvalues: mutedError (val)
    -- types: a1: string
    if not (if a2.surface ~= UnifiedLoggingSurface.IN_EXPERIENCE_NOTIFICATIONS then
        UnifiedEventTypes.PassthroughSurfaces[a2.surface]
    else
        if FFlagAXInExperienceNotificationsPassthrough then
            UnifiedEventTypes.PassthroughSurfaces[a2.surface]
        else
            false) then
        mutedError(
            a1 .. ": surface is not on the passthrough route",
            {surface = tostring(a2.surface)}
        )
    end
end

return {
    send = function(a1, a2, a3)
        -- Line: 43
        -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), Cryo (val), sendUnifiedEventLog (val)
        -- upvalues: reportIfNotPassthrough (val)
        -- types: a2: userdata?
        local v1 = a3

        if FFlagAXUnifiedEventStrictPayloads then
            v1 = Cryo.Dictionary.join(
                a3 or {},
                {skipConformanceCheck = true}
            )
        end

        sendUnifiedEventLog(a1, a2, v1)
        reportIfNotPassthrough("sendPassthroughUnifiedEventLog", a1)
    end,
    sendForInstance = function(a1, a2, a3)
        -- Line: 56
        -- upvalues: FFlagAXUnifiedEventStrictPayloads (val), Cryo (val), sendUnifiedEventLogForInstance (val)
        -- upvalues: reportIfNotPassthrough (val)
        -- types: a1: userdata
        local v1 = a3

        if FFlagAXUnifiedEventStrictPayloads then
            v1 = Cryo.Dictionary.join(
                a3 or {},
                {skipConformanceCheck = true}
            )
        end

        sendUnifiedEventLogForInstance(a1, a2, v1)
        reportIfNotPassthrough("sendPassthroughUnifiedEventLogForInstance", a2)
    end,
}