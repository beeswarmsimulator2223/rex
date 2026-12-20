-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Reactions.Reactions.Utils.reactionTypeFromEmojiName
-- Decompile time: 1.03 ms

local Reactions = script:FindFirstAncestor("Reactions")
local Constants = require(Reactions.Constants)
local u12 = {crying = (require(Reactions.Enums.ReactionType)).Cry}

for i, j in Constants.PossibleReactions do
    u12[j] = j
end

return function(a1) -- Line: 18; upvalues: u12 (val); types: a1: string
    return u12[string.gsub(string.lower(a1), "%-", "")]
end