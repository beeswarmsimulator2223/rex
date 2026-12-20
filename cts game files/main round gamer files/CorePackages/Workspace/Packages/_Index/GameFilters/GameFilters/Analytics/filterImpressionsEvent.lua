-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Analytics.filterImpressionsEvent
-- Decompile time: 1.20 ms

local Parent = script:FindFirstAncestor("GameFilters").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local mutedError = require(Parent.Loggers).mutedError
local t = require(Parent.t)
local u40 = {
    [AppPage.Games] = t.strictInterface({
        absPositions = t.string,
        filterIds = t.string,
        selectedOptionIds = t.string,
        selectedOptionContextTags = if not (require(Parent.SharedFlags)).FFlagLuaAppChartsFilterOptionTextTag then
            nil
        else
            t.optional(t.string),
        gameSetTypeId = t.string,
        gameSetTargetId = t.optional(t.number),
        sortPos = t.number,
    }),
}

return function(a1, a2, a3) -- Line: 27; upvalues: u40 (val), mutedError (val)
    local v1 = u40[a2]

    if not v1 then
        mutedError(string.format("Missing interface for eventContext %s to type check filterImpressions event parameters", a2))
    else
        local v2, v3 = v1(a3)

        if not v2 then
            mutedError(v3)
        end
    end

    a1:sendEventDeferred(a2, "filterImpressions", a3)
end