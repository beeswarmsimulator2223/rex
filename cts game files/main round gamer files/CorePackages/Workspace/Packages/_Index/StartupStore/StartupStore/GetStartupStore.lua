-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.StartupStore.StartupStore.GetStartupStore
-- Decompile time: 5.33 ms

local Parent = script:FindFirstAncestor("StartupStore").Parent
local Signals = require(Parent.Signals)
local SignalsExperimental = require(Parent.SignalsExperimental)
local RetrievalStatus = require(Parent.Http).Enum.RetrievalStatus

local function isRetrievalStatus(a1) -- Line: 27; upvalues: RetrievalStatus (val)
    local v1 = true

    if a1 ~= RetrievalStatus.NotStarted then
        v1 = true

        if a1 ~= RetrievalStatus.Fetching then
            v1 = true

            if a1 ~= RetrievalStatus.Failed then
                v1 = a1 == RetrievalStatus.Done
            end
        end
    end

    return v1
end

local function joinRetrievalStatus(a1, a2)
    -- Line: 34
    -- upvalues: RetrievalStatus (val)
    -- types: a1: string?, a2: string?
    local v1 = true

    if a1 ~= RetrievalStatus.NotStarted then
        v1 = true

        if a1 ~= RetrievalStatus.Fetching then
            v1 = true

            if a1 ~= RetrievalStatus.Failed then
                v1 = a1 == RetrievalStatus.Done
            end
        end
    end

    local v2 = if v1 then a1 else nil
    v1 = true

    if a2 ~= RetrievalStatus.NotStarted then
        v1 = true

        if a2 ~= RetrievalStatus.Fetching then
            v1 = true

            if a2 ~= RetrievalStatus.Failed then
                v1 = a2 == RetrievalStatus.Done
            end
        end
    end

    local v3 = if v1 then a2 else nil

    if v2 == nil then
        return v3
    end

    if v3 == nil then
        return v2
    end

    if v2 ~= RetrievalStatus.Failed and v3 ~= RetrievalStatus.Failed then
        if v2 == RetrievalStatus.NotStarted and v3 == RetrievalStatus.NotStarted then
            return RetrievalStatus.NotStarted
        end

        if v2 == RetrievalStatus.Done and v3 == RetrievalStatus.Done then
            return RetrievalStatus.Done
        end

        return RetrievalStatus.Fetching
    end

    return RetrievalStatus.Failed
end

local function defaultGamesPageDataStatus() -- Line: 59; upvalues: RetrievalStatus (val)
    return {isRefreshFetch = false, status = RetrievalStatus.NotStarted}
end

return Signals.createComputed(function()
    -- Line: 66
    -- upvalues: Signals (val), RetrievalStatus (val), joinRetrievalStatus (val), SignalsExperimental (val)
    local v1, u4 = Signals.createSignal(true)
    local u9, u10 = Signals.createSignal(RetrievalStatus.NotStarted)
    local u16, u17 = Signals.createSignal({isRefreshFetch = false, status = RetrievalStatus.NotStarted})
    local u22, u23 = Signals.createSignal(RetrievalStatus.NotStarted)

    return {
        getPreloading = v1,
        getHomePageDataStatus = u9,
        getGamesPageDataStatus = u16,
        getFetchHomePageDataStatusAll = u22,
        getAppLoadingStarted = Signals.createComputed(function(a1)
            -- Line: 82
            -- upvalues: u16 (val), u9 (val), u22 (val), joinRetrievalStatus (upval), RetrievalStatus (upval)
            local status = (u16(a1)).status
            local v1 = u9(a1)
            local v2 = u22(a1)

            return (joinRetrievalStatus(joinRetrievalStatus(status, v1), v2))
                ~= RetrievalStatus.NotStarted
        end),
        setPreloading = u4,
        setHomePageDataStatus = u10,
        setGamesPageDataStatus = function(a1, a2) -- Line: 75; upvalues: u17 (val); types: a1: string, a2: boolean?
            u17({status = a1, isRefreshFetch = a2 or false})
        end,
        setFetchHomePageDataStatusAll = u23,
        reset = function()
            -- Line: 93
            -- upvalues: SignalsExperimental (upval), u4 (val), u10 (val), RetrievalStatus (upval), u17 (val), u23 (val)
            SignalsExperimental.batch(function()
                -- Line: 94
                -- upvalues: u4 (upval), u10 (upval), RetrievalStatus (upval), u17 (upval), u23 (upval)
                u4(true)
                u10(RetrievalStatus.NotStarted)
                u17({isRefreshFetch = false, status = RetrievalStatus.NotStarted})
                u23(RetrievalStatus.NotStarted)
            end)
        end,
    }
end)