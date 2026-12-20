-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.parseExperienceInvite
-- Decompile time: 0.73 ms

require(script.Parent.InviteTypes)

local toId = require(script.Parent.toId)
local toNonEmptyString = require(script.Parent.toNonEmptyString)

return function(a1) -- Line: 14; upvalues: toId (val), toNonEmptyString (val); types: a1: table
    local v1 = toId(a1.universe_id)
    local v2 = toId(a1.inviter_user_id)

    if v1 ~= nil and v2 ~= nil then
        return {universeId = v1, actorId = v2, shareLinkId = toNonEmptyString(a1.share_link_id)}
    end

    return nil
end