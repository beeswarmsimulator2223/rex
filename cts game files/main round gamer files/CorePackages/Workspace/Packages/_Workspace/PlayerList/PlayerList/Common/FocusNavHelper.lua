-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Common.FocusNavHelper
-- Decompile time: 39.36 ms

local Parent = script.Parent.Parent.Parent
require(Parent.Signals)
require(Parent.LeaderboardStore)

local function getSortedPlayerInstances(a1) -- Line: 43; types: a1: table
    local v1 = {}
    local v2 = nil
    local v3 = nil

    for i, j in a1, v2, v3 do
        for k, n in j.players do
            table.insert(
                v1,
                {
                    teamId = j.teamId,
                    teamOrder = j.order(false),
                    playerOrder = n.order(false),
                    playerInstance = n,
                }
            )
        end
    end

    table.sort(
        v1,
        function(a1, a2) -- Line: 57
            if a1.teamOrder == a2.teamOrder then
                return a1.playerOrder < a2.playerOrder
            end

            return a1.teamOrder < a2.teamOrder
        end
    )

    return v1
end

return {
    getNextPlayerInstance = function(a1, a2, a3) -- Line: 68; upvalues: getSortedPlayerInstances (val); types: a1: table, a2: table
        local v1, v2
        local v3 = getSortedPlayerInstances(a1)
        local playerInstance = nil
        local v4 = nil
        local v5 = nil
        local v6, v7 = a2, a3

        for i, j in v3, v4, v5 do
            if j.playerInstance.userId == v6.userId then
                if j.playerInstance.object ~= v6.object then
                    return j.playerInstance
                else
                    v1 = if not (0 < i - 1) then nil else v3[i - 1]
                    v2 = if not (i + 1 <= #v3) then nil else v3[i + 1]

                    if v2 then
                        playerInstance = if v2.teamId == v7 then
                            v2.playerInstance
                        else
                            if not v1 then
                                v2.playerInstance
                            else
                                if v1.teamId == v7 then
                                    v1.playerInstance
                                else
                                    v2.playerInstance
                    elseif v1 then
                        playerInstance = v1.playerInstance
                    end
                end
            end
        end

        return playerInstance
    end,
    getFirstPlayerInstance = function(a1) -- Line: 104; types: a1: table
        local v1, v2, v3
        local v4 = nil
        local v5 = (1 / 0)
        local v6 = nil
        local v7 = nil

        for i, j in a1, v6, v7 do
            if next(j.players) then
                v3 = j.order(false)

                if not v4 then
                    v1 = nil
                    v2 = nil

                    for k, n in j.players, v1, v2 do
                        if not v4 or (n.order(false)) < v4.order(false) then
                            v4 = n
                            v5 = v3
                        end
                    end
                elseif not (v5 < v3) then
                    v1 = nil
                    v2 = nil

                    for m, i5 in j.players, v1, v2 do
                        if not v4 or (i5.order(false)) < v4.order(false) then
                            v4 = i5
                            v5 = v3
                        end
                    end
                end
            end
        end

        return v4
    end,
}