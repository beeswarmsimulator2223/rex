-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.uploadCaptureAsync
-- Decompile time: 4.41 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local Promise = require(Parent.Promise)
local debug = (require(Parent.DataHydration.CreatorAgentChat)).debug
local CaptureService = game:GetService("CaptureService")
local u19 = {}

return function(a1) -- Line: 20; upvalues: Promise (val), u19 (val), debug (val), CaptureService (val)
    local success, err = pcall(function() -- Line: 21
        return game:GetEngineFeature("CaptureServiceStartUploadCoreScriptBypass")
    end)

    if success and err == true then
        local v1 = u19[a1]

        if v1 then
            return Promise.resolve({assetId = v1})
        end

        debug.log("info", "capture_upload starting")

        return Promise.new(function(a1_2, a2)
            -- Line: 35
            -- upvalues: CaptureService (upval), a1 (val), debug (upval), u19 (upval)
            local err_2, success_2, v1
            local success, err, u6 = pcall(function() -- Line: 36; upvalues: CaptureService (upval), a1 (upval)
                return CaptureService:StartUploadCaptureAsync(a1)
            end)

            if not success then
                debug.log(
                    "warn",
                    "capture_upload start failed",
                    {error = tostring(err)}
                )

                a2((("Failed to start capture upload: %*"):format(err)))

                return
            end

            if err ~= Enum.UploadCaptureResult.Success then
                debug.log(
                    "warn",
                    "capture_upload rejected",
                    {status = tostring(err)}
                )

                a2((("Upload rejected: %*"):format((tostring(err)))))

                return
            end

            for i = 1, 30 do
                task.wait(2)

                success_2, err_2, v1 = pcall(function() -- Line: 55; upvalues: CaptureService (upval), u6 (val)
                    return CaptureService:CheckUploadCaptureStatusAsync(u6)
                end)

                if not success_2 then
                    debug.log(
                        "warn",
                        "capture_upload poll error",
                        {error = tostring(err_2)}
                    )

                    a2((("Upload poll error: %*"):format(err_2)))

                    return
                end

                if err_2 == Enum.UploadCaptureResult.Success then
                    debug.log(
                        "info",
                        "capture_upload succeeded",
                        {assetId = v1}
                    )

                    u19[a1] = v1
                    a1_2({assetId = v1})

                    return
                end

                if err_2 ~= Enum.UploadCaptureResult.UploadPending then
                    debug.log(
                        "warn",
                        "capture_upload failed",
                        {status = tostring(err_2)}
                    )

                    a2((("Upload failed: %*"):format((tostring(err_2)))))

                    return
                end
            end

            a2("Upload timed out")
        end)
    end

    return Promise.reject("Capture upload is not supported on this platform")
end