-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UnifiedLogging.UnifiedLogging.calculateRowPositionFields
-- Decompile time: 3.02 ms

local function calculateRowOnPage(a1, a2) -- Line: 1; types: a1: number
    if a2 and typeof(a2) == "number" then
        return a2 + a1 - 1
    end

    return -1
end

return function(a1, a2, a3) -- Line: 15
    if a1
        and typeof(a1) == "number"
        and not (a1 <= 0)
        and a2
        and typeof(a2) == "number"
        and not (a2 <= 0) then
        local v1 = (a1 - 1) % a2 + 1
        local v2 = math.ceil(a1 / a2)

        return {
            positionInRow = v1,
            rowInSort = v2,
            rowOnPage = if not a3 then -1 else if typeof(a3) == "number" then a3 + v2 - 1 else -1,
        }
    end

    return {positionInRow = -1, rowInSort = -1, rowOnPage = -1}
end