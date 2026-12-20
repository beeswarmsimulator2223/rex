-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.Rows.CommentRow.commentTimestamp
-- Decompile time: 5.18 ms

local function getAgeMilliseconds(a1, a2) -- Line: 22; types: a1: number, a2: number
    return (math.max(a2 - a1, 0))
end

local function getNextBucketBoundary(a1, a2, a3, a4)
    -- Line: 55
    -- types: a1: number, a2: number, a3: number, a4: number
    return a1 + math.min(((math.floor(a2 / a3)) + 1) * a3, a4)
end

return {
    parseTimestamp = function(a1) -- Line: 9; types: a1: string
        if a1 == "" then
            return nil
        end

        local success, err = pcall(DateTime.fromIsoDate, a1)

        if success and err ~= nil then
            return err.UnixTimestampMillis
        end

        return nil
    end,
    getRelativeAge = function(a1, a2) -- Line: 33; types: a1: number?, a2: number
        if a1 == nil then
            return nil
        end

        local v1 = math.max(a2 - a1, 0)

        if v1 < 60000 then
            return {unit = "now", count = 0}
        end

        if v1 < 3600000 then
            return {unit = "minutes", count = math.floor(v1 / 60000)}
        end

        if v1 < 86400000 then
            return {unit = "hours", count = math.floor(v1 / 3600000)}
        end

        if v1 < 604800000 then
            return {unit = "days", count = math.floor(v1 / 86400000)}
        end

        if v1 < 2592000000 then
            return {unit = "weeks", count = math.floor(v1 / 604800000)}
        end

        if v1 < 31536000000 then
            return {unit = "months", count = math.floor(v1 / 2592000000)}
        end

        return {unit = "years", count = math.floor(v1 / 31536000000)}
    end,
    getNextChangeTimestamp = function(a1, a2) -- Line: 65; types: a1: number?, a2: number
        if a1 == nil then
            return nil
        end

        local v1 = math.max(a2 - a1, 0)

        if v1 < 60000 then
            return a1 + 60000
        end

        if v1 < 3600000 then
            return a1 + math.min(((math.floor(v1 / 60000)) + 1) * 60000, 3600000)
        end

        if v1 < 86400000 then
            return a1 + math.min(((math.floor(v1 / 3600000)) + 1) * 3600000, 86400000)
        end

        if v1 < 604800000 then
            return a1 + math.min(((math.floor(v1 / 86400000)) + 1) * 86400000, 604800000)
        end

        if v1 < 2592000000 then
            return a1 + math.min(((math.floor(v1 / 604800000)) + 1) * 604800000, 2592000000)
        end

        if v1 < 31536000000 then
            return a1
                + math.min(((math.floor(v1 / 2592000000)) + 1) * 2592000000, 31536000000)
        end

        return a1 + math.min(((math.floor(v1 / 31536000000)) + 1) * 31536000000, (1 / 0))
    end,
}