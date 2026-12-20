-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.FilePicker.startPickedImageUpload
-- Decompile time: 18.32 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local AssetUserAuth = require(Parent.DataHydration.AssetUserAuth)

require(BuildExperience.Chat.chatTypes)

local FIntBuildChatPhotoPollIntervalMilliseconds = require(BuildExperience.Flags.FIntBuildChatPhotoPollIntervalMilliseconds)
local FIntBuildChatPhotoPollTimeoutSeconds = require(BuildExperience.Flags.FIntBuildChatPhotoPollTimeoutSeconds)
local FFlagBuildChatAttachmentTelemetry = require(BuildExperience.Flags.FFlagBuildChatAttachmentTelemetry)
local createImageAttachmentAssetAsync = require(script.Parent.createImageAttachmentAssetAsync)

require(script.Parent.getPhotoAttachmentFlow)

local loadPickedImageAsync = require(script.Parent.loadPickedImageAsync)
local readImageContentAsync = require(script.Parent.readImageContentAsync)
local u46 = {status = "Cancelled"}

local function getOperationId(a1) -- Line: 90
    return string.match(a1.path, "operations/(.+)$") or a1.path
end

return function(a1, a2, a3)
    -- Line: 96
    -- upvalues: AssetUserAuth (val), FIntBuildChatPhotoPollIntervalMilliseconds (val)
    -- upvalues: FIntBuildChatPhotoPollTimeoutSeconds (val), FFlagBuildChatAttachmentTelemetry (val), u46 (val)
    -- upvalues: readImageContentAsync (val), createImageAttachmentAssetAsync (val), loadPickedImageAsync (val)
    -- types: a1: userdata, a3: function
    local u5 = AssetUserAuth.getAssetUserAuthStore()
    local u6 = {}
    u6.intervalSeconds = FIntBuildChatPhotoPollIntervalMilliseconds / 1000
    u6.timeoutSeconds = FIntBuildChatPhotoPollTimeoutSeconds
    local u10 = false
    local u11 = false
    local u12 = {}
    local u13 = nil
    local u14 = ""
    local u15 = nil
    local u16 = false
    local u17 = nil
    local u18 = nil
    local u21 = if not FFlagBuildChatAttachmentTelemetry then nil else nil
    local u24 = if not FFlagBuildChatAttachmentTelemetry then nil else nil
    local u25 = 0
    local u26 = false

    local function fail(a1, a2)
        -- Line: 124
        -- upvalues: u26 (ref), u11 (ref), a3 (val), u12 (ref), FFlagBuildChatAttachmentTelemetry (upval), u17 (ref)
        -- upvalues: u25 (ref)
        u26 = true
        local v1 = true

        if a1 ~= "UploadFailed" then
            v1 = a1 == "ModerationTimedOut"
        end

        u11 = v1
        a3({
            status = "Failed",
            error = a1,
            durations = table.clone(u12),
            assetId = if not FFlagBuildChatAttachmentTelemetry then nil else u17,
            attempt = if not FFlagBuildChatAttachmentTelemetry then nil else u25,
            details = if not FFlagBuildChatAttachmentTelemetry then nil else a2,
        })
    end

    local function createAssetAsync(a1)
        -- Line: 137
        -- upvalues: u16 (ref), u15 (ref), u5 (val), u10 (ref), u46 (upval), FFlagBuildChatAttachmentTelemetry (upval)
        -- upvalues: u24 (ref), readImageContentAsync (upval), u12 (ref), createImageAttachmentAssetAsync (upval)
        -- upvalues: u14 (ref), u6 (val)
        -- types: a1: userdata
        local assetId, response, v1, v2, v3, v4, v5, v6, v7

        if (if not u16 then nil else u15) == nil then
            v3 = u15

            if v3 ~= nil then
                u16 = false
                v4, v5 = u5.pollUntilDone(v3, u6):await()

                if u10 then
                    return u46
                end

                if not v4 then
                    u16 = true
                    return {status = "Failed", error = "UploadFailed"}
                end

                if v5.status ~= "done" then
                    return {status = "Failed", error = "UploadFailed"}
                end

                response = v5.operation.response
                assetId = if response == nil then nil else response.assetId

                if assetId ~= nil then
                    return {status = "Created", assetId = tostring(assetId)}
                end

                u15 = nil

                return {status = "Failed", error = "UploadFailed"}
            end

            v4 = if not FFlagBuildChatAttachmentTelemetry then nil else os.clock()

            if FFlagBuildChatAttachmentTelemetry then
                u24 = "Read"
            end

            v5 = readImageContentAsync(a1)

            if FFlagBuildChatAttachmentTelemetry then
                u12.readSeconds = (u12.readSeconds or 0) + os.clock() - v4
                u24 = "Upload"
            end

            if u10 then
                return u46
            end

            if v5 == nil then
                return {status = "Failed", error = "LoadFailed"}
            end

            v6, v7 = createImageAttachmentAssetAsync(v5, u14):await()

            if u10 then
                return u46
            end

            if not v6 then
                return {status = "Failed", error = "UploadFailed"}
            end

            u15 = v7
            u16 = false
            v4, v5 = u5.pollUntilDone(v7, u6):await()

            if u10 then
                return u46
            end

            if not v4 then
                u16 = true
                return {status = "Failed", error = "UploadFailed"}
            end

            if v5.status ~= "done" then
                return {status = "Failed", error = "UploadFailed"}
            end

            response = v5.operation.response

            if (if response == nil then nil else response.assetId) == nil then
                u15 = nil
                return {status = "Failed", error = "UploadFailed"}
            end

            return {status = "Created", assetId = tostring(assetId)}
        end

        local refreshOperation = u5.refreshOperation
        local path = string.match(v1.path, "operations/(.+)$") or v1.path
        v2, v3 = refreshOperation(path):await()

        if u10 then
            return u46
        end

        if v2 and v3 ~= nil then
            if v3.done and v3.error ~= nil then
                u15 = nil
            end

            v3 = u15

            if v3 ~= nil then
                u16 = false
                v4, v5 = u5.pollUntilDone(v3, u6):await()

                if u10 then
                    return u46
                end

                if not v4 then
                    u16 = true
                    return {status = "Failed", error = "UploadFailed"}
                end

                if v5.status ~= "done" then
                    return {status = "Failed", error = "UploadFailed"}
                end

                response = v5.operation.response
                assetId = if response == nil then nil else response.assetId

                if assetId ~= nil then
                    return {status = "Created", assetId = tostring(assetId)}
                end

                u15 = nil

                return {status = "Failed", error = "UploadFailed"}
            end

            v4 = if not FFlagBuildChatAttachmentTelemetry then nil else os.clock()

            if FFlagBuildChatAttachmentTelemetry then
                u24 = "Read"
            end

            v5 = readImageContentAsync(a1)

            if FFlagBuildChatAttachmentTelemetry then
                u12.readSeconds = (u12.readSeconds or 0) + os.clock() - v4
                u24 = "Upload"
            end

            if u10 then
                return u46
            end

            if v5 == nil then
                return {status = "Failed", error = "LoadFailed"}
            end

            v6, v7 = createImageAttachmentAssetAsync(v5, u14):await()

            if u10 then
                return u46
            end

            if not v6 then
                return {status = "Failed", error = "UploadFailed"}
            end

            u15 = v7
            u16 = false
            v4, v5 = u5.pollUntilDone(v7, u6):await()

            if u10 then
                return u46
            end

            if not v4 then
                u16 = true
                return {status = "Failed", error = "UploadFailed"}
            end

            if v5.status ~= "done" then
                return {status = "Failed", error = "UploadFailed"}
            end

            response = v5.operation.response
            assetId = if response == nil then nil else response.assetId

            if assetId ~= nil then
                return {status = "Created", assetId = tostring(assetId)}
            end

            u15 = nil

            return {status = "Failed", error = "UploadFailed"}
        end

        return {status = "Failed", error = "UploadFailed"}
    end

    local function loadAsync()
        -- Line: 209
        -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), u24 (ref), loadPickedImageAsync (upval), a1 (val)
        -- upvalues: a2 (val), u12 (ref), u10 (ref), fail (val), u13 (ref), u14 (ref), u21 (ref), a3 (val)
        local v1
        local v2 = os.clock()
        local v3 = if not FFlagBuildChatAttachmentTelemetry then nil else nil

        if not FFlagBuildChatAttachmentTelemetry then
            v1 = loadPickedImageAsync(a1, a2)
        else
            u24 = "Load"
            local v4, v5 = loadPickedImageAsync(
                a1,
                a2,
                function() -- Line: 215; upvalues: u24 (upval)
                    u24 = "Compress"
                end
            )
            v1 = v4
            v3 = v5
        end

        a1:Destroy()

        u12.loadSeconds = os.clock() - v2

        if u10 then
            return nil
        end

        if FFlagBuildChatAttachmentTelemetry and v3 ~= nil then
            u12.compressSeconds = v3.compressSeconds
        end

        if v1.status ~= "Success" then
            if not FFlagBuildChatAttachmentTelemetry then
                fail(v1.status)
            else
                fail(v1.status, v3)
            end

            return nil
        end

        u13 = v1.content
        u14 = v1.mimeType

        if not FFlagBuildChatAttachmentTelemetry then
            a3({status = "Loaded", content = v1.content, aspectRatio = v1.aspectRatio})
        else
            u21 = v3
            a3({
                status = "Loaded",
                content = v1.content,
                aspectRatio = v1.aspectRatio,
                details = v3,
            })
        end

        return v1.content
    end

    local function uploadAsync(a1)
        -- Line: 253
        -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), u24 (ref), createAssetAsync (val), u12 (ref), fail (val)
        -- upvalues: u17 (ref)
        -- types: a1: userdata
        local v1 = os.clock()

        if FFlagBuildChatAttachmentTelemetry then
            u24 = "Upload"
        end

        local v2 = createAssetAsync(a1)
        u12.uploadSeconds = (u12.uploadSeconds or 0) + os.clock() - v1

        if v2.status == "Cancelled" then
            return nil
        end

        if v2.status == "Failed" then
            fail(v2.error)
            return nil
        end

        u17 = v2.assetId

        return v2.assetId
    end

    local function pollModerationAsync(a1)
        -- Line: 270
        -- upvalues: FFlagBuildChatAttachmentTelemetry (upval), u24 (ref), u5 (val), u6 (val), u18 (ref), u12 (ref)
        -- upvalues: u10 (ref), fail (val), u26 (ref), a3 (val), u21 (ref), u25 (ref)
        -- types: a1: string
        local v1 = os.clock()

        if FFlagBuildChatAttachmentTelemetry then
            u24 = "Moderation"
        end

        local u10_2 = u5.pollModeration(a1, u6)

        function u18() -- Line: 276; upvalues: u10_2 (val)
            u10_2:cancel()
        end

        local v2, v3 = u10_2:await()
        u18 = nil
        u12.moderationSeconds = (u12.moderationSeconds or 0) + os.clock() - v1

        if u10 then
            return
        end

        if v2 and v3.status ~= "timed_out" then
            if v3.status == "rejected" then
                fail("Rejected")
                return
            end

            if v3.status == "failed" then
                fail("UploadFailed")
                return
            end

            u26 = true
            a3({
                status = "Approved",
                assetId = a1,
                durations = table.clone(u12),
                details = if not FFlagBuildChatAttachmentTelemetry then nil else u21,
                attempt = if not FFlagBuildChatAttachmentTelemetry then nil else u25,
            })

            return
        end

        fail("ModerationTimedOut")
    end

    local function run()
        -- Line: 304
        -- upvalues: u13 (ref), loadAsync (val), u17 (ref), uploadAsync (val), pollModerationAsync (val)
        local v1 = u13 or loadAsync()

        if v1 == nil then
            return
        end

        local v2 = u17 or uploadAsync(v1)

        if v2 == nil then
            return
        end

        pollModerationAsync(v2)
    end

    local function runProtected()
        -- Line: 317
        -- upvalues: u25 (ref), u26 (ref), FFlagBuildChatAttachmentTelemetry (upval), u12 (ref), u13 (ref)
        -- upvalues: loadAsync (val), u17 (ref), uploadAsync (val), pollModerationAsync (val), u10 (ref), a1 (val)
        -- upvalues: fail (val)
        u25 = u25 + 1
        local v1 = u25
        u26 = false

        if FFlagBuildChatAttachmentTelemetry then
            u12 = {}
        end

        local success, err = pcall(function()
            -- Line: 324
            -- upvalues: u13 (upval), loadAsync (upval), u17 (upval), uploadAsync (upval), pollModerationAsync (upval)
            local v1 = u13 or loadAsync()

            if v1 == nil then
                return
            end

            local v2 = u17 or uploadAsync(v1)

            if v2 == nil then
                return
            end

            pollModerationAsync(v2)
        end)

        if success then
            return
        end

        warn((("[BuildExperience] Picked image upload threw: %*"):format((tostring(err)))))

        if not u10 and not u26 and v1 == u25 then
            if u13 ~= nil then
                fail("UploadFailed")
                return
            end

            pcall(function() -- Line: 337; upvalues: a1 (upval)
                a1:Destroy()
            end)

            fail("LoadFailed")
        end
    end

    task.spawn(runProtected)

    return {
        retry = function() -- Line: 349; upvalues: u10 (ref), u11 (ref), runProtected (val)
            if not u10 and u11 then
                u11 = false
                task.spawn(runProtected)
            end
        end,
        cancel = function() -- Line: 356; upvalues: u10 (ref), u11 (ref), u18 (ref)
            u10 = true
            u11 = false

            if u18 ~= nil then
                u18()
            end
        end,
        getStep = if not FFlagBuildChatAttachmentTelemetry then
            nil
        else
            function() -- Line: 364; upvalues: u24 (ref)
                return u24
            end,
    }
end