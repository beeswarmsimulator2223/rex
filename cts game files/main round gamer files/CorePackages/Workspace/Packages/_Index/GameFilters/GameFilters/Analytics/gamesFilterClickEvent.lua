-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameFilters.GameFilters.Analytics.gamesFilterClickEvent
-- Decompile time: 1.68 ms

local Parent = script:FindFirstAncestor("GameFilters").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local mutedError = require(Parent.Loggers).mutedError
local t = require(Parent.t)
local FFlagLuaAppChartsFilterOptionTextTag = require(Parent.SharedFlags).FFlagLuaAppChartsFilterOptionTextTag
local u55 = {
    [AppPage.Games] = t.strictInterface({
        buttonName = t.string,
        filterId = t.string,
        selectedOptionId = t.string,
        previousOptionId = t.optional(t.string),
        selectedOptionContextTag = if not FFlagLuaAppChartsFilterOptionTextTag then nil else t.optional(t.string),
        previousOptionContextTag = if not FFlagLuaAppChartsFilterOptionTextTag then nil else t.optional(t.string),
        gameSetTypeId = t.string,
        gameSetTargetId = t.optional(t.number),
        sortPos = t.number,
        isActive = t.optional(t.boolean),
    }),
}

return function(a1, a2, a3) -- Line: 30; upvalues: u55 (val), mutedError (val)
    local v1 = u55[a2]

    if not v1 then
        mutedError(string.format("Missing interface for eventContext %s to type check gamesFilterClick event parameters", a2))
    else
        local v2, v3 = v1(a3)

        if not v2 then
            mutedError(v3)
        end
    end

    a1:sendEventDeferred(a2, "gamesFilterClick", a3)
end