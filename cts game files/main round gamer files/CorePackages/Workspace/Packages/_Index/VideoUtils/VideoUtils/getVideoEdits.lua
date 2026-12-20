-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.getVideoEdits
-- Decompile time: 8.81 ms

local function isTime(a1) -- Line: 11
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 >= 0 then
            v1 = a1 < (1 / 0)
        end
    end

    return v1
end

local function isUnset(a1) -- Line: 16
    local v1 = true

    if a1 ~= nil then
        v1 = true

        if a1 ~= "" then
            v1 = a1 == 0
        end
    end

    return v1
end

return {
    getVideoEdits = function(a1) -- Line: 21; types: a1: table
        local musicAssetId, musicAssetId_2, musicStartTime, musicStartTime_2, v1, v2
        local v3 = nil
        local trimStartTime = a1.trimStartTime
        local v4 = true

        if trimStartTime ~= nil then
            v4 = true

            if trimStartTime ~= "" then
                v4 = trimStartTime == 0
            end
        end

        if v4 then
            local trimEndTime = a1.trimEndTime
            v4 = true

            if trimEndTime ~= nil then
                v4 = true

                if trimEndTime ~= "" then
                    v4 = trimEndTime == 0
                end
            end

            if v4 then
                v4 = nil
                musicAssetId = a1.musicAssetId
                v1 = true

                if musicAssetId ~= nil then
                    v1 = true

                    if musicAssetId ~= "" then
                        v1 = musicAssetId == 0
                    end
                end

                if v1 then
                    musicStartTime = a1.musicStartTime
                    v1 = true

                    if musicStartTime ~= nil then
                        v1 = true

                        if musicStartTime ~= "" then
                            v1 = musicStartTime == 0
                        end
                    end

                    if v1 then
                        return if v3 ~= nil then
                            {trim = v3, music = v4}
                        else
                            if v4 == nil then nil else {trim = v3, music = v4}, true
                    end
                end

                musicAssetId_2 = a1.musicAssetId
                musicStartTime_2 = if a1.musicStartTime ~= nil then a1.musicStartTime else 0

                if type(musicAssetId_2) == "string" and string.match(musicAssetId_2, "^%d+$") ~= nil then
                    v2 = tonumber(musicAssetId_2) or 0

                    if not (v2 <= 0) and (tonumber(musicAssetId_2) or 0) ~= (1 / 0) then
                        v2 = false

                        if type(musicStartTime_2) == "number" then
                            v2 = false

                            if musicStartTime_2 >= 0 then
                                v2 = musicStartTime_2 < (1 / 0)
                            end
                        end

                        if v2 then
                            v4 = {assetId = musicAssetId_2, startTime = musicStartTime_2}
                            return if v3 ~= nil then
                                {trim = v3, music = v4}
                            else
                                if v4 == nil then nil else {trim = v3, music = v4}, true
                        end
                    end
                end

                return nil, false
            end
        end

        local trimStartTime_2 = a1.trimStartTime
        v4 = false

        if type(trimStartTime_2) == "number" then
            v4 = false

            if trimStartTime_2 >= 0 then
                v4 = trimStartTime_2 < (1 / 0)
            end
        end

        if v4 then
            local trimEndTime_2 = a1.trimEndTime
            v4 = false

            if type(trimEndTime_2) == "number" then
                v4 = false

                if trimEndTime_2 >= 0 then
                    v4 = trimEndTime_2 < (1 / 0)
                end
            end

            if v4 then
                local trimStartTime_3 = a1.trimStartTime
                local trimEndTime_3 = a1.trimEndTime

                if trimEndTime_3 <= trimStartTime_3 then
                    return nil, false
                end

                v3 = {startTime = trimStartTime_3, endTime = trimEndTime_3}
                v4 = nil
                musicAssetId = a1.musicAssetId
                v1 = true

                if musicAssetId ~= nil then
                    v1 = true

                    if musicAssetId ~= "" then
                        v1 = musicAssetId == 0
                    end
                end

                if v1 then
                    musicStartTime = a1.musicStartTime
                    v1 = true

                    if musicStartTime ~= nil then
                        v1 = true

                        if musicStartTime ~= "" then
                            v1 = musicStartTime == 0
                        end
                    end

                    if v1 then
                        return if v3 ~= nil then
                            {trim = v3, music = v4}
                        else
                            if v4 == nil then nil else {trim = v3, music = v4}, true
                    end
                end

                musicAssetId_2 = a1.musicAssetId
                musicStartTime_2 = if a1.musicStartTime ~= nil then a1.musicStartTime else 0

                if type(musicAssetId_2) == "string" and string.match(musicAssetId_2, "^%d+$") ~= nil then
                    v2 = tonumber(musicAssetId_2) or 0

                    if not (v2 <= 0) and (tonumber(musicAssetId_2) or 0) ~= (1 / 0) then
                        v2 = false

                        if type(musicStartTime_2) == "number" then
                            v2 = false

                            if musicStartTime_2 >= 0 then
                                v2 = musicStartTime_2 < (1 / 0)
                            end
                        end

                        if v2 then
                            v4 = {assetId = musicAssetId_2, startTime = musicStartTime_2}
                            return if v3 ~= nil then
                                {trim = v3, music = v4}
                            else
                                if v4 == nil then nil else {trim = v3, music = v4}, true
                        end
                    end
                end

                return nil, false
            end
        end

        return nil, false
    end,
    getPlaybackRange = function(a1, a2) -- Line: 54; types: a1: number, a2: table?
        local v1 = if not a2 then 0 else math.min(a2.startTime, a1)

        if a2 then
            return v1, (math.min(a2.endTime, a1))
        end

        return v1, a1
    end,
}