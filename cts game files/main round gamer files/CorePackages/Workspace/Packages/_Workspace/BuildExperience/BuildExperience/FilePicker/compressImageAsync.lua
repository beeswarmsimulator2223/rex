-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.compressImageAsync
-- Decompile time: 7.48 ms

local v1
local BuildExperience = script:FindFirstAncestor("BuildExperience")

require(BuildExperience.Chat.chatTypes)

local FFlagBuildChatPhotoCompressQualityFlags = require(BuildExperience.Flags.FFlagBuildChatPhotoCompressQualityFlags)
local FIntBuildChatPhotoCompressMaxBytes = require(BuildExperience.Flags.FIntBuildChatPhotoCompressMaxBytes)
local FIntBuildChatPhotoCompressMaxDimension = require(BuildExperience.Flags.FIntBuildChatPhotoCompressMaxDimension)
local FIntBuildChatPhotoCompressMinDimension = require(BuildExperience.Flags.FIntBuildChatPhotoCompressMinDimension)
local FStringBuildChatPhotoCompressQualitySteps = require(BuildExperience.Flags.FStringBuildChatPhotoCompressQualitySteps)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local getLoadedFileService = require(script.Parent.getLoadedFileService)
local parseCompressQualitySteps_2 = require(script.Parent.parseCompressQualitySteps)
local v2 = FFlagBuildChatPhotoCompressQualityFlags
    and parseCompressQualitySteps_2(FStringBuildChatPhotoCompressQualitySteps)
    or {85, 78, 70, 62, 55}
local u64 = {Encoding = "JPEG"}
u64.MaxDimension = math.max(if not FFlagBuildChatPhotoCompressQualityFlags then 480 else if not (FIntBuildChatPhotoCompressMinDimension >= 1) then 480 else FIntBuildChatPhotoCompressMinDimension, FIntBuildChatPhotoCompressMaxDimension)
u64.SizeLimit = {
    MaxBytes = math.max(1, FIntBuildChatPhotoCompressMaxBytes),
    QualitySteps = v2,
    MinDimension = v1,
}
local u81 = {Encoding = "JPEG"}
u81.Quality = v2[#v2]
u81.MaxDimension = v1

return function(a1)
    -- Line: 75
    -- upvalues: getLoadedFileService (val), u64 (val), FFlagBuildChatAttachmentTelemetry (val), u81 (val)
    -- types: a1: userdata
    local Content, MimeType, Quality, Resolution, v1, v2
    local u2 = getLoadedFileService()

    if u2 == nil then
        return {status = "LoadFailed"}
    end

    local function compressAsync(a1_2) -- Line: 80; upvalues: u2 (val), a1 (val)
        local success, err = pcall(function() -- Line: 81; upvalues: u2 (upval), a1 (upval), a1_2 (val)
            return u2:CompressImageAsync(a1, a1_2)
        end)

        if success then
            return err
        end

        return nil
    end

    local u5 = u64
    local success, err = pcall(function() -- Line: 81; upvalues: u2 (val), a1 (val), u5 (val)
        return u2:CompressImageAsync(a1, u5)
    end)
    local v3 = if not success then nil else err
    local EncodeAttempts = if not FFlagBuildChatAttachmentTelemetry then nil else nil
    local v4 = if not FFlagBuildChatAttachmentTelemetry then nil else false

    if v3 ~= nil and v3.Status == "SizeLimitUnreachable" then
        if FFlagBuildChatAttachmentTelemetry then
            EncodeAttempts = v3.EncodeAttempts
            v4 = true
        end

        local u25 = u81
        local success_2, err_2 = pcall(function() -- Line: 81; upvalues: u2 (val), a1 (val), u25 (val)
            return u2:CompressImageAsync(a1, u25)
        end)
        v3 = if not success_2 then nil else err_2

        if v3 ~= nil and v3.Status == "Success" then
            if v3 == nil then
                return {status = "LoadFailed"}
            end

            Content = v3.Content
            MimeType = v3.MimeType

            if v3.Status == "UnsupportedFormat" then
                return {status = "NotSupported"}
            end

            if v3.Status == "TooLarge" then
                return {status = "TooLarge"}
            end

            if v3.Status == "Success" and Content ~= nil and MimeType ~= nil then
                Resolution = v3.Resolution
                v2 = {status = "Success", content = Content, mimeType = MimeType}
                v2.aspectRatio = if Resolution == nil then
                    nil
                else
                    if not (0 < Resolution.Y) then nil else Resolution.X / Resolution.Y

                if not FFlagBuildChatAttachmentTelemetry then
                    return v2, nil
                end

                v1 = {mimeType = MimeType, sizeBytes = v3.SizeBytes, resolution = Resolution}
                Quality = if not v4 then v3.Quality else u81.Quality
                v1.quality = Quality
                v1.attempts = if v4 then
                    if EncodeAttempts == nil then nil else EncodeAttempts + 1
                else
                    v3.EncodeAttempts
                v1.isBudgetUnreachable = v4

                return v2, v1
            end

            return {status = "LoadFailed"}
        end

        if FFlagBuildChatAttachmentTelemetry then
            return {status = "LoadFailed"},
                {
                    isBudgetUnreachable = true,
                    attempts = if EncodeAttempts == nil then nil else EncodeAttempts + 1,
                }
        end

        return {status = "LoadFailed"}
    end

    if v3 == nil then
        return {status = "LoadFailed"}
    end

    Content = v3.Content
    MimeType = v3.MimeType

    if v3.Status == "UnsupportedFormat" then
        return {status = "NotSupported"}
    end

    if v3.Status == "TooLarge" then
        return {status = "TooLarge"}
    end

    if v3.Status == "Success" and Content ~= nil and MimeType ~= nil then
        Resolution = v3.Resolution
        v2 = {status = "Success", content = Content, mimeType = MimeType}
        v2.aspectRatio = if Resolution == nil then
            nil
        else
            if not (0 < Resolution.Y) then nil else Resolution.X / Resolution.Y

        if not FFlagBuildChatAttachmentTelemetry then
            return v2, nil
        end

        v1 = {mimeType = MimeType, sizeBytes = v3.SizeBytes, resolution = Resolution}
        Quality = if not v4 then v3.Quality else u81.Quality
        v1.quality = Quality
        v1.attempts = if v4 then
            if EncodeAttempts == nil then nil else EncodeAttempts + 1
        else
            v3.EncodeAttempts
        v1.isBudgetUnreachable = v4

        return v2, v1
    end

    return {status = "LoadFailed"}
end