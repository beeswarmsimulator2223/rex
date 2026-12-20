-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Utils.getTopReactions
-- Decompile time: 1.87 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Constants = require(Reactions.Constants)

require(Reactions.Enums.ReactionType)

return function(a1, a2) -- Line: 19; upvalues: Constants (val); types: a1: table, a2: number
    local v1
    local v2 = {}
    local v3 = 0

    for i, j in Constants.PossibleReactions do
        v1 = a1[j] or 0

        if v1 > 0 then
            table.insert(
                v2,
                {reactionType = j, count = v1, displayOrder = i}
            )

            v3 = v3 + v1
        end
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 36; types: a1: table, a2: table
            if a1.count ~= a2.count then
                return a2.count < a1.count
            end

            return a1.displayOrder < a2.displayOrder
        end
    )

    local v4 = {}

    for k = 1, (math.min(a2, #v2)) do
        v4[k] = v2[k].reactionType
    end

    return {reactions = v4, totalCount = v3}
end