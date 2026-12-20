-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsCalling.FriendsCalling.Utils.getBugBashParticipants
-- Decompile time: 7.75 ms

local FriendsCalling = script:FindFirstAncestor("FriendsCalling")
require(FriendsCalling.Stores.GetRecentCallsStore.createRecentCallsStore)

local function getCallingParticipant(a1, a2) -- Line: 21; types: a2: number
    if a1 ~= nil and type(a1.participants) == "table" then
        local v1 = a1.participants[tostring(a2)]

        if type(v1) == "table" then
            return v1
        end

        return nil
    end

    return nil
end

local function getName(a1, a2) -- Line: 29; types: a1: table?, a2: number
    if a1 then
        local v1

        for i, j in {"combinedName", "displayName"} do
            v1 = a1[j]

            if type(v1) == "string" and v1 ~= "" then
                return v1
            end
        end
    end

    return (("User %*"):format(a2))
end

local function getUserIds(a1) -- Line: 41
    local u1 = {}

    local function add(a1) -- Line: 43; upvalues: u1 (val); types: a1: number?
        if a1 ~= nil and a1 ~= 0 and not table.find(u1, a1) then
            table.insert(u1, a1)
        end
    end

    if a1.call then
        local userId
        local initiatorUserId = a1.call.initiatorUserId

        if initiatorUserId ~= nil
            and initiatorUserId ~= 0
            and not table.find(u1, initiatorUserId) then
            table.insert(u1, initiatorUserId)
        end

        for i, j in a1.call.participants do
            userId = j.userId

            if userId ~= nil and userId ~= 0 and not table.find(u1, userId) then
                table.insert(u1, userId)
            end
        end
    end

    local callingState = a1.callingState

    if callingState and type(callingState.participants) == "table" then
        local v1

        for k in callingState.participants do
            v1 = tonumber(k)

            if v1 ~= nil and v1 ~= 0 and not table.find(u1, v1) then
                table.insert(u1, v1)
            end
        end
    end

    return u1
end

return function(a1, a2) -- Line: 67; upvalues: getUserIds (val), getName (val); types: a1: table, a2: number?
    local Name, call, callingState, v1, v2
    local v3 = {}
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        call = j.call
        callingState = j.callingState

        for k, n in getUserIds(j) do
            if n ~= a2 and not v4[n] then
                v4[n] = true

                if callingState == nil then
                    v1 = nil
                elseif type(callingState.participants) == "table" then
                    v2 = callingState.participants[tostring(n)]
                    v1 = if type(v2) ~= "table" then nil else v2
                else
                    v1 = nil
                end

                v2 = if not call then
                    if not callingState then
                        "callee"
                    else
                        if callingState.direction ~= "INCOMING" then "callee" else "caller"
                else
                    if call.initiatorUserId == 0 then
                        if not callingState then
                            "callee"
                        else
                            if callingState.direction ~= "INCOMING" then "callee" else "caller"
                    else
                        if call.initiatorUserId ~= n then "callee" else "caller"
                Name = ""

                if call then
                    for m, i5 in call.participants do
                        if i5.userId == n then
                            Name = i5.status.Name
                            break
                        end
                    end
                end

                if Name == "" and v1 and type(v1.status) == "string" then
                    Name = v1.status
                end

                table.insert(
                    v3,
                    {
                        userId = n,
                        name = getName(v1, n),
                        role = v2,
                        status = Name,
                        callId = j.callId,
                    }
                )
            end
        end
    end

    return v3
end