-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Stores.GetInServerPlayersStore.createInServerPlayersStore
-- Decompile time: 4.78 ms

local Parent = (script:FindFirstAncestor("FriendsChat")).Parent
local Signals = require(Parent.Signals)

return function(a1) -- Line: 22; upvalues: Signals (val); types: a1: table
    local function isLocalUser(a1_2) -- Line: 23; upvalues: a1 (val); types: a1_2: number
        return a1_2 == a1.getLocalUserId()
    end

    local v1 = {}
    local v2 = {}

    for i, j in a1.getPlayerUserIds() do
        if not (j == a1.getLocalUserId()) then
            table.insert(v1, (tostring(j)))

            if a1.isBlocked(j) then
                v2[(tostring(j))] = true
            end
        end
    end

    local u19, u20 = Signals.createSignal(v1)
    local u25, u26 = Signals.createSignal(v2)
    local u28 = {}
    local v3 = a1.onPlayerAdded(function(a1_2)
        -- Line: 57
        -- upvalues: a1 (val), u26 (val), u20 (val)
        -- types: a1_2: number
        if a1_2 == a1.getLocalUserId() then
            return
        end

        local u11 = a1.isBlocked(a1_2)
        local u14 = tostring(a1_2)

        u26(function(a1) -- Line: 42; upvalues: u14 (val), u11 (val); types: a1: table
            if a1[u14] == true == u11 then
                return a1
            end

            local v1 = table.clone(a1)

            if u11 then
                v1[u14] = true
                return v1
            end

            v1[u14] = nil

            return v1
        end)

        local u20_2 = tostring(a1_2)
        u20(function(a1) -- Line: 63; upvalues: u20_2 (val); types: a1: table
            if table.find(a1, u20_2) ~= nil then
                return a1
            end

            local v1 = table.clone(a1)
            table.insert(v1, u20_2)

            return v1
        end)
    end)
    local v4 = a1.onPlayerRemoving(function(a1) -- Line: 72; upvalues: u20 (val); types: a1: number
        local u3 = tostring(a1)
        u20(function(a1) -- Line: 74; upvalues: u3 (val); types: a1: table
            local v1 = table.find(a1, u3)

            if v1 == nil then
                return a1
            end

            local v2 = table.clone(a1)
            table.remove(v2, v1)

            return v2
        end)
    end)
    u28[1] = v3
    u28[2] = v4
    u28[3] = a1.onBlockedStatusChanged(function(a1, a2)
        -- Line: 40
        -- upvalues: u26 (val)
        -- types: a1: number, a2: boolean
        local u4 = tostring(a1)
        u26(function(a1) -- Line: 42; upvalues: u4 (val), a2 (val); types: a1: table
            if a1[u4] == true == a2 then
                return a1
            end

            local v1 = table.clone(a1)

            if a2 then
                v1[u4] = true
                return v1
            end

            v1[u4] = nil

            return v1
        end)
    end)

    return {
        getUserIds = Signals.createComputed(function(a1) -- Line: 87; upvalues: u25 (val), u19 (val)
            local v1 = u25(a1)
            local v2 = {}

            for i, j in u19(a1) do
                if not v1[j] then
                    table.insert(v2, j)
                end
            end

            return v2
        end),
        dispose = function() -- Line: 100; upvalues: u28 (val)
            for i, j in u28 do
                j()
            end

            table.clear(u28)
        end,
    }
end