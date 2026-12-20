-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Hooks.useSortedEntitiesByPresence
-- Decompile time: 3.96 ms

local Parent = script:FindFirstAncestor("SocialTabsPage").Parent
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataHydration = require(Parent.DataHydration)
local u21 = DataHydration.Presence.PresenceStore.get()
local PresenceType = DataHydration.Presence.PresenceEnums.PresenceType
local u25 = {
    [PresenceType.InGame] = 3,
    [PresenceType.Online] = 2,
    [PresenceType.InStudio] = 1,
    [PresenceType.Offline] = 0,
}

local function getStorePresenceWeight(a1) -- Line: 23; upvalues: u25 (val); types: a1: string
    return u25[a1] or 0
end

local function usersOrderEqual(a1, a2) -- Line: 29; types: a1: table?, a2: table?
    if a1 == a2 then
        return true
    end

    if a1 and a2 and #a1 == #a2 then
        for i, j in a1 do
            if j.id ~= a2[i].id then
                return false
            end
        end

        return true
    end

    return false
end

return function(a1)
    -- Line: 55
    -- upvalues: React (val), Signals (val), u21 (val), PresenceType (val), u25 (val), usersOrderEqual (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: table
    return SignalsReact.useSignalState(
        (React.useMemo(
            function()
                -- Line: 56
                -- upvalues: Signals (upval), a1 (val), u21 (upval), PresenceType (upval), u25 (upval)
                -- upvalues: usersOrderEqual (upval)
                return Signals.createComputed(
                    function(a1_2) -- Line: 57; upvalues: a1 (upval), u21 (upval), PresenceType (upval), u25 (upval)
                        local userPresenceType, v1

                        if #a1 == 0 then
                            return a1
                        end

                        local v2 = {}
                        local v3 = nil
                        local v4 = nil

                        for i, j in a1, v3, v4 do
                            v1 = u21.GetPresenceByUserId((tostring(j.id))).data(a1_2)
                            userPresenceType = if not v1 then
                                PresenceType.Offline
                            else
                                v1.userPresenceType

                            table.insert(
                                v2,
                                {
                                    user = j,
                                    weight = u25[userPresenceType] or 0,
                                    originalIndex = i,
                                }
                            )
                        end

                        table.sort(
                            v2,
                            function(a1, a2) -- Line: 74
                                if a1.weight ~= a2.weight then
                                    return a2.weight < a1.weight
                                end

                                return a1.originalIndex < a2.originalIndex
                            end
                        )

                        local v5 = {}

                        for k, n in v2 do
                            table.insert(v5, n.user)
                        end

                        return v5
                    end,
                    usersOrderEqual
                )
            end,
            {a1}
        ))
    )
end