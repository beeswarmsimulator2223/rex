-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Telemetry.attachmentTelemetry
-- Decompile time: 35.20 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
require(BuildExperience.Components.Chat.createComposerDictationTelemetry)

local chatTypes = require(BuildExperience.Chat.chatTypes)
require(BuildExperience.Chat.getPasteOutcome)

local getAttachmentEventParameters = require(script.Parent.getAttachmentEventParameters)
local sendBuildExperienceEvent = require(script.Parent.sendBuildExperienceEvent)

require(BuildExperience.FilePicker.readTextFileAsync)
require(BuildExperience.FilePicker.startPickedImageUpload)

local function findCaptureImage(a1, a2) -- Line: 110; types: a1: table
    for i, j in a1 do
        if j.capture == a2 then
            return j
        end
    end

    return nil
end

local u37 = {sizeBytes = true, sizeUtf16 = true, encodedSizeBytes = true}
local u38 = {"sizeBytes", "sizeUtf16", "encodedSizeBytes", "assetId"}

local function getPickedImageParameters(a1)
    -- Line: 126
    -- upvalues: getAttachmentEventParameters (val)
    -- types: a1: string
    return getAttachmentEventParameters.forImage({id = a1})
end

local function getMilliseconds(a1) -- Line: 130; types: a1: number
    return (tostring((math.max(0, (math.round(a1 * 1000))))))
end

local function setMilliseconds(a1, a2, a3) -- Line: 134; types: a2: string, a3: number?
    if a3 ~= nil then
        a1[a2] = (tostring((math.max(0, (math.round(a3 * 1000))))))
    end
end

local function setNumber(a1, a2, a3) -- Line: 140; types: a2: string, a3: number?
    if a3 ~= nil then
        a1[a2] = (tostring((math.round(a3))))
    end
end

local function setPickedImageDurations(a1, a2) -- Line: 148
    local loadSeconds = a2.loadSeconds
    local uploadSeconds = a2.uploadSeconds
    local v1 = if loadSeconds == nil then nil else loadSeconds - (a2.compressSeconds or 0)

    if v1 ~= nil then
        a1.loadMs = tostring((math.max(0, (math.round(v1 * 1000)))))
    end

    local compressSeconds = a2.compressSeconds

    if compressSeconds ~= nil then
        a1.compressMs = tostring((math.max(0, (math.round(compressSeconds * 1000)))))
    end

    local readSeconds = a2.readSeconds

    if readSeconds ~= nil then
        a1.readMs = tostring((math.max(0, (math.round(readSeconds * 1000)))))
    end

    v1 = if uploadSeconds == nil then nil else uploadSeconds - (a2.readSeconds or 0)

    if v1 ~= nil then
        a1.uploadMs = tostring((math.max(0, (math.round(v1 * 1000)))))
    end

    local moderationSeconds = a2.moderationSeconds

    if moderationSeconds ~= nil then
        a1.moderationMs = tostring((math.max(0, (math.round(moderationSeconds * 1000)))))
    end
end

local function setTextFileSize(a1, a2) -- Line: 166
    if a2 ~= nil then
        local sizeBytes = a2.sizeBytes

        if sizeBytes ~= nil then
            a1.sizeBytes = tostring((math.round(sizeBytes)))
        end

        local sizeUtf16 = a2.sizeUtf16

        if sizeUtf16 ~= nil then
            a1.sizeUtf16 = tostring((math.round(sizeUtf16)))
        end
    end
end

local function setPickedImageDetails(a1, a2) -- Line: 173
    if a2 == nil then
        return
    end

    local sizeBytes = a2.sizeBytes

    if sizeBytes ~= nil then
        a1.sizeBytes = tostring((math.round(sizeBytes)))
    end

    local encoding = a2.encoding

    if encoding == nil then
        return
    end

    local mimeType = encoding.mimeType

    if mimeType ~= nil then
        a1.encodedMimeType = mimeType
    end

    local sizeBytes_2 = encoding.sizeBytes

    if sizeBytes_2 ~= nil then
        a1.encodedSizeBytes = tostring((math.round(sizeBytes_2)))
    end

    local resolution = encoding.resolution

    if resolution ~= nil then
        local X = resolution.X

        if X ~= nil then
            a1.encodedWidth = tostring((math.round(X)))
        end

        local Y = resolution.Y

        if Y ~= nil then
            a1.encodedHeight = tostring((math.round(Y)))
        end
    end

    local quality = encoding.quality

    if quality ~= nil then
        a1.encodeQuality = tostring((math.round(quality)))
    end

    local attempts = encoding.attempts

    if attempts ~= nil then
        a1.encodeAttempts = tostring((math.round(attempts)))
    end

    a1.encodeBudgetUnreachable = tostring(encoding.isBudgetUnreachable)
end

local function createAttachmentTelemetry(a1)
    -- Line: 197
    -- upvalues: sendBuildExperienceEvent (val), u38 (val), getAttachmentEventParameters (val)
    -- upvalues: setPickedImageDetails (val), setPickedImageDurations (val), chatTypes (val), u37 (val)
    -- types: a1: function?
    local clock = a1

    if not clock then
        clock = os.clock
    end

    local u3 = {}
    local u4 = {}

    local function forgetRecord(a1) -- Line: 203; upvalues: u3 (val), u4 (val); types: a1: string
        u3[a1] = nil
        local v1 = table.find(u4, a1)

        if v1 ~= nil then
            table.remove(u4, v1)
        end
    end

    local function keepRecord(a1, a2) -- Line: 211; upvalues: u3 (val), u4 (val); types: a1: string, a2: table
        u3[a1] = nil
        local v1 = table.find(u4, a1)

        if v1 ~= nil then
            table.remove(u4, v1)
        end

        u3[a1] = a2
        table.insert(u4, a1)

        if #u4 > 64 then
            u3[(table.remove(u4, 1))] = nil
        end
    end

    local function getParameters(a1) -- Line: 221; upvalues: u3 (val)
        local v1 = table.clone(a1)
        local attachmentId = a1.attachmentId
        local v2 = if attachmentId == nil then nil else u3[attachmentId]

        if v2 ~= nil then
            for i, j in v2.parameters do
                if v1[i] == nil then
                    v1[i] = j
                end
            end
        end

        return v1
    end

    local function logAdded(a1, a2, a3, a4)
        -- Line: 235
        -- upvalues: clock (val), u3 (val), u4 (val), sendBuildExperienceEvent (upval)
        -- types: a4: boolean
        local v1
        local attachmentId = a2.attachmentId

        if attachmentId ~= nil then
            v1 = {
                attempt = 1,
                parameters = table.clone(a2),
                loadingSince = if not a4 then nil else clock(),
            }
            u3[attachmentId] = nil
            local v2 = table.find(u4, attachmentId)

            if v2 ~= nil then
                table.remove(u4, v2)
            end

            u3[attachmentId] = v1
            table.insert(u4, attachmentId)

            if #u4 > 64 then
                u3[(table.remove(u4, 1))] = nil
            end
        end

        v1 = table.clone(a2)
        v1.surface = a3

        sendBuildExperienceEvent("CHAT_ATTACHMENT_ADDED", a1, v1)
    end

    local function getRecord(a1) -- Line: 249; upvalues: u3 (val)
        local attachmentId = a1.attachmentId

        if attachmentId ~= nil then
            return u3[attachmentId]
        end

        return nil
    end

    local function keepKnownParameters(a1, a2) -- Line: 255; upvalues: u3 (val), u38 (upval)
        local parameters, v1, v2
        local attachmentId = a1.attachmentId

        if (if attachmentId == nil then nil else u3[attachmentId]) == nil then
            return
        end

        local v3 = nil
        local v4 = nil

        for i, j in u38, v3, v4 do
            parameters = v1.parameters
            v2 = a2[j] or v1.parameters[j]
            parameters[j] = v2
        end
    end

    local function getAttemptParameters(a1) -- Line: 266; upvalues: u3 (val)
        local attachmentId = a1.attachmentId
        local v1 = if attachmentId == nil then nil else u3[attachmentId]

        if v1 ~= nil then
            return {attempt = tostring(v1.attempt)}
        end

        return {}
    end

    local function logLoaded(a1, a2, a3)
        -- Line: 271
        -- upvalues: getParameters (val), u3 (val), u38 (upval), sendBuildExperienceEvent (upval)
        local v1, v2
        local v3 = getParameters(a2)
        local v4 = nil
        local v5 = nil

        for i, j in a3, v4, v5 do
            v3[i] = j
        end

        local attachmentId = a2.attachmentId
        local v6 = if attachmentId == nil then nil else u3[attachmentId]

        if v6 ~= nil then
            local parameters, v7, v8
            v4 = u38
            v5 = nil
            local v9 = nil
            v2, v1, v8 = a2, a1, a3

            for k, n in v4, v5, v9 do
                parameters = v6.parameters
                v7 = v8[n] or v6.parameters[n]
                parameters[n] = v7
            end
        else
            v2 = a2
        end

        local attachmentId_2 = v2.attachmentId
        v6 = if attachmentId_2 == nil then nil else u3[attachmentId_2]

        if v6 ~= nil then
            v6.loadingSince = nil
            v6.getLoadingStep = nil
        end

        sendBuildExperienceEvent("CHAT_ATTACHMENT_LOADED", v1, v3)
    end

    local function logLoadFailed(a1, a2, a3, a4, a5)
        -- Line: 287
        -- upvalues: getParameters (val), u3 (val), sendBuildExperienceEvent (upval)
        -- types: a3: string, a4: boolean
        local v1 = getParameters(a2)

        if a5 ~= nil then
            for i, j in a5 do
                v1[i] = j
            end
        end

        v1.error = a3
        v1.retryable = tostring(a4)
        local attachmentId = a2.attachmentId
        local v2 = if attachmentId == nil then nil else u3[attachmentId]

        if v2 ~= nil then
            v2.loadingSince = nil
        end

        sendBuildExperienceEvent("CHAT_ATTACHMENT_LOAD_FAILED", a1, v1)
    end

    return {
        logAdded = logAdded,
        logResourceAdded = function(a1, a2, a3, a4)
            -- Line: 311
            -- upvalues: getAttachmentEventParameters (upval), logAdded (val)
            -- types: a4: userdata?
            local v1 = getAttachmentEventParameters.forResource(a2)

            if a4 ~= nil then
                v1 = getAttachmentEventParameters.withPickedFile(v1, a4)
            end

            logAdded(a1, v1, a3 or "other", a4 ~= nil)
        end,
        logImageAdded = function(a1, a2, a3, a4)
            -- Line: 323
            -- upvalues: getAttachmentEventParameters (upval), logAdded (val)
            -- types: a4: userdata?
            local v1 = getAttachmentEventParameters.forImage(a2)

            if a4 ~= nil then
                v1 = getAttachmentEventParameters.withPickedFile(v1, a4)
            end

            logAdded(a1, v1, a3 or "other", true)
        end,
        logRemoved = function(a1, a2, a3)
            -- Line: 330
            -- upvalues: getParameters (val), u3 (val), clock (val), u4 (val), sendBuildExperienceEvent (upval)
            local v1 = getParameters(a2)

            if a3 ~= nil then
                v1.state = a3
            end

            local attachmentId = a2.attachmentId
            local v2 = if attachmentId == nil then nil else u3[attachmentId]
            local loadingSince = if v2 == nil then nil else v2.loadingSince

            if a3 == "Loading" and loadingSince ~= nil then
                v1.loadingMs = tostring((math.max(0, (math.round(((clock()) - loadingSince) * 1000)))))
            end

            local getLoadingStep = if v2 == nil then nil else v2.getLoadingStep
            local v3 = if a3 ~= "Loading" then
                nil
            else
                if getLoadingStep == nil then nil else getLoadingStep()

            if v3 ~= nil then
                v1.step = v3
            end

            if attachmentId ~= nil then
                u3[attachmentId] = nil
                local v4 = table.find(u4, attachmentId)

                if v4 ~= nil then
                    table.remove(u4, v4)
                end
            end

            sendBuildExperienceEvent("CHAT_ATTACHMENT_REMOVED", a1, v1)
        end,
        logRetryClick = function(a1, a2)
            -- Line: 351
            -- upvalues: u3 (val), clock (val), sendBuildExperienceEvent (upval), getParameters (val)
            local attachmentId = a2.attachmentId
            local v1 = if attachmentId == nil then nil else u3[attachmentId]

            if v1 ~= nil then
                v1.loadingSince = clock()
                v1.attempt = v1.attempt + 1
            end

            sendBuildExperienceEvent("CHAT_ATTACHMENT_RETRY_CLICK", a1, (getParameters(a2)))
        end,
        logPickedImageUpdate = function(a1, a2, a3)
            -- Line: 359
            -- upvalues: getAttachmentEventParameters (upval), setPickedImageDetails (upval), u3 (val), u38 (upval)
            -- upvalues: setPickedImageDurations (upval), logLoaded (val), logLoadFailed (val), chatTypes (upval)
            -- types: a2: string
            local v1, v2, v3, v4
            local v5 = {id = a2}
            local v6 = getAttachmentEventParameters.forImage(v5)

            if a3.status == "Loaded" then
                local parameters
                v5 = {}

                setPickedImageDetails(v5, a3.details)

                local attachmentId = v6.attachmentId

                if (if attachmentId == nil then nil else u3[attachmentId]) == nil then
                    return
                end

                v3 = nil
                v4 = nil

                for k, n in u38, v3, v4 do
                    parameters = v2.parameters
                    v1 = v5[n] or v2.parameters[n]
                    parameters[n] = v1
                end

                return
            end

            if a3.status == "Approved" then
                v5 = {assetId = a3.assetId, attempt = tostring(a3.attempt)}
                setPickedImageDetails(v5, a3.details)
                setPickedImageDurations(v5, a3.durations)
                logLoaded(a1, v6, v5)

                return
            end

            if a3.status == "Failed" then
                local v7, v8
                v5 = {assetId = a3.assetId}
                v5.attempt = tostring(a3.attempt)

                setPickedImageDurations(v5, a3.durations)
                setPickedImageDetails(v5, a3.details)

                local attachmentId_2 = v6.attachmentId
                v2 = if attachmentId_2 == nil then nil else u3[attachmentId_2]

                if v2 ~= nil then
                    local parameters_2
                    local v9 = u38
                    v3 = nil
                    v4 = nil
                    v7, v8 = a1, a3

                    for i, j in v9, v3, v4 do
                        parameters_2 = v2.parameters
                        v1 = v5[j] or v2.parameters[j]
                        parameters_2[j] = v1
                    end
                else
                    v7, v8 = a1, a3
                end

                logLoadFailed(v7, v6, v8.error, chatTypes.isRetryablePickedImageError(v8.error), v5)
            end
        end,
        watchPickedImageUpload = function(a1, a2)
            -- Line: 391
            -- upvalues: getAttachmentEventParameters (upval), u3 (val)
            -- types: a1: string, a2: function
            local attachmentId = getAttachmentEventParameters.forImage({id = a1}).attachmentId
            local v1 = if attachmentId == nil then nil else u3[attachmentId]

            if v1 ~= nil then
                v1.getLoadingStep = a2
            end
        end,
        logTextFileSettled = function(a1, a2, a3, a4)
            -- Line: 397
            -- upvalues: getAttachmentEventParameters (upval), logLoaded (val), u3 (val), u38 (upval)
            -- upvalues: logLoadFailed (val)
            -- types: a4: number?
            local v1
            local v2 = getAttachmentEventParameters.forResource(a2)
            local loadError = if a2.type ~= "resource" then nil else a2.loadError
            local v3 = {attempt = "1"}

            if a4 ~= nil then
                v3.loadMs = tostring((math.max(0, (math.round(a4 * 1000)))))
            end

            if a3 ~= nil then
                local sizeBytes = a3.sizeBytes

                if sizeBytes ~= nil then
                    v3.sizeBytes = tostring((math.round(sizeBytes)))
                end

                local sizeUtf16 = a3.sizeUtf16

                if sizeUtf16 ~= nil then
                    v3.sizeUtf16 = tostring((math.round(sizeUtf16)))
                end
            end

            if loadError == nil then
                logLoaded(a1, v2, v3)
                return
            end

            local attachmentId = v2.attachmentId
            local v4 = if attachmentId == nil then nil else u3[attachmentId]

            if v4 ~= nil then
                local parameters, v5
                local v6 = nil
                local v7 = nil
                v1 = a1

                for i, j in u38, v6, v7 do
                    parameters = v4.parameters
                    v5 = v3[j] or v4.parameters[j]
                    parameters[j] = v5
                end
            else
                v1 = a1
            end

            logLoadFailed(v1, v2, loadError, false, v3)
        end,
        logSent = function(a1, a2)
            -- Line: 418
            -- upvalues: sendBuildExperienceEvent (upval), getParameters (val), getAttachmentEventParameters (upval)
            local images = a2.images or {}
            local resourceAttachments = a2.resourceAttachments or {}

            for i, j in images do
                sendBuildExperienceEvent("CHAT_ATTACHMENT_SENT", a1, (getParameters(getAttachmentEventParameters.forImage(j))))
            end

            for k, n in resourceAttachments do
                sendBuildExperienceEvent("CHAT_ATTACHMENT_SENT", a1, (getParameters(getAttachmentEventParameters.forResource(n))))
            end
        end,
        logPreviewOpen = function(a1, a2, a3)
            -- Line: 436
            -- upvalues: getParameters (val), u37 (upval), sendBuildExperienceEvent (upval)
            -- types: a3: string
            local v1 = {}

            if a3 ~= "Composer" then
                local v2 = true

                if a2.kind ~= "Photo" then
                    v2 = a2.kind == "Capture"
                end

                local v3 = nil
                local v4 = nil

                for i, j in a2, v3, v4 do
                    if not u37[i] then
                        if not v2 or i ~= "attachmentId" then
                            v1[i] = j
                        end
                    end
                end
            else
                v1 = getParameters(a2)
            end

            v1.previewFrom = a3
            sendBuildExperienceEvent("CHAT_ATTACHMENT_PREVIEW_OPEN", a1, v1)
        end,
        logPasteDetected = function(a1, a2, a3, a4, a5)
            -- Line: 451
            -- upvalues: sendBuildExperienceEvent (upval)
            -- types: a2: number, a4: boolean
            sendBuildExperienceEvent(
                "CHAT_PASTE_DETECTED",
                a1,
                {
                    surface = a5 or "other",
                    characterCount = tostring(a2),
                    outcome = a3,
                    atMaxAttachments = tostring(a4),
                }
            )
        end,
        logCaptureUploaded = function(a1, a2, a3, a4, a5)
            -- Line: 465
            -- upvalues: getAttachmentEventParameters (upval), getAttemptParameters (val), logLoaded (val)
            -- types: a2: table, a4: string, a5: number
            local v1
            local v2 = a2
            local v3 = nil

            for i, j in v2, v3 do
                if j.capture == a3 then
                    if j == nil then
                        return
                    end

                    v2 = getAttachmentEventParameters.forImage(v1)
                    v3 = getAttemptParameters(v2)

                    if a5 ~= nil then
                        v3.uploadMs = tostring((math.max(0, (math.round(a5 * 1000)))))
                    end

                    v3.assetId = a4
                    logLoaded(a1, v2, v3)

                    return
                end
            end

            if true then
                return
            end

            v2 = getAttachmentEventParameters.forImage(v1)
            v3 = getAttemptParameters(v2)

            if a5 ~= nil then
                v3.uploadMs = tostring((math.max(0, (math.round(a5 * 1000)))))
            end

            v3.assetId = a4
            logLoaded(a1, v2, v3)
        end,
        logCaptureUploadFailed = function(a1, a2, a3, a4, a5)
            -- Line: 483
            -- upvalues: getAttachmentEventParameters (upval), getAttemptParameters (val), logLoadFailed (val)
            -- types: a2: table, a5: number
            local v1
            local v2 = a2
            local v3 = nil

            for i, j in v2, v3 do
                if j.capture == a3 then
                    if j == nil then
                        return
                    end

                    v2 = getAttachmentEventParameters.forImage(v1)
                    v3 = getAttemptParameters(v2)

                    if a5 ~= nil then
                        v3.uploadMs = tostring((math.max(0, (math.round(a5 * 1000)))))
                    end

                    logLoadFailed(a1, v2, if a4 ~= "Upload timed out" then "UploadFailed" else "UploadTimedOut", true, v3)

                    return
                end
            end

            if true then
                return
            end

            v2 = getAttachmentEventParameters.forImage(v1)
            v3 = getAttemptParameters(v2)

            if a5 ~= nil then
                v3.uploadMs = tostring((math.max(0, (math.round(a5 * 1000)))))
            end

            logLoadFailed(a1, v2, if a4 ~= "Upload timed out" then "UploadFailed" else "UploadTimedOut", true, v3)
        end,
    }
end

local u51 = nil

return {
    create = createAttachmentTelemetry,
    get = function() -- Line: 512; upvalues: u51 (ref), createAttachmentTelemetry (val)
        local v1 = u51

        if v1 ~= nil then
            return v1
        end

        local v2 = createAttachmentTelemetry()
        u51 = v2

        return v2
    end,
}