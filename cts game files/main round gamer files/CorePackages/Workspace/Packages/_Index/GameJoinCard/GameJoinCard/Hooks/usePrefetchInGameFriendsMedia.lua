-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameJoinCard.GameJoinCard.Hooks.usePrefetchInGameFriendsMedia
-- Decompile time: 1.75 ms

local GameJoinCard = script:FindFirstAncestor("GameJoinCard")
local Parent = GameJoinCard.Parent
local React = require(Parent.React)
local prefetchGameJoinCardMedia = require(GameJoinCard.prefetchGameJoinCardMedia)

return function(a1) -- Line: 21; upvalues: React (val), prefetchGameJoinCardMedia (val); types: a1: table?
    local v1 = {a1}
    local u6 = React.useMemo(
        function() -- Line: 24; upvalues: a1 (val)
            local presence, v1

            if not a1 then
                return ""
            end

            local v2 = {}
            local v3 = {}

            for i, j in a1 do
                presence = j.presence

                if presence and presence.userPresenceType == "InGame" then
                    v1 = tostring(presence.universeId or "")

                    if v1 ~= "" and not v2[v1] then
                        v2[v1] = true
                        table.insert(v3, v1)
                    end
                end
            end

            table.sort(v3)

            return table.concat(v3, ",")
        end,
        v1
    )
    local v2 = {u6}

    React.useEffect(
        function() -- Line: 45; upvalues: u6 (val), prefetchGameJoinCardMedia (upval)
            if u6 == "" then
                return
            end

            local v1 = {}

            for i, j in string.split(u6, ",") do
                table.insert(
                    v1,
                    {universeId = j}
                )
            end

            prefetchGameJoinCardMedia(v1)
        end,
        v2
    )
end