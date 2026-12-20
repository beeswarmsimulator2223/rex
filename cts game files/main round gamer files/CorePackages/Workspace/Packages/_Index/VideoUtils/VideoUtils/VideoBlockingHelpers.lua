-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.VideoBlockingHelpers
-- Decompile time: 0.65 ms

return {
    VideoBlockingTelemetryConfig = {
        eventName = "EdpVideoPreviewBlockingStatus",
        description = "Telemetry about whether or not the video is blocked by manufacturer/device/max memory",
        backends = {"Points", "EventIngest"},
        lastUpdated = {26, 3, 25},
        throttlingPercentage = game:DefineFastInt("VideoBlockingTelemetryThrottleHundredthsPercent", 10000),
    },
    isInPipeDenyList = function(a1, a2) -- Line: 15; types: a1: string?, a2: string?
        if a1 and a2 and a2 ~= "" then
            for i in a2:gmatch("([^|]+)") do
                if typeof(i) == "string" and (string.lower(i)) == string.lower(a1) then
                    return true
                end
            end

            return false
        end

        return false
    end,
}