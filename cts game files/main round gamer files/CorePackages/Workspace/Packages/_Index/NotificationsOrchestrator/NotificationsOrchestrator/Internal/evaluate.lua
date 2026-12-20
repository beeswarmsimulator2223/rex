-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.NotificationsOrchestrator.NotificationsOrchestrator.Internal.evaluate
-- Decompile time: 1.97 ms

local NotificationsOrchestrator = script:FindFirstAncestor("NotificationsOrchestrator")
require(NotificationsOrchestrator.Types)

local function countWithin(a1, a2, a3) -- Line: 18; types: a1: table, a2: number, a3: number
    local v1 = a2 - a3
    local v2 = 0

    for i, j in a1 do
        if v1 <= j then
            v2 = v2 + 1
        end
    end

    return v2
end

return function(a1, a2, a3, a4) -- Line: 29; types: a3: function, a4: number
    local count

    if a1 == nil then
        return true
    end

    local v1 = a1.cooldownSeconds ~= nil
    local v2 = a1.maxImpressions ~= nil

    if not v1 and not v2 then
        return true
    end

    local v3 = a3()
    local cooldownSeconds = a1.cooldownSeconds

    if cooldownSeconds ~= nil
        and 0 < v3.lastShownAt
        and a4 - v3.lastShownAt < cooldownSeconds then
        return false
    end

    if a1.maxImpressions == nil then
        return true
    end

    if typeof(a2) ~= "table" or a2.kind ~= "rolling" then
        count = v3.count
    else
        local shownAt = v3.shownAt
        local v4 = a4 - a2.seconds
        count = 0

        for i, j in shownAt do
            if v4 <= j then
                count = count + 1
            end
        end
    end

    return count < a1.maxImpressions
end