-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.HeaderBar.getFacePileParticipantIds
-- Decompile time: 0.75 ms

return function(a1, a2) -- Line: 13; types: a1: table, a2: number
    if #a1 <= 1 then
        return {a2}
    end

    local v1 = {}

    for i, j in a1 do
        if j ~= a2 then
            table.insert(v1, j)
        end
    end

    if #v1 == 0 then
        return {a2}
    end

    return v1
end