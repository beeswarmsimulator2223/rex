-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetAdsCampaignDeepLinkStore.createAdsCampaignDeepLinkStore
-- Decompile time: 13.42 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Signals = require(Parent.Signals)
local createSessionScopedSignal = require(Parent.SignalsUtils).createSessionScopedSignal

require(Parent.DataHydration.AdCampaignEligibility)

local canCreateCampaign = require(BuildExperience.Components.Ads.adCampaignEligibilityUtils).canCreateCampaign
require(BuildExperience.Telemetry.sendBuildExperienceEvent)

local FFlagBuildAdsNotificationRouting = (require(Parent.SharedFlags)).FFlagBuildAdsNotificationRouting

return function()
    -- Line: 45
    -- upvalues: createSessionScopedSignal (val), Signals (val), FFlagBuildAdsNotificationRouting (val)
    -- upvalues: canCreateCampaign (val)
    local u0 = {}
    local u3, u4 = createSessionScopedSignal(nil)
    local idle, idle_2 = createSessionScopedSignal("idle")
    local u11, u12 = createSessionScopedSignal(function() -- Line: 51
        return {}
    end)
    local u15, u16 = createSessionScopedSignal(nil)

    return {
        getRequest = u3,
        getStatus = idle,
        hasVisibleChat = function(a1) -- Line: 298; upvalues: u0 (val)
            local v1

            for i in u0 do
                v1 = i(false)

                if v1 ~= nil and v1.isPageVisible and v1.universeId == a1 then
                    return true
                end
            end

            return false
        end,
        begin = function(a1, a2) -- Line: 307; upvalues: u11 (val), u12 (val), idle_2 (val), u4 (val)
            local v1 = u11(false)

            if v1[a1] then
                return false
            end

            local v2 = table.clone(v1)
            v2[a1] = true

            u12(v2)
            idle_2(if a2 == nil then "idle" else "pending")

            u4(
                if a2 == nil then nil else {id = a1, universeId = a2, expiresAt = os.clock() + 10}
            )

            return true
        end,
        claim = function(a1) -- Line: 57; upvalues: u3 (val), u15 (val), u16 (val); types: a1: string
            local v1 = u3(false)

            if v1 ~= nil and v1.id == a1 and u15(false) ~= a1 then
                u16(a1)
                return true
            end

            return false
        end,
        finish = function(a1) -- Line: 66; upvalues: u3 (val), idle (val), idle_2 (val), u4 (val); types: a1: string
            local v1 = u3(false)

            if v1 ~= nil and v1.id == a1 then
                local v2 = idle(false)

                if v2 == "pending" or v2 == "refreshing" then
                    idle_2("cancelled")
                end

                u4(nil)
            end
        end,
        createChat = function()
            -- Line: 77
            -- upvalues: createSessionScopedSignal (upval), Signals (upval), FFlagBuildAdsNotificationRouting (upval)
            -- upvalues: u0 (val), u3 (val), idle_2 (val), idle (val), u4 (val), u15 (val), u16 (val)
            -- upvalues: canCreateCampaign (upval)
            local u2, u3_2 = createSessionScopedSignal(nil)
            local v1, u8 = Signals.createSignal(0)
            local u11, u12 = createSessionScopedSignal(nil)
            local u15_2, u16_2 = createSessionScopedSignal(nil)

            return {
                getScopeRevision = v1,
                updateScope = function(a1, a2, a3, a4)
                    -- Line: 86
                    -- upvalues: u2 (val), u11 (val), u15_2 (val), u16_2 (val), u12 (val), u8 (val), u3_2 (val)
                    -- types: a1: number?, a2: string?, a3: boolean, a4: boolean?
                    local v1 = u2(false)
                    local v2 = {universeId = a1, sessionId = a2, isPageVisible = a3, canPresent = a4}

                    if v1 ~= nil then
                        local v3 = true

                        if v1.universeId == a1 then
                            v3 = v1.sessionId ~= a2
                        end

                        if not v3 and v1.isPageVisible == a3 and v1.canPresent == a4 then
                            return
                        end

                        if v3 then
                            local v4 = false

                            if v1.universeId == a1 then
                                if v1.sessionId == nil then
                                    v4 = false

                                    if a2 ~= nil then
                                        v4 = false

                                        if a2 ~= "" then
                                            v4 = u11(false) ~= nil
                                        end
                                    end
                                else
                                    v4 = false

                                    if v1.sessionId == "" then
                                        v4 = false

                                        if a2 ~= nil then
                                            v4 = false

                                            if a2 ~= "" then
                                                v4 = u11(false) ~= nil
                                            end
                                        end
                                    end
                                end
                            end

                            if not v4 then
                                u12(nil)

                                u8(function(a1) -- Line: 126
                                    return a1 + 1
                                end)
                            else
                                local v5 = u15_2(false)

                                if v5 ~= nil
                                    and v5.universeId == a1
                                    and v5.sessionId == v1.sessionId then
                                    u16_2(v2)
                                end
                            end
                        end
                    end

                    u3_2(v2)
                end,
                connect = function(a1, a2, a3)
                    -- Line: 135
                    -- upvalues: FFlagBuildAdsNotificationRouting (upval), u0 (upval), u2 (val), u3 (upval)
                    -- upvalues: idle_2 (upval), idle (upval), u4 (upval), Signals (upval), u15 (upval), u16 (upval)
                    -- upvalues: canCreateCampaign (upval), u12 (val)
                    -- types: a3: function
                    if FFlagBuildAdsNotificationRouting then
                        u0[u2] = true
                    end

                    local u7 = nil
                    local u8 = nil
                    local u9 = nil
                    local u10 = false
                    local u11 = nil
                    local u12_2 = nil

                    local function complete(a1)
                        -- Line: 150
                        -- upvalues: u7 (ref), u12_2 (ref), u11 (ref), u3 (upval), idle_2 (upval), idle (upval)
                        -- upvalues: u4 (upval), a2 (val)
                        -- types: a1: string
                        local v1 = u7

                        if v1 == nil then
                            return false
                        end

                        u7 = nil

                        if u12_2 ~= nil then
                            task.cancel(u12_2)

                            u12_2 = nil
                        end

                        if u11 ~= nil then
                            task.cancel(u11)

                            u11 = nil
                        end

                        local v2 = u3(false)
                        local v3 = if v2 == nil or v2.id ~= v1.id then
                            "cancelled"
                        else
                            if a1 ~= "eligible" then
                                a1
                            else
                                if not (v1.expiresAt <= (os.clock())) then a1 else "timeout"

                        if v2 ~= nil and v2.id == v1.id then
                            idle_2(v3)

                            local id = v1.id
                            local v4 = u3(false)

                            if v4 ~= nil and v4.id == id then
                                local v5 = idle(false)

                                if v5 == "pending" or v5 == "refreshing" then
                                    idle_2("cancelled")
                                end

                                u4(nil)
                            end
                        end

                        a2(
                            "AD_CAMPAIGN_DEEP_LINK_ELIGIBILITY",
                            {universeId = v1.universeId},
                            {requestId = v1.id, outcome = v3}
                        )

                        return v3 == "eligible"
                    end

                    local u20 = Signals.createEffect(function(a1_2)
                        -- Line: 181
                        -- upvalues: u3 (upval), u2 (upval), u7 (ref), complete (val), a1 (val), u15 (upval)
                        -- upvalues: u16 (upval), u8 (ref), u9 (ref), u10 (ref), idle_2 (upval), u11 (ref)
                        -- upvalues: FFlagBuildAdsNotificationRouting (upval), u12_2 (ref), canCreateCampaign (upval)
                        -- upvalues: a3 (val), u12 (upval), a2 (val)
                        local u3_2 = u3(a1_2)
                        local v1 = u2(a1_2)
                        local isPageVisible = false

                        if v1 ~= nil then
                            isPageVisible = v1.isPageVisible

                            if isPageVisible then
                                isPageVisible = false

                                if u3_2 ~= nil then
                                    isPageVisible = v1.universeId == u3_2.universeId
                                end
                            end
                        end

                        if u7 ~= nil then
                            if not isPageVisible or u3_2 == nil or u3_2.id ~= u7.id then
                                complete("cancelled")
                            end
                        end

                        if isPageVisible and u3_2 ~= nil then
                            local v2
                            local v3 = a1.getEligibility(u3_2.universeId)
                            local v4 = v3.data(a1_2)
                            local v5 = v3.status(a1_2)

                            if u7 ~= nil then
                                if v5 == "NotReady" then
                                    u10 = true
                                    return
                                end

                                if v5 == "Ready" then
                                    if u9 == "Ready" and v4 == u8 then
                                        return
                                    end

                                    if FFlagBuildAdsNotificationRouting
                                        and v1 ~= nil
                                        and v1.canPresent == false
                                        and canCreateCampaign(v4) then
                                        return
                                    end

                                    v2 = complete

                                    if v2(if not canCreateCampaign(v4) then "ineligible" else "eligible")
                                        and a3(v4) then
                                        u12(u3_2.id)

                                        a2(
                                            "AD_CAMPAIGN_DEEP_LINK_PRESENTED",
                                            {universeId = u3_2.universeId},
                                            {requestId = u3_2.id}
                                        )

                                        return
                                    end

                                    return
                                end

                                if v5 == "Failed" then
                                    if u9 ~= "Failed" or u10 then
                                        complete("failed")
                                    end
                                end

                                return
                            end

                            local id = u3_2.id
                            local v6 = u3(false)

                            if v6 == nil or v6.id ~= id then
                                v2 = false
                            elseif u15(false) ~= id then
                                u16(id)

                                v2 = true
                            else
                                v2 = false
                            end

                            if not v2 then
                                return
                            end

                            u7 = u3_2
                            u8 = v4
                            u9 = v5
                            u10 = v5 == "NotReady"
                            v2 = u3_2.expiresAt - os.clock()

                            if v2 <= 0 then
                                complete("timeout")
                                return
                            end

                            idle_2("refreshing")

                            u11 = task.delay(
                                v2,
                                function() -- Line: 212; upvalues: u11 (upval), complete (upval)
                                    u11 = nil
                                    complete("timeout")
                                end
                            )

                            if FFlagBuildAdsNotificationRouting then
                                u12_2 = task.defer(function()
                                    -- Line: 218
                                    -- upvalues: u12_2 (upval), u7 (upval), u3_2 (val), a1 (upval), u10 (upval)
                                    u12_2 = nil

                                    if u7 ~= nil and u7.id == u3_2.id then
                                        local v1 = a1.fetchEligibility(u3_2.universeId)
                                        u10 = u10 or v1.status(false) == "NotReady"
                                    end
                                end)
                                return
                            end

                            local v7 = a1.fetchEligibility(u3_2.universeId)
                            u10 = u10 or v7.status(false) == "NotReady"
                        end
                    end)

                    return function() -- Line: 263; upvalues: u0 (upval), u2 (upval), u20 (val), complete (val)
                        u0[u2] = nil
                        u20()
                        complete("cancelled")
                    end
                end,
                clearPresentedRequest = function() -- Line: 274; upvalues: u12 (val)
                    u12(nil)
                end,
                getPresentedRequestId = function() -- Line: 277; upvalues: u11 (val)
                    return u11(false)
                end,
                startCreate = function() -- Line: 280; upvalues: u16_2 (val), u2 (val)
                    u16_2(u2(false))
                end,
                finishCreate = function() -- Line: 283; upvalues: u15_2 (val), u2 (val), u16_2 (val)
                    local v1 = u15_2(false)
                    local v2 = u2(false)

                    u16_2(nil)

                    local v3 = false

                    if v1 ~= nil then
                        v3 = false

                        if v2 ~= nil then
                            v3 = false

                            if v1.universeId == v2.universeId then
                                v3 = v1.sessionId == v2.sessionId
                            end
                        end
                    end

                    return v3
                end,
            }
        end,
        reset = function() -- Line: 325; upvalues: u4 (val), idle_2 (val), u12 (val), u16 (val)
            u4(nil)
            idle_2("idle")
            u12({})
            u16(nil)
        end,
    }
end