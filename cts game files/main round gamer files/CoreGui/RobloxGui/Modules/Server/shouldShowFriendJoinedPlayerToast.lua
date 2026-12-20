-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Server.shouldShowFriendJoinedPlayerToast
-- Decompile time: 0.94 ms

return function(a1) -- Line: 1; types: a1: userdata
    local JoinData = a1:GetJoinData()
    local v1 = JoinData and tonumber(JoinData.ReferredByPlayerId)
    local v2 = true

    if v1 ~= nil then
        v2 = v1 == 0
    end

    return v2
end