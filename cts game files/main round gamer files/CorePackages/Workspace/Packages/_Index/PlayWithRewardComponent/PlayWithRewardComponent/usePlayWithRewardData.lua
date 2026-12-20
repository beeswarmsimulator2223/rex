-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PlayWithRewardComponent.PlayWithRewardComponent.usePlayWithRewardData
-- Decompile time: 3.64 ms

local AdService = game:GetService("AdService")
local ExperienceService = game:GetService("ExperienceService")
local PlayWithRewardComponent = script:FindFirstAncestor("PlayWithRewardComponent")
local FetchPlayWithRewardState = require(PlayWithRewardComponent.FetchPlayWithRewardState)
local shouldRenderPlayWithRewardBanner = require(PlayWithRewardComponent.shouldRenderPlayWithRewardBanner)
local Parent = PlayWithRewardComponent.Parent
local PlayWithRewardState = require(Parent.PlayWithRewardState)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local FFlagPlayWithRewardClearOnExperienceLeave = (require(Parent.SharedFlags)).FFlagPlayWithRewardClearOnExperienceLeave
local SetPlayWithRewardState = PlayWithRewardState.SetPlayWithRewardState
local useSelector = RoactUtils.Hooks.RoactRodux.useSelector
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch

return function(a1)
    -- Line: 30
    -- upvalues: useSelector (val), useDispatch (val), FFlagPlayWithRewardClearOnExperienceLeave (val), React (val)
    -- upvalues: FetchPlayWithRewardState (val), AdService (val), ExperienceService (val), SetPlayWithRewardState (val)
    -- upvalues: shouldRenderPlayWithRewardBanner (val)
    -- types: a1: table
    local universeId = a1.universeId
    local shouldFetch = a1.shouldFetch
    local u5 = useSelector(function(a1) -- Line: 34; upvalues: universeId (val)
        if a1.PlayWithRewardState and a1.PlayWithRewardState.universeId == universeId then
            return a1.PlayWithRewardState
        end

        return nil
    end)
    local u8 = useSelector(function(a1) -- Line: 40
        return a1.LocalUserId
    end)
    local u10 = useDispatch()
    local u17 = nil

    if FFlagPlayWithRewardClearOnExperienceLeave then
        u17 = React.useRef(false)
    end

    local onFetchDispatched = a1.onFetchDispatched
    local v1 = {shouldFetch, universeId, u8, u5, u10, onFetchDispatched}

    React.useEffect(
        function()
            -- Line: 51
            -- upvalues: FFlagPlayWithRewardClearOnExperienceLeave (upval), shouldFetch (val), u17 (ref), u8 (val)
            -- upvalues: u5 (val), universeId (val), onFetchDispatched (val), u10 (val)
            -- upvalues: FetchPlayWithRewardState (upval), AdService (upval)
            local v1

            if not FFlagPlayWithRewardClearOnExperienceLeave then
                if not shouldFetch then
                    return
                end

                v1 = tonumber(u8)

                if not v1 then
                    return
                end

                if u5 and u5.universeId == universeId then
                    return
                end

                if onFetchDispatched then
                    onFetchDispatched()
                end

                u10(FetchPlayWithRewardState(AdService, universeId, v1)):catch(function() -- Line: 74
                end)

                return
            end

            if not shouldFetch and not u17.current then
                return
            end

            if u17.current then
                u17.current = false
            end

            v1 = tonumber(u8)

            if not v1 then
                return
            end

            if u5 and u5.universeId == universeId then
                return
            end

            if onFetchDispatched then
                onFetchDispatched()
            end

            u10(FetchPlayWithRewardState(AdService, universeId, v1)):catch(function() -- Line: 74
            end)
        end,
        v1
    )

    v1 = {u10}
    React.useEffect(
        function()
            -- Line: 77
            -- upvalues: FFlagPlayWithRewardClearOnExperienceLeave (upval), ExperienceService (upval), u17 (ref)
            -- upvalues: u10 (val), SetPlayWithRewardState (upval)
            local u7 = nil

            if FFlagPlayWithRewardClearOnExperienceLeave then
                u7 = ExperienceService:RegisterForExperienceLeave(function()
                    -- Line: 80
                    -- upvalues: u17 (upval), u10 (upval), SetPlayWithRewardState (upval)
                    u17.current = true
                    u10(SetPlayWithRewardState("", "", false, nil))
                end)
            end

            return function() -- Line: 85; upvalues: u10 (upval), SetPlayWithRewardState (upval), u7 (ref)
                u10(SetPlayWithRewardState("", "", false, nil))

                if u7 then
                    u7:Disconnect()
                end
            end
        end,
        v1
    )

    local v2 = false

    if u5 then
        local flowId = u5.flowId
        local universeId_2 = u5.universeId
        local adData = u5.adData
        local isAdDataExpected = false

        if flowId ~= "" then
            isAdDataExpected = u5.isAdDataExpected
        end

        v2 = isAdDataExpected
            or shouldRenderPlayWithRewardBanner(universeId, flowId, universeId_2, adData)
    end

    return {playWithRewardData = u5, showPlayWithReward = v2}
end