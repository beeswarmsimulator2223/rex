-- Script path: game:GetService("CoreGui").RobloxGui.Modules.FacialAnimationStreaming.CameraPerformanceToast
-- Decompile time: 1.53 ms

return {
    LOCAL_STORAGE_KEY = "CameraPerformanceUXUnixTimestamp",
    new = function(a1) -- Line: 29; types: a1: table
        local attemptToShow
        local now = a1.now

        if not now then
            now = os.time
        end

        local delay = a1.delay

        if not delay then
            delay = task.delay
        end

        local AppStorageService = a1.AppStorageService

        function attemptToShow(a1_2)
            -- Line: 34
            -- upvalues: a1 (val), now (val), delay (val), attemptToShow (val), AppStorageService (val)
            if a1.ixpEnabled() then
                local success, err = pcall(function() -- Line: 37; upvalues: a1 (upval)
                    return a1.IXPServiceWrapper:GetLayerData((a1.ixpLayerName()))
                end)

                if not success or not err or not err.UXForCameraPerformanceEnabled then
                    return
                end
            end

            local v1 = now() - a1.sessionStartUnixTime

            if not a1_2 and v1 < a1.sessionDelaySec then
                delay(
                    a1.sessionDelaySec - v1,
                    function() -- Line: 58; upvalues: attemptToShow (upval)
                        attemptToShow(true)
                    end
                )
                return
            end

            local success_2, err_2 = pcall(function() -- Line: 66; upvalues: AppStorageService (upval)
                return AppStorageService:GetItem("CameraPerformanceUXUnixTimestamp")
            end)

            if not success_2 then
                return
            end

            local u31 = tonumber(err_2)

            if now() - u31 < a1.deviceDelaySec then
                return
            end

            pcall(function() -- Line: 78; upvalues: AppStorageService (upval), u31 (ref), a1 (upval)
                AppStorageService:SetItem("CameraPerformanceUXUnixTimestamp", (tostring(u31)))
                AppStorageService:Flush()
                a1.TrackerMenu:showPrompt(a1.TrackerPromptType.LODCameraRecommendDisable)

                a1.AnalyticsService:SendEventDeferred(
                    "client",
                    "avatarChat",
                    "UXForCameraPerformanceShown",
                    {
                        userId = a1.getLocalUserId(),
                        pid = tostring((a1.getPlaceId())),
                    }
                )
            end)
        end

        return {
            attemptToShow = function() -- Line: 93; upvalues: attemptToShow (val)
                attemptToShow(false)
            end,
        }
    end,
}