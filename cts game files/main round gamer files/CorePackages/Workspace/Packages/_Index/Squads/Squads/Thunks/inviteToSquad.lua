-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Squads.Squads.Thunks.inviteToSquad
-- Decompile time: 2.75 ms

local Squads = script:FindFirstAncestor("Squads")
local HttpService = game:GetService("HttpService")
local dependencies = require(Squads.dependencies)
local Cryo = dependencies.Cryo
local NetworkingSquads = dependencies.NetworkingSquads

local function encodeInvitees(a1) -- Line: 9; upvalues: Cryo (val), HttpService (val); types: a1: table
    local u6 = Cryo.List.map(
        a1,
        function(a1) -- Line: 10
            return (tonumber(a1))
        end
    )
    local success, err = pcall(function() -- Line: 14; upvalues: HttpService (upval), u6 (val)
        return HttpService:JSONEncode(u6)
    end)

    if success then
        return err
    end

    return "[]"
end

return function(a1, a2, a3, a4, a5, a6)
    -- Line: 25
    -- upvalues: NetworkingSquads (val), encodeInvitees (val), HttpService (val)
    -- types: a1: string, a2: string, a3: string, a4: table, a5: function, a6: boolean
    return function(a1_2)
        -- Line: 33
        -- upvalues: NetworkingSquads (upval), a1 (val), a2 (val), a4 (val), a6 (val), encodeInvitees (upval), a5 (val)
        -- upvalues: a3 (val), HttpService (upval)
        return ((a1_2:dispatch(
            (NetworkingSquads.SquadInvite.API({squadId = a1, parentChannelId = a2, invitedUserIds = a4, isReparented = a6}))
        )):andThen(function() -- Line: 41; upvalues: encodeInvitees (upval), a4 (upval), a5 (upval), a3 (upval)
            local v1 = encodeInvitees(a4)
            a5({
                isSuccess = true,
                inviteeUserIds = v1,
                inviteeCount = #a4,
                userId = tonumber(a3),
            })
        end)):catch(function(a1)
            -- Line: 51
            -- upvalues: HttpService (upval), encodeInvitees (upval), a4 (upval), a5 (upval), a3 (upval)
            -- types: a1: table
            local Body = a1.Body
            local success, err = pcall(function() -- Line: 53; upvalues: HttpService (upval), Body (val)
                return HttpService:JSONDecode(Body)
            end)
            local errorType = if not success then nil else err.errorType
            local v1 = encodeInvitees(a4)

            a5({
                isSuccess = false,
                errorMessage = errorType,
                errorType = if not a1.StatusCode then nil else tostring(a1.StatusCode),
                inviteeUserIds = v1,
                inviteeCount = #a4,
                userId = tonumber(a3),
            })
        end)
    end
end