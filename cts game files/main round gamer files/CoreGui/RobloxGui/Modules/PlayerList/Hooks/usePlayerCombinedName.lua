-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Hooks.usePlayerCombinedName
-- Decompile time: 1.16 ms

local CorePackages = game:GetService("CorePackages")
local UserProfileStore = require(CorePackages.Workspace.Packages.UserProfiles).Stores.UserProfileStore
local SignalsReact = require(CorePackages.Packages.SignalsReact)

return function(a1, a2)
    -- Line: 6
    -- upvalues: UserProfileStore (val), SignalsReact (val)
    -- types: a1: string, a2: string
    return (SignalsReact.useSignalBinding(
        (UserProfileStore.get()).fetchNamesByUserIds({a1})(false).data[1].names.getInExperienceCombinedName
    )):map(function(a1) -- Line: 9; upvalues: a2 (val)
        if string.len(a1) == 0 then
            return a2
        end

        return a1
    end)
end