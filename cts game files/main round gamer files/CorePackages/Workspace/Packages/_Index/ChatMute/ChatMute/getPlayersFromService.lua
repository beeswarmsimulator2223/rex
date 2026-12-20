-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatMute.ChatMute.getPlayersFromService
-- Decompile time: 0.90 ms

return function(a1) -- Line: 7; types: a1: string?
    local v1
    local Players = game:GetService("Players")

    if not a1 then
        return {}
    end

    local v2 = string.lower(a1)

    if string.sub(v2, 1, 1) == "@" then
        v1 = string.sub(v2, 2)

        for k, n in Players:GetPlayers() do
            if string.lower(n.Name) == v1 then
                return {
                    {
                        userId = tostring(n.UserId),
                        username = n.Name,
                        displayName = n.DisplayName,
                    },
                }
            end
        end

        return {}
    end

    v1 = {}

    for i, j in Players:GetPlayers() do
        if string.lower(j.DisplayName) == v2 then
            table.insert(
                v1,
                {
                    userId = tostring(j.UserId),
                    username = j.Name,
                    displayName = j.DisplayName,
                }
            )
        end
    end

    return v1
end