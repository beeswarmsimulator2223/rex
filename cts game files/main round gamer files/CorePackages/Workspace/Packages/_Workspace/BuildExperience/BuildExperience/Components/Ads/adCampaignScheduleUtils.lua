-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Ads.adCampaignScheduleUtils
-- Decompile time: 3.50 ms

return {
    MS_PER_DAY = 86400000,
    toStartMs = function(a1) -- Line: 34; types: a1: string?
        if type(a1) ~= "string" then
            return 0
        end

        local success, err = pcall(DateTime.fromIsoDate, a1)

        if success and err ~= nil then
            return err.UnixTimestampMillis
        end

        return 0
    end,
    campaignEndMs = function(a1, a2) -- Line: 46; types: a1: number, a2: number
        return a1 + math.max(0, a2 - 1) * 86400000
    end,
    campaignEndExclusiveMs = function(a1, a2) -- Line: 51; types: a1: number, a2: number
        return a1 + math.max(0, a2) * 86400000
    end,
    hasActiveCampaign = function(a1, a2, a3) -- Line: 72; types: a1: table?, a2: number?, a3: number
        if a1 ~= nil and a2 ~= nil and a2 ~= 0 then
            local UnixTimestampMillis, err, startTime, success, v1, v2
            local v3 = tostring(a2)
            local v4 = nil
            local v5 = nil

            for i, j in a1, v4, v5 do
                if j.targetUniverseId == v3 then
                    v2 = true

                    if j.status ~= "CANCELLED" then
                        v2 = j.deliveryStatus == "REJECTED"
                    end

                    if not v2 then
                        if j.deliveryStatus == "IN_REVIEW" then
                            return true
                        end

                        if j.status ~= "PAUSED" then
                            startTime = j.schedule.startTime

                            if type(startTime) == "string" then
                                success, err = pcall(DateTime.fromIsoDate, startTime)
                                UnixTimestampMillis = if not success then
                                    0
                                else
                                    if err ~= nil then err.UnixTimestampMillis else 0
                            else
                                UnixTimestampMillis = 0
                            end

                            v1 = false

                            if UnixTimestampMillis > 0 then
                                v1 = 0 < j.schedule.durationInDays
                            end

                            if j.deliveryStatus == "SERVING" and not v1 then
                                return true
                            end

                            if a3
                                < UnixTimestampMillis
                                    + math.max(0, j.schedule.durationInDays) * 86400000 then
                                return true
                            end
                        end
                    end
                end
            end

            return false
        end

        return false
    end,
}