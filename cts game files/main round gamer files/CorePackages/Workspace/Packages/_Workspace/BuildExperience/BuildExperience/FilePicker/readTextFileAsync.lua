-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.readTextFileAsync
-- Decompile time: 8.15 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildChatTextAttachmentMaxUtf16CodeUnits = require(BuildExperience.Flags.FIntBuildChatTextAttachmentMaxUtf16CodeUnits)
local FIntBuildChatTextFileLoadMaxBytes = require(BuildExperience.Flags.FIntBuildChatTextFileLoadMaxBytes)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local getUtf16Length = require(BuildExperience.utils.getUtf16Length)
local u21 = {
    TooLarge = "TooLarge",
    Unavailable = "Unavailable",
    InsufficientStorage = "InsufficientStorage",
    PlatformError = "PlatformError",
    Cancelled = "Cancelled",
}

local function getMaxTextSizeBytes() -- Line: 40; upvalues: FIntBuildChatTextAttachmentMaxUtf16CodeUnits (val)
    return 3 * FIntBuildChatTextAttachmentMaxUtf16CodeUnits + 3
end

local function readLoadedTextFileAsync(a1)
    -- Line: 45
    -- upvalues: FIntBuildChatTextAttachmentMaxUtf16CodeUnits (val), getUtf16Length (val)
    -- types: a1: userdata
    local u1 = {}
    u1.sizeBytes = a1:GetSizeBytes()

    if u1.sizeBytes == 0 then
        a1:Destroy()
        return {status = "Empty"}, u1
    end

    local sizeBytes = u1.sizeBytes

    if 3 * FIntBuildChatTextAttachmentMaxUtf16CodeUnits + 3 < sizeBytes then
        a1:Destroy()
        return {status = "TooLarge"}, u1
    end

    local success, err = pcall(function() -- Line: 56; upvalues: a1 (val), u1 (val)
        return a1:ReadBytesAsync(0, u1.sizeBytes)
    end)
    a1:Destroy()

    if success and err ~= nil then
        local v1 = buffer.tostring(err)

        if string.sub(v1, 1, 3) == "﻿" then
            v1 = string.sub(v1, 4)
        end

        if v1 == "" then
            return {status = "Empty"}, u1
        end

        if utf8.len(v1) ~= nil and string.find(v1, "\000", 1, true) == nil then
            local v2 = getUtf16Length(v1)
            u1.sizeUtf16 = v2

            if FIntBuildChatTextAttachmentMaxUtf16CodeUnits < v2 then
                return {status = "TooLarge"}, u1
            end

            return {status = "Success", text = v1}, u1
        end

        return {status = "NotText"}, u1
    end

    return {status = "ReadFailed"}, u1
end

return function(a1)
    -- Line: 84
    -- upvalues: FFlagBuildChatAttachmentTelemetry (val), FIntBuildChatTextFileLoadMaxBytes (val)
    -- upvalues: FIntBuildChatTextAttachmentMaxUtf16CodeUnits (val), u21 (val), readLoadedTextFileAsync (val)
    -- upvalues: getUtf16Length (val)
    -- types: a1: userdata
    local v1 = a1:LoadAsync({
        MaxSizeBytes = if not FFlagBuildChatAttachmentTelemetry then
            3 * FIntBuildChatTextAttachmentMaxUtf16CodeUnits + 3
        else
            math.max(FIntBuildChatTextFileLoadMaxBytes, 3 * FIntBuildChatTextAttachmentMaxUtf16CodeUnits + 3),
    })
    local File = v1.File

    if v1.Status == "Success" and File ~= nil then
        if FFlagBuildChatAttachmentTelemetry then
            return readLoadedTextFileAsync(File)
        end

        local SizeBytes = File:GetSizeBytes()

        if SizeBytes == 0 then
            File:Destroy()
            return {status = "Empty"}
        end

        local success, err = pcall(function() -- Line: 105; upvalues: File (val), SizeBytes (val)
            return File:ReadBytesAsync(0, SizeBytes)
        end)
        File:Destroy()

        if success and err ~= nil then
            local v2 = buffer.tostring(err)

            if string.sub(v2, 1, 3) == "﻿" then
                v2 = string.sub(v2, 4)
            end

            if v2 == "" then
                return {status = "Empty"}
            end

            if utf8.len(v2) ~= nil and string.find(v2, "\000", 1, true) == nil then
                if FIntBuildChatTextAttachmentMaxUtf16CodeUnits < (getUtf16Length(v2)) then
                    return {status = "TooLarge"}
                end

                return {status = "Success", text = v2}
            end

            return {status = "NotText"}
        end

        return {status = "ReadFailed"}
    end

    return {status = u21[v1.Status] or "PlatformError"}
end