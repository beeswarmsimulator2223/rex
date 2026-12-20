-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Analytics.SocialProofText.buildSocialProofTextEventParams
-- Decompile time: 3.01 ms

local function toUserId(a1) -- Line: 35
    local v1 = tonumber(if typeof(a1) ~= "table" then a1 else a1.userId or a1.user_id)

    if v1 then
        return (string.format("%d", v1))
    end

    return nil
end

return function(a1) -- Line: 40; types: a1: table
    local v1, v2

    if a1.universeId == nil then
        return nil
    end

    local v3 = {}

    if typeof(a1.users) == "table" then
        local v4, v5
        v1 = nil
        v2 = nil

        for i, j in a1.users, v1, v2 do
            v5 = tonumber(if typeof(j) ~= "table" then j else j.userId or j.user_id)
            v4 = if not v5 then nil else string.format("%d", v5)

            if v4 then
                table.insert(v3, v4)
            end
        end
    end

    v1 = {
        (table.unpack(v3, 1, (math.min(tonumber(a1.avatarMax) or 2, #v3)))),
    }
    v2 = tonumber(a1.totalConnections) or #v3

    return {
        universeId = tostring(a1.universeId),
        placeId = if a1.placeId == nil then "" else tostring(a1.placeId),
        totalConnections = v2,
        shownUserIds = table.concat(v1, ","),
        shownUserCount = #v1,
        namedUserId = v3[1] or "",
        page = a1.page or "",
    }
end