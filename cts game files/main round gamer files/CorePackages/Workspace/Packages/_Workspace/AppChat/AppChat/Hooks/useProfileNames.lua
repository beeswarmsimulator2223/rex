-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useProfileNames
-- Decompile time: 6.43 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Cryo = require(Parent.Cryo)
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local DataStatus = DataHydration.DataStatus
local getAndFetchUserNames = DataHydration.UserProfile.getAndFetchUserNames
local getAndFetchUserNamesByUserIds = DataHydration.UserProfile.getAndFetchUserNamesByUserIds
local useSignalState = SignalsReact.useSignalState
local FFlagHomeFriendNamesUseUserProfileHydration = (require(Parent.SharedFlags)).FFlagHomeFriendNamesUseUserProfileHydration
local u31 = {status = DataStatus.Ready}
u31.namesByUserId = {}

local function nonEmpty(a1) -- Line: 37; types: a1: string?
    if a1 ~= "" then
        return a1
    end

    return nil
end

return function(a1)
    -- Line: 41
    -- upvalues: Cryo (val), React (val), FFlagHomeFriendNamesUseUserProfileHydration (val)
    -- upvalues: getAndFetchUserNamesByUserIds (val), Signals (val), u31 (val), getAndFetchUserNames (val)
    -- upvalues: DataStatus (val), useSignalState (val)
    -- types: a1: table
    local u9 = table.concat(
        Cryo.List.filter(
            a1,
            function(a1) -- Line: 43
                return tonumber(a1) ~= nil
            end
        ),
        ","
    )
    return useSignalState(
        (React.useMemo(
            function()
                -- Line: 49
                -- upvalues: FFlagHomeFriendNamesUseUserProfileHydration (upval), getAndFetchUserNamesByUserIds (upval)
                -- upvalues: u9 (val), Signals (upval), u31 (upval), getAndFetchUserNames (upval), DataStatus (upval)
                if FFlagHomeFriendNamesUseUserProfileHydration then
                    return getAndFetchUserNamesByUserIds(string.split(u9, ","))
                end

                if u9 == "" then
                    return Signals.createComputed(function() -- Line: 55; upvalues: u31 (upval)
                        return u31
                    end)
                end

                local u12 = {}

                for i, j in string.split(u9, ",") do
                    u12[j] = (getAndFetchUserNames(j))
                end

                return Signals.createComputed(function(a1) -- Line: 65; upvalues: DataStatus (upval), u12 (val)
                    local combinedName, username, v1, v2, v3
                    local Ready = DataStatus.Ready
                    local v4 = {}
                    local v5 = nil
                    local v6 = nil
                    local v7 = a1

                    for i, j in u12, v5, v6 do
                        v2 = j.status(v7)

                        if v2 == DataStatus.NotReady then
                            Ready = DataStatus.NotReady
                        elseif v2 == DataStatus.Failed and Ready == DataStatus.Ready then
                            Ready = DataStatus.Failed
                        end

                        v3 = j.names(v7)

                        if v3 then
                            v1 = {}
                            combinedName = v3.combinedName
                            v1.combinedName = if combinedName == "" then nil else combinedName
                            username = v3.username
                            v1.username = if username == "" then nil else username
                            v4[i] = v1
                        end
                    end

                    return {status = Ready, namesByUserId = v4}
                end)
            end,
            {u9}
        ))
    )
end