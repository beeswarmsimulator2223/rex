-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameDetail.GameDetail.ExperienceDetailsPage.ExperienceDetailsPrefetch
-- Decompile time: 6.02 ms

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TelemetryService = game:GetService("TelemetryService")
local Parent = script:FindFirstAncestor("GameDetail").Parent
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DataStatus = require(Parent.DataHydration).DataStatus
local SduiSharedUtilities = require(Parent.SduiSharedUtilities)
local getSduiApiStore = SduiSharedUtilities.getSduiApiStore
local UrlBuilder = require(Parent.UrlBuilder).UrlBuilder
local buildExperienceDetailsPageRequest = require(script.Parent.buildExperienceDetailsPageRequest)
local getExperienceDetailsPageKey = require(script.Parent.getExperienceDetailsPageKey)
local FFlagLuaAppEdpPrefetch = require(Parent.SharedFlags).FFlagLuaAppEdpPrefetch
local u56 = game:DefineFastInt("LuaAppEdpPrefetchIdleWaitSeconds", 15)
local u57 = {
    eventName = "EdpPrefetchOutlivedFetchTimeout",
    description = "A prefetched EDP response finished waiting for idle after the SDUI store's fetch timeout",
    throttlingPercentage = 10000,
    lastUpdated = {26, 12, 2},
    backends = {"EventIngest"},
}
local u64 = {}

local function readAccount() -- Line: 65; upvalues: Players (val), getSduiApiStore (val)
    local LocalPlayer = Players.LocalPlayer
    local getAccountGeneration = getSduiApiStore().getAccountGeneration
    local UserId = if LocalPlayer == nil then nil else LocalPlayer.UserId

    if getAccountGeneration ~= nil then
        return UserId, (getAccountGeneration(false))
    end

    return UserId, nil
end

return {
    prefetchExperienceDetailsPage = function(a1, a2)
        -- Line: 80
        -- upvalues: FFlagLuaAppEdpPrefetch (val), getSduiApiStore (val), getExperienceDetailsPageKey (val), u64 (val)
        -- upvalues: SduiSharedUtilities (val), AppPage (val), buildExperienceDetailsPageRequest (val), UrlBuilder (val)
        -- upvalues: Players (val), u56 (val), RunService (val), TelemetryService (val), u57 (val)
        -- types: a1: string, a2: function?
        local v1

        if not FFlagLuaAppEdpPrefetch then
            return nil
        end

        local v2 = getSduiApiStore()
        local u8 = getExperienceDetailsPageKey(a1)

        if v2.isInFlight(u8) then
            return nil
        end

        _, v1 = v2.getData(u8)

        if not v1 then
            return nil
        end

        local u18 = {}

        local function waitsForHome() -- Line: 95; upvalues: u64 (upval), u8 (val), u18 (val)
            return u64[u8] == u18
        end

        local v3 = buildExperienceDetailsPageRequest(a1, (SduiSharedUtilities.SduiLoadTimer.createLoadTimer(AppPage.ExperienceDetail)))
        v3.url = UrlBuilder.addQueryString(
            v3.url,
            {prefetch = "true"}
        )
        local apiProto = v3.apiProto
        local u37 = os.clock()
        local LocalPlayer = Players.LocalPlayer
        local getAccountGeneration = getSduiApiStore().getAccountGeneration
        local UserId = if LocalPlayer == nil then nil else LocalPlayer.UserId
        local u50 = if getAccountGeneration == nil then nil else getAccountGeneration(false)

        local function assertSameAccount()
            -- Line: 111
            -- upvalues: Players (upval), getSduiApiStore (upval), UserId (val), u50 (val)
            local LocalPlayer = Players.LocalPlayer
            local getAccountGeneration = getSduiApiStore().getAccountGeneration
            local UserId_2 = if LocalPlayer == nil then nil else LocalPlayer.UserId
            local v1 = if getAccountGeneration == nil then nil else getAccountGeneration(false)

            if UserId_2 ~= UserId or v1 ~= u50 then
                error("EDP prefetch: the account changed while the response waited for idle")
            end
        end

        v3.apiProto = {
            decode = function(a1)
                -- Line: 118
                -- upvalues: u56 (upval), a2 (val), u64 (upval), u8 (val), u18 (val), RunService (upval), u37 (val)
                -- upvalues: SduiSharedUtilities (upval), TelemetryService (upval), u57 (upval), Players (upval)
                -- upvalues: getSduiApiStore (upval), UserId (val), u50 (val), apiProto (val)
                -- types: a1: buffer
                local v1 = os.clock()
                local v2 = v1 + u56

                while a2 ~= nil do
                    if not (u64[u8] == u18) or a2() or not (os.clock() < v2) then
                        break
                    end

                    RunService.Heartbeat:Wait()
                end

                local v3 = os.clock()
                local v4 = v3 - u37

                if SduiSharedUtilities.SduiRetryPolicy.getFetchTimeoutSec() < v4 then
                    v4 = TelemetryService
                    local v5 = {
                        customFields = {
                            requestSeconds = v1 - u37,
                            idleWaitSeconds = v3 - v1,
                            reachedIdleWaitLimit = tostring(v2 <= v3),
                        },
                        standardizedFields = {Enum.TelemetryStandardizedField.AddOsInfo},
                    }

                    v4:LogEvent(u57, v5)
                end

                local LocalPlayer = Players.LocalPlayer
                local getAccountGeneration = getSduiApiStore().getAccountGeneration
                local UserId_2 = if LocalPlayer == nil then nil else LocalPlayer.UserId
                local v6 = if getAccountGeneration == nil then nil else getAccountGeneration(false)

                if UserId_2 ~= UserId or v6 ~= u50 then
                    error("EDP prefetch: the account changed while the response waited for idle")
                end

                v4 = apiProto.decode(a1)

                if u64[u8] == u18 then
                    RunService.Heartbeat:Wait()

                    local LocalPlayer_2 = Players.LocalPlayer
                    local getAccountGeneration_2 = getSduiApiStore().getAccountGeneration
                    local UserId_3 = if LocalPlayer_2 == nil then nil else LocalPlayer_2.UserId
                    local v7 = if getAccountGeneration_2 == nil then nil else getAccountGeneration_2(false)

                    if UserId_3 ~= UserId or v7 ~= u50 then
                        error("EDP prefetch: the account changed while the response waited for idle")
                    end
                end

                return v4
            end,
            jsonDecode = apiProto.jsonDecode,
        }
        local v4 = v2.fetchIfNeeded(v3)

        if v2.isInFlight(u8) then
            u64[u8] = u18
        end

        return v4
    end,
    takePrefetchStatus = function(a1) -- Line: 46; upvalues: u64 (val), getSduiApiStore (val), DataStatus (val); types: a1: string
        if u64[a1] == nil then
            return "miss"
        end

        u64[a1] = nil
        local v1 = getSduiApiStore()

        if v1.isInFlight(a1) then
            return "pending"
        end

        local v2, v3 = v1.getData(a1)

        if (v2.status(false)) == DataStatus.Failed then
            return "failed"
        end

        if v3 then
            return "miss"
        end

        return "hit"
    end,
}