-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.isJoinVisible
-- Decompile time: 1.17 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
require(Parent.DataHydration)

local isInCurrentExperience = require(script.Parent.isInCurrentExperience)
local isInThisServer = require(script.Parent.isInThisServer)

return function(a1, a2) -- Line: 12; upvalues: isInCurrentExperience (val), isInThisServer (val); types: a2: string
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.gameId ~= "" then
            v1 = isInCurrentExperience(a1) and not isInThisServer(a1, a2)
        end
    end

    return v1
end