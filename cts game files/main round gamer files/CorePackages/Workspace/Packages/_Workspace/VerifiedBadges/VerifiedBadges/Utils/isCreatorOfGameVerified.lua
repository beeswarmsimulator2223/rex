-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VerifiedBadges.VerifiedBadges.Utils.isCreatorOfGameVerified
-- Decompile time: 4.57 ms

return function(a1, a2) -- Line: 42; types: a1: table, a2: table
    local creator = nil

    if not a2.shouldUseV2GameDetails then
        if a1.GameDetails and a1.GameDetails[a2.universeId] then
            creator = a1.GameDetails[a2.universeId].creator
        end
    elseif a1.GameDetailsV2 and a1.GameDetailsV2[a2.universeId] then
        creator = a1.GameDetailsV2[a2.universeId].creator
    end

    if creator ~= nil and creator.id ~= nil then
        local v1 = tostring(creator.id)

        if creator and a1.VerifiedBadges then
            if a1.VerifiedBadges.VerifiedUsers
                and creator.type == Enum.CreatorType.User.Name then
                return a1.VerifiedBadges.VerifiedUsers[tostring(v1)] == true
            end

            if a1.VerifiedBadges.VerifiedGroups
                and creator.type == Enum.CreatorType.Group.Name then
                return a1.VerifiedBadges.VerifiedGroups[tostring(v1)] == true
            end
        end

        return false
    end

    return false
end