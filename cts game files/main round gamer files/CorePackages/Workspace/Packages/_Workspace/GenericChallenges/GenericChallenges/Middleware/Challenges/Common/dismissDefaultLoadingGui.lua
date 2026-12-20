-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericChallenges.GenericChallenges.Middleware.Challenges.Common.dismissDefaultLoadingGui
-- Decompile time: 1.03 ms

local function defaultHasJoinConnected() -- Line: 10
    return game:FindService("NetworkClient") ~= nil
end

return function(a1, a2) -- Line: 17; upvalues: defaultHasJoinConnected (val); types: a1: table?, a2: function?
    if (a2 or defaultHasJoinConnected)() then
        return
    end

    local ReplicatedFirst = game:GetService("ReplicatedFirst")
    local v1 = a1 or ReplicatedFirst

    if v1:IsDefaultLoadingGuiRemoved() then
        return
    end

    v1:SetDefaultLoadingGuiRemoved()
end