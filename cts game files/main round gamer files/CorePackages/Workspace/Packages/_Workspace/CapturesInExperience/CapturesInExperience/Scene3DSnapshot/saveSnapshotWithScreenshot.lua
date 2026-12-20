-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Scene3DSnapshot.saveSnapshotWithScreenshot
-- Decompile time: 11.09 ms

local Parent = script.Parent.Parent
require(script.Parent.captureSnapshotTree)

local CaptureType = require(Parent.Enums.CaptureType)
local FIntCapturesInExpScene3DSnapshotSaveTimeoutSeconds = require(Parent.Flags.FIntCapturesInExpScene3DSnapshotSaveTimeoutSeconds)
local getCaptureObject = require(Parent.Utils.getCaptureObject)
local storeFaceExpressions = require(script.Parent.storeFaceExpressions).storeFaceExpressions
local TriggerSourceType = require(Parent.Enums.TriggerSourceType)

require(Parent.Types)

local CaptureService = require(Parent.Services.CaptureService)
local u37 = {}
local u38 = nil

local function stopListeningIfIdle() -- Line: 56; upvalues: u37 (val), u38 (ref)
    if next(u37) == nil and u38 ~= nil then
        u38:Disconnect()

        u38 = nil
    end
end

local function isScreenshotSave(a1, a2) -- Line: 63; upvalues: CaptureType (val)
    if a2 ~= nil then
        return a2.CaptureType == Enum.CaptureType.Screenshot
    end

    return a1.type == CaptureType.Screenshot
end

local function getSaveCaptureId(a1) -- Line: 72
    if typeof(a1) ~= "table" then
        return nil
    end

    local captureId = a1.captureId

    if typeof(captureId) == "number" then
        return captureId
    end

    return nil
end

local function onCaptureSaved(a1, a2)
    -- Line: 80
    -- upvalues: TriggerSourceType (val), u37 (val), getCaptureObject (val), CaptureType (val), u38 (ref)
    local v1

    if a2 ~= TriggerSourceType.UserSave then
        return
    end

    if typeof(a1) == "table" then
        local captureId = a1.captureId
        v1 = if typeof(captureId) ~= "number" then nil else captureId
    else
        v1 = nil
    end

    if v1 == nil then
        return
    end

    local v2 = u37[v1]

    if v2 == nil then
        return
    end

    local v3 = getCaptureObject(a1)

    if not (if v3 == nil then
        a1.type == CaptureType.Screenshot
    else
        v3.CaptureType == Enum.CaptureType.Screenshot) then
        return
    end

    u37[v1] = nil

    if next(u37) == nil and u38 ~= nil then
        u38:Disconnect()

        u38 = nil
    end

    v2(v3)
end

local function waitForScreenshot(a1, a2)
    -- Line: 102
    -- upvalues: u37 (val), u38 (ref), CaptureService (val), onCaptureSaved (val)
    -- types: a1: number, a2: function
    u37[a1] = a2

    if u38 == nil then
        u38 = CaptureService.CaptureSavedInternal:Connect(onCaptureSaved)
    end
end

local function stopWaitingForScreenshot(a1, a2)
    -- Line: 110
    -- upvalues: u37 (val), u38 (ref)
    -- types: a1: number, a2: function
    if u37[a1] ~= a2 then
        return false
    end

    u37[a1] = nil

    if next(u37) == nil and u38 ~= nil then
        u38:Disconnect()

        u38 = nil
    end

    return true
end

local function destroyRoots(a1) -- Line: 119
    for i, j in a1:GetRoots() do
        j:Destroy()
    end
end

local function attachToScreenshot(a1, a2) -- Line: 125; upvalues: storeFaceExpressions (val), CaptureService (val)
    local success, err = pcall(function()
        -- Line: 126
        -- upvalues: a1 (val), storeFaceExpressions (upval), CaptureService (upval), a2 (val)
        for i, j in a1:GetRoots() do
            storeFaceExpressions(j)
        end

        CaptureService:AttachSnapshotAsync(
            a2,
            a1,
            {}
        )
    end)

    if not success then
        warn("AttachSnapshotAsync failed with error:", err)
    end

    for i, j in a1:GetRoots() do
        j:Destroy()
    end
end

return {
    listen = function(a1)
        -- Line: 139
        -- upvalues: attachToScreenshot (val), u37 (val), u38 (ref), CaptureService (val), onCaptureSaved (val)
        -- upvalues: FIntCapturesInExpScene3DSnapshotSaveTimeoutSeconds (val)
        -- types: a1: number
        local u1 = false
        local u2 = nil
        local u3 = false
        local u4 = nil

        local function saveWhenReady()
            -- Line: 145
            -- upvalues: u4 (ref), u1 (ref), u3 (ref), u2 (ref), attachToScreenshot (upval)
            local v1 = u4

            if u1 and u3 and v1 ~= nil then
                u4 = nil
                local v2 = u2

                if v2 ~= nil then
                    task.spawn(attachToScreenshot, v1, v2)
                    return
                end

                for i, j in v1:GetRoots() do
                    j:Destroy()
                end
            end
        end

        local function settleScreenshot(a1)
            -- Line: 159
            -- upvalues: u1 (ref), u2 (ref), u4 (ref), u3 (ref), attachToScreenshot (upval)
            if u1 then
                return
            end

            u1 = true
            local v1 = u4

            if u1 and u3 then
                if v1 == nil then
                    return
                end

                u4 = nil
                local v2 = a1

                if v2 == nil then
                    for i, j in v1:GetRoots() do
                        j:Destroy()
                    end

                    return
                end

                task.spawn(attachToScreenshot, v1, v2)
            end
        end

        u37[a1] = settleScreenshot

        if u38 == nil then
            u38 = CaptureService.CaptureSavedInternal:Connect(onCaptureSaved)
        end

        task.delay(
            FIntCapturesInExpScene3DSnapshotSaveTimeoutSeconds,
            function()
                -- Line: 170
                -- upvalues: a1 (val), settleScreenshot (val), u37 (upval), u38 (upval), u4 (ref), u3 (ref)
                -- upvalues: FIntCapturesInExpScene3DSnapshotSaveTimeoutSeconds (upval), u1 (ref), u2 (ref)
                -- upvalues: attachToScreenshot (upval)
                local v1

                if u37[a1] == settleScreenshot then
                    u37[a1] = nil

                    if next(u37) == nil and u38 ~= nil then
                        u38:Disconnect()

                        u38 = nil
                    end

                    v1 = true
                else
                    v1 = false
                end

                if v1 then
                    if u4 ~= nil or not u3 then
                        local v2 = FIntCapturesInExpScene3DSnapshotSaveTimeoutSeconds
                        warn((("Screenshot was not saved within %*s; dropping its 3D snapshot"):format(v2)))
                    end

                    if u1 then
                        return
                    end

                    u1 = true
                    u2 = nil
                    v1 = u4

                    if u1 and u3 then
                        if v1 == nil then
                            return
                        end

                        u4 = nil
                        local v3 = u2

                        if v3 == nil then
                            for i, j in v1:GetRoots() do
                                j:Destroy()
                            end

                            return
                        end

                        task.spawn(attachToScreenshot, v1, v3)
                    end
                end
            end
        )

        return {
            attach = function(a1_2)
                -- Line: 180
                -- upvalues: u3 (ref), a1 (val), settleScreenshot (val), u37 (upval), u38 (upval), u4 (ref), u1 (ref)
                -- upvalues: u2 (ref), attachToScreenshot (upval)
                if u3 then
                    return
                end

                u3 = true

                if a1_2 == nil then
                    if u37[a1] ~= settleScreenshot then
                        return
                    end

                    u37[a1] = nil

                    if next(u37) == nil and u38 ~= nil then
                        u38:Disconnect()

                        u38 = nil
                    end

                    return
                end

                local v1 = a1_2

                if u1 and u3 then
                    if v1 == nil then
                        return
                    end

                    u4 = nil
                    local v2 = u2

                    if v2 == nil then
                        for i, j in v1:GetRoots() do
                            j:Destroy()
                        end

                        return
                    end

                    task.spawn(attachToScreenshot, v1, v2)
                end
            end,
        }
    end,
    SCREENSHOT_SAVE_TIMEOUT_SECONDS = FIntCapturesInExpScene3DSnapshotSaveTimeoutSeconds,
}