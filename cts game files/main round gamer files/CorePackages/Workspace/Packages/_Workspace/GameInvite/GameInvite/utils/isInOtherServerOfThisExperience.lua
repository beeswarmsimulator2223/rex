-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GameInvite.GameInvite.utils.isInOtherServerOfThisExperience
-- Decompile time: 2.72 ms

local Parent = (script:FindFirstAncestor("GameInvite")).Parent
local DataHydration = require(Parent.DataHydration)
local isInThisServer = require(script.Parent.isInThisServer)
local InGame = DataHydration.Presence.PresenceEnums.PresenceType.InGame

local function isInThisUniverse(a1, a2) -- Line: 12; types: a2: string
    local v1 = false

    if a2 ~= "" then
        v1 = false

        if a2 ~= "0" then
            v1 = a1.universeId == a2
        end
    end

    return v1
end

local function isInAnotherServer(a1, a2) -- Line: 17; upvalues: isInThisServer (val); types: a2: string
    local v1 = false

    if a2 ~= "" then
        v1 = false

        if a1.gameId ~= "" then
            v1 = not isInThisServer(a1, a2)
        end
    end

    return v1
end

return function(a1, a2, a3) -- Line: 21; upvalues: InGame (val), isInThisServer (val); types: a2: string, a3: string
    local v1 = false

    if a1 ~= nil then
        v1 = false

        if a1.userPresenceType == InGame then
            v1 = false

            if a2 ~= "" then
                v1 = false

                if a2 ~= "0" then
                    v1 = a1.universeId == a2
                end
            end

            if v1 then
                v1 = false

                if a3 ~= "" then
                    v1 = false

                    if a1.gameId ~= "" then
                        v1 = not isInThisServer(a1, a3)
                    end
                end
            end
        end
    end

    return v1
end