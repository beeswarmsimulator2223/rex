-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Stories.StoryUtils
-- Decompile time: 1.72 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Constants = require(Reactions.Constants)

require(Reactions.Enums.ReactionType)
require(Reactions.Utils.applyReactionTrigger)

return {
    describeSelection = function(a1) -- Line: 9; upvalues: Constants (val); types: a1: table
        local v1 = {}

        for i, j in Constants.PossibleReactions do
            if a1[j] then
                table.insert(v1, j)
            end
        end

        if #v1 > 0 then
            return (table.concat(v1, ", "))
        end

        return "none"
    end,
    describeChange = function(a1) -- Line: 19
        local v1 = {}

        if a1.added then
            table.insert(v1, (("added %*"):format(a1.added)))
        end

        if a1.removed then
            table.insert(v1, (("removed %*"):format(a1.removed)))
        end

        if #v1 > 0 then
            return (table.concat(v1, ", "))
        end

        return "none"
    end,
}