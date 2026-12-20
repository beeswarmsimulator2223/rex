-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.createComposerAttachmentTelemetry
-- Decompile time: 5.07 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Chat.chatTypes)

local attachmentTelemetry = require(BuildExperience.Telemetry.attachmentTelemetry)
local getAttachmentEventParameters = require(BuildExperience.Telemetry.getAttachmentEventParameters)
local getImageAttachmentStatus = require(BuildExperience.Chat.getImageAttachmentStatus)
local getResourceAttachmentStatus = require(BuildExperience.Chat.getResourceAttachmentStatus)
local sendBuildExperienceEvent = require(BuildExperience.Telemetry.sendBuildExperienceEvent)

require(script.Parent.createComposerDictationTelemetry)
require(script.Parent.usePickFiles)

local u39 = {permission_denied = "NeedPermission", read_error = "ReadFailed"}

return function(a1)
    -- Line: 59
    -- upvalues: sendBuildExperienceEvent (val), u39 (val), attachmentTelemetry (val)
    -- upvalues: getAttachmentEventParameters (val), getImageAttachmentStatus (val), getResourceAttachmentStatus (val)
    -- types: a1: table
    local function getGranularity() -- Line: 60; upvalues: a1 (val)
        if a1.getGranularity ~= nil then
            return (a1.getGranularity())
        end

        return {}
    end

    local function send(a1_2, a2)
        -- Line: 64
        -- upvalues: a1 (val), sendBuildExperienceEvent (upval)
        -- types: a2: table
        a2.surface = a1.surface
        sendBuildExperienceEvent(
            a1_2,
            if a1.getGranularity == nil then {} else a1.getGranularity(),
            a2
        )
    end

    local function logCapturePickFinished(a1_2, a2, a3)
        -- Line: 69
        -- upvalues: a1 (val), sendBuildExperienceEvent (upval)
        -- types: a1_2: string, a2: number, a3: number
        local v1 = {
            source = "captures",
            status = a1_2,
            addedCount = tostring(a2),
            availableCount = tostring(a3),
            surface = a1.surface,
        }
        sendBuildExperienceEvent(
            "CHAT_ATTACHMENT_PICK_FINISHED",
            if a1.getGranularity == nil then {} else a1.getGranularity(),
            v1
        )
    end

    return {
        logMenuOpen = function() -- Line: 79; upvalues: a1 (val), sendBuildExperienceEvent (upval)
            local v1 = {surface = a1.surface}
            sendBuildExperienceEvent(
                "CHAT_ATTACHMENT_MENU_OPEN",
                if a1.getGranularity == nil then {} else a1.getGranularity(),
                v1
            )
        end,
        logMenuDismissed = function() -- Line: 82; upvalues: a1 (val), sendBuildExperienceEvent (upval)
            local v1 = {surface = a1.surface}
            sendBuildExperienceEvent(
                "CHAT_ATTACHMENT_MENU_DISMISSED",
                if a1.getGranularity == nil then {} else a1.getGranularity(),
                v1
            )
        end,
        logMenuItemClick = function(a1_2) -- Line: 85; upvalues: a1 (val), sendBuildExperienceEvent (upval); types: a1_2: string
            local v1 = {item = a1_2, surface = a1.surface}
            sendBuildExperienceEvent(
                "CHAT_ATTACHMENT_MENU_ITEM_CLICK",
                if a1.getGranularity == nil then {} else a1.getGranularity(),
                v1
            )
        end,
        logFilePickFinished = function(a1_2, a2) -- Line: 88; upvalues: a1 (val), sendBuildExperienceEvent (upval); types: a1_2: string
            local v1 = {
                source = a1_2,
                status = a2.status,
                addedCount = tostring(a2.addedCount),
                truncated = tostring(a2.truncated),
                surface = a1.surface,
            }
            sendBuildExperienceEvent(
                "CHAT_ATTACHMENT_PICK_FINISHED",
                if a1.getGranularity == nil then {} else a1.getGranularity(),
                v1
            )
        end,
        logCapturePickAtLimit = function() -- Line: 96; upvalues: a1 (val), sendBuildExperienceEvent (upval)
            local v1 = {
                source = "captures",
                status = "AtLimit",
                addedCount = tostring(0),
                availableCount = tostring(0),
                surface = a1.surface,
            }
            sendBuildExperienceEvent(
                "CHAT_ATTACHMENT_PICK_FINISHED",
                if a1.getGranularity == nil then {} else a1.getGranularity(),
                v1
            )
        end,
        startCaptureGalleryPickTelemetry = function() -- Line: 99; upvalues: u39 (upval), a1 (val), sendBuildExperienceEvent (upval)
            local u0 = nil
            local u1 = nil
            local u2 = false

            return {
                onInitialLoad = function(a1, a2, a3)
                    -- Line: 104
                    -- upvalues: u0 (ref), u39 (upval)
                    -- types: a1: table, a2: boolean, a3: string?
                    if not a2 then
                        u0 = not (a3 == nil) and u39[a3] or "ReadFailed"
                    end
                end,
                confirm = function(a1) -- Line: 111; upvalues: u1 (ref); types: a1: number
                    u1 = a1
                end,
                finish = function(a1_2)
                    -- Line: 114
                    -- upvalues: u2 (ref), u0 (ref), u1 (ref), a1 (upval), sendBuildExperienceEvent (upval)
                    -- types: a1_2: number
                    if u2 then
                        return
                    end

                    u2 = true
                    local v1 = {
                        source = "captures",
                        status = u0 or (if u1 == nil then "Cancelled" else "Success"),
                        addedCount = tostring(u1 or 0),
                        availableCount = tostring(if u0 == nil then a1_2 else 0),
                        surface = a1.surface,
                    }

                    sendBuildExperienceEvent(
                        "CHAT_ATTACHMENT_PICK_FINISHED",
                        if a1.getGranularity == nil then {} else a1.getGranularity(),
                        v1
                    )
                end,
            }
        end,
        logImageRemoved = function(a1_2)
            -- Line: 129
            -- upvalues: attachmentTelemetry (upval), a1 (val), getAttachmentEventParameters (upval)
            -- upvalues: getImageAttachmentStatus (upval)
            attachmentTelemetry.get().logRemoved(
                if a1.getGranularity == nil then {} else a1.getGranularity(),
                getAttachmentEventParameters.forImage(a1_2),
                getImageAttachmentStatus(a1_2)
            )
        end,
        logResourceRemoved = function(a1_2)
            -- Line: 134
            -- upvalues: attachmentTelemetry (upval), a1 (val), getAttachmentEventParameters (upval)
            -- upvalues: getResourceAttachmentStatus (upval)
            attachmentTelemetry.get().logRemoved(
                if a1.getGranularity == nil then {} else a1.getGranularity(),
                getAttachmentEventParameters.forResource(a1_2),
                getResourceAttachmentStatus(a1_2)
            )
        end,
    }
end