-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperiencePlaytestLaunch.BuildExperiencePlaytestLaunch.GetPlaytestLoadingStore.createPlaytestLoadingStore
-- Decompile time: 3.23 ms

local Parent = (script:FindFirstAncestor("BuildExperiencePlaytestLaunch")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 22; upvalues: Signals (val)
    local u0 = {}

    local function getLoadingSignal(a1) -- Line: 35; upvalues: u0 (val), Signals (upval); types: a1: number
        local v1 = u0[a1]

        if v1 == nil then
            local Idle, Idle_3 = Signals.createSignal("Idle")
            local Idle_2, Idle_4 = Signals.createSignal("Idle")
            u0[a1] = {
                getAgentStatus = Idle,
                setAgentStatus = Idle_3,
                getPlaytestStatus = Idle_2,
                setPlaytestStatus = Idle_4,
                getStatus = Signals.createComputed(function(a1) -- Line: 41; upvalues: Idle (val), Idle_2 (val)
                    if Idle(a1) ~= "Loading" and Idle_2(a1) ~= "Loading" then
                        if Idle(a1) ~= "Completed" and Idle_2(a1) ~= "Completed" then
                            return "Idle"
                        end

                        return "Completed"
                    end

                    return "Loading"
                end),
                getIsPlaytestLoading = Signals.createComputed(function(a1) -- Line: 51; upvalues: Idle_2 (val)
                    return Idle_2(a1) == "Loading"
                end),
            }
        end

        return v1
    end

    return {
        getAgentStatusForPlaceId = function(a1) -- Line: 67; upvalues: getLoadingSignal (val); types: a1: number
            return getLoadingSignal(a1).getAgentStatus
        end,
        getPlaytestStatusForPlaceId = function(a1) -- Line: 71; upvalues: getLoadingSignal (val); types: a1: number
            return getLoadingSignal(a1).getPlaytestStatus
        end,
        getStatusForPlaceId = function(a1) -- Line: 75; upvalues: getLoadingSignal (val); types: a1: number
            return getLoadingSignal(a1).getStatus
        end,
        getIsPlaytestLoadingForPlaceId = function(a1) -- Line: 79; upvalues: getLoadingSignal (val); types: a1: number
            return getLoadingSignal(a1).getIsPlaytestLoading
        end,
        setAgentStatusForPlaceId = function(a1, a2) -- Line: 83; upvalues: getLoadingSignal (val); types: a1: number, a2: string
            getLoadingSignal(a1).setAgentStatus(a2)
        end,
        setPlaytestStatusForPlaceId = function(a1, a2) -- Line: 87; upvalues: getLoadingSignal (val); types: a1: number, a2: string
            getLoadingSignal(a1).setPlaytestStatus(a2)
        end,
        clearCompletedStatusForPlaceId = function(a1) -- Line: 91; upvalues: getLoadingSignal (val); types: a1: number
            local v1 = getLoadingSignal(a1)

            if v1.getStatus() ~= "Completed" then
                return
            end

            v1.setAgentStatus("Idle")
            v1.setPlaytestStatus("Idle")
        end,
    }
end