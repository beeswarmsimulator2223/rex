-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Game.Votes.VotesUtils
-- Decompile time: 1.80 ms

local Parent = (script:FindFirstAncestor("DataHydration")).Parent
local FFlagSduiSupportRatingNoPercent = require(Parent.SharedFlags).FFlagSduiSupportRatingNoPercent

require(script.Parent.VotesStoreTypes)

return {
    calculateRating = function(a1, a2) -- Line: 15; types: a1: number, a2: number
        local v1 = a1 + a2

        if v1 == 0 then
            return 0
        end

        return (math.floor(a1 / v1 * 100))
    end,
    getRatingDisplayText = function(a1, a2) -- Line: 29; upvalues: FFlagSduiSupportRatingNoPercent (val); types: a2: boolean?
        if not a1 then
            return "--"
        end

        if not ((a1.upVotes or 0) + (a1.downVotes or 0) <= 0) and a1.rating then
            if FFlagSduiSupportRatingNoPercent and a2 then
                return (tostring(a1.rating))
            end

            return (tostring(a1.rating)) .. "%"
        end

        return "--"
    end,
}