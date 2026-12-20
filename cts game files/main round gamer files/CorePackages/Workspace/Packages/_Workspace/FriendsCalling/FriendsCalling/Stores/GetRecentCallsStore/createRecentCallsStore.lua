-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Stores.GetRecentCallsStore.createRecentCallsStore
-- Decompile time: 10.73 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
local Parent = FriendsCalling.Parent
local Signals = require(Parent.Signals)

require(FriendsCalling.Stores.GetFriendsCallingStore.createFriendsCallingStore)

local function getCallSignature(a1) -- Line: 35
    local v1 = {a1.phase.Name, a1.endReason.Name, (tostring(a1.initiatorUserId))}

    for i, j in a1.participants do
        table.insert(v1, (("%*:%*:%*:%*"):format(j.userId, j.status.Name, j.leaveReason, j.error)))
    end

    return table.concat(v1, "|")
end

local function mergeParticipants(a1, a2) -- Line: 47
    local v1, v2

    if a1 == nil then
        return a2
    end

    local v3 = table.clone(a2.participants)
    local v4 = nil
    local v5 = nil
    local v6 = a2

    for i, j in a1.participants, v4, v5 do
        v1 = false

        for k, n in v6.participants do
            if n.userId == j.userId then
                v1 = true
                break
            end
        end

        if not v1 then
            v2 = table.clone(j)

            if v2.leaveReason == "None" then
                v2.leaveReason = "RemovedFromInstance"
            end

            table.insert(v3, v2)
        end
    end

    local v7 = table.clone(v6)
    v7.participants = v3

    return v7
end

local function mergeCallingState(a1, a2) -- Line: 75; types: a1: table?, a2: table
    if a1 ~= nil and type(a1.participants) == "table" then
        local v1 = table.clone(a1.participants)

        if type(a2.participants) == "table" then
            for i, j in a2.participants do
                v1[i] = j
            end
        end

        local v2 = table.clone(a2)
        v2.participants = v1

        return v2
    end

    return a2
end

return function(a1, a2, a3)
    -- Line: 91
    -- upvalues: Signals (val), mergeParticipants (val), getCallSignature (val), mergeCallingState (val)
    -- types: a2: userdata, a3: function
    local u6, u7 = Signals.createSignal({})
    local u8 = {}
    local u9 = {}

    local function isLive(a1_2) -- Line: 103; upvalues: a1 (val); types: a1_2: string
        for i, j in a1(false) do
            if j.callId == a1_2 then
                return true
            end
        end

        return false
    end

    local function record(a1_2, a2)
        -- Line: 114
        -- upvalues: a3 (val), u8 (val), u6 (val), u7 (val), a1 (val)
        -- types: a1_2: string, a2: function
        local callId, v1, v2, v3, v4, v5

        if a1_2 == "" then
            return
        end

        local v6 = a3()
        local v7 = u8[a1_2]

        if v7 == nil then
            u8[a1_2] = {localUserId = v6}
            v1 = {updatedAt = "", callId = a1_2, localUserId = v6}
            v2 = nil
            v3 = {}

            for i6, i7 in u6(false) do
                if i7.localUserId == v6 then
                    if i7.callId ~= a1_2 then
                        table.insert(v3, i7)
                    else
                        v1 = table.clone(i7)
                        v2 = i6
                    end
                end
            end

            if not a2(v1) and v2 ~= nil then
                v4 = table.clone(u6(false))
                v4[v2] = v1

                u7(v4)

                return
            end

            v1.updatedAt = DateTime.now():ToIsoDate()
            v4 = {}
            v4[1] = v1

            for i8, i9 in v3 do
                table.insert(v4, i9)
            end

            v5 = #v4

            while #v4 > 3 do
                if not (v5 > 1) then
                    break
                end

                callId = v4[v5].callId

                for i10, i11 in a1(false) do
                    if i11.callId == callId then
                        if false then
                            table.remove(v4, v5)
                        end

                        v5 = v5 - 1
                        break
                    end
                end

                if true then
                    table.remove(v4, v5)
                end

                v5 = v5 - 1
            end

            u7(v4)

            return
        end

        if v7.localUserId ~= v6 then
            return
        end

        v1 = {updatedAt = "", callId = a1_2, localUserId = v6}
        v2 = nil
        v3 = {}

        for i, j in u6(false) do
            if j.localUserId == v6 then
                if j.callId ~= a1_2 then
                    table.insert(v3, j)
                else
                    v1 = table.clone(j)
                    v2 = i
                end
            end
        end

        if not a2(v1) and v2 ~= nil then
            v4 = table.clone(u6(false))
            v4[v2] = v1

            u7(v4)

            return
        end

        v1.updatedAt = DateTime.now():ToIsoDate()
        v4 = {}
        v4[1] = v1

        for k, n in v3 do
            table.insert(v4, n)
        end

        v5 = #v4

        while #v4 > 3 do
            if not (v5 > 1) then
                break
            end

            callId = v4[v5].callId

            for m, i5 in a1(false) do
                if i5.callId == callId then
                    if false then
                        table.remove(v4, v5)
                    end

                    v5 = v5 - 1
                    break
                end
            end

            if true then
                table.remove(v4, v5)
            end

            v5 = v5 - 1
        end

        u7(v4)
    end

    local u15 = Signals.createEffect(function(a1_2)
        -- Line: 166
        -- upvalues: a1 (val), record (val), mergeParticipants (upval), u9 (val), a2 (val), getCallSignature (upval)
        for i, j in a1(a1_2) do
            record(
                j.callId,
                function(a1)
                    -- Line: 168
                    -- upvalues: mergeParticipants (upval), j (val), u9 (upval), a2 (upval), getCallSignature (upval)
                    local call = a1.call
                    local v1 = mergeParticipants(call, j)
                    a1.call = v1

                    if a1.callingState == nil and not u9[j.callId] then
                        u9[j.callId] = true
                        local success, err = pcall(function() -- Line: 177; upvalues: a2 (upval), j (upval)
                            return a2:GetCallingState(j.callId)
                        end)

                        if success and type(err) == "table" and err.status ~= nil then
                            a1.callingState = err
                        end
                    end

                    local v2 = true

                    if call ~= nil then
                        v2 = (getCallSignature(call)) ~= getCallSignature(v1)
                    end

                    return v2
                end
            )
        end
    end)
    local u20 = a2.OnCallingStateChange:Connect(function(a1)
        -- Line: 189
        -- upvalues: record (val), mergeCallingState (upval)
        -- types: a1: table
        local callId = a1.callId

        if type(callId) ~= "string" then
            return
        end

        record(
            callId,
            function(a1_2) -- Line: 194; upvalues: mergeCallingState (upval), a1 (val)
                a1_2.callingState = mergeCallingState(a1_2.callingState, a1)
                return true
            end
        )
    end)

    return {
        getRecentCalls = u6,
        cleanup = function() -- Line: 200; upvalues: u15 (val), u20 (val)
            u15()
            u20:Disconnect()
        end,
    }
end