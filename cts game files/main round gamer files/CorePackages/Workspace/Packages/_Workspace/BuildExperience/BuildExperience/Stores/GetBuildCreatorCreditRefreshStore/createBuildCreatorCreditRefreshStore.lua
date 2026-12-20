-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetBuildCreatorCreditRefreshStore.createBuildCreatorCreditRefreshStore
-- Decompile time: 9.05 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorCredit = require(Parent.DataHydration.CreatorCredit)
local LocalUserIdStore = require(Parent.LocalUserIdStore).LocalUserIdStore
local Signals = require(Parent.Signals)
local CreatorCreditConfig = require(BuildExperience.CreatorCreditConfig)

return function(a1)
    -- Line: 16
    -- upvalues: CreatorCredit (val), LocalUserIdStore (val), CreatorCreditConfig (val), Signals (val)
    -- types: a1: table?
    local v1 = a1 or {}
    local getCreditStore = v1.getCreditStore

    if not getCreditStore then
        function getCreditStore() -- Line: 18; upvalues: CreatorCredit (upval)
            return CreatorCredit.getCreatorCreditStore(false)
        end
    end

    local getUserId = v1.getUserId

    if not getUserId then
        getUserId = LocalUserIdStore.getCurrentUserId
    end

    local onUnhide = v1.onUnhide

    if not onUnhide then
        onUnhide = game:GetService("AppLifecycleObserverService").OnUnhide
    end

    local now = v1.now

    if not now then
        function now() -- Line: 23
            return DateTime.now().UnixTimestamp
        end
    end

    local u21 = 0
    local u22 = nil
    local u23 = nil
    local u24 = nil
    local u25 = nil
    local u26 = {}

    local function cancelTimers() -- Line: 33; upvalues: u23 (ref), u24 (ref), u25 (ref)
        if u23 then
            task.cancel(u23)

            u23 = nil
        end

        if u24 then
            task.cancel(u24)

            u24 = nil
        end

        if u25 then
            task.cancel(u25)

            u25 = nil
        end
    end

    local function refresh() -- Line: 48; upvalues: u23 (ref), getUserId (val), getCreditStore (val)
        if u23 then
            return
        end

        local u3 = getUserId(false)
        local u5 = getCreditStore()
        u23 = task.defer(function()
            -- Line: 54
            -- upvalues: u23 (upval), u3 (val), getUserId (upval), u5 (val), getCreditStore (upval)
            u23 = nil

            if u3 == getUserId(false) and u5 == getCreditStore() then
                u5.refreshQuotaSummary():catch(function() -- Line: 59
                end)

                local v1 = assert(u5.refreshTierQuotaSummary, "Model picker requires tier quotas")
                v1("PRODUCT_BUILD", "default")
                v1("PRODUCT_BUILD", "advanced")
            end
        end)
    end

    return {
        acquire = function()
            -- Line: 79
            -- upvalues: u21 (ref), getCreditStore (val), Signals (upval), getUserId (val), u23 (ref), u24 (ref)
            -- upvalues: u25 (ref), u26 (ref), now (val), CreatorCreditConfig (upval), onUnhide (val), refresh (val)
            -- upvalues: u22 (ref)
            u21 = u21 + 1

            if u21 == 1 then
                local u4 = getCreditStore()
                local u5 = nil
                local u9 = Signals.createEffect(function(a1)
                    -- Line: 84
                    -- upvalues: getUserId (upval), u5 (ref), u23 (upval), u24 (upval), u25 (upval), u26 (upval)
                    -- upvalues: u4 (val), now (upval), CreatorCreditConfig (upval), getCreditStore (upval)
                    local nextResetEligibleTime, scheduleReset, v1, v2
                    local v3 = getUserId(a1)

                    if v3 ~= u5 then
                        if u23 then
                            task.cancel(u23)

                            u23 = nil
                        end

                        if u24 then
                            task.cancel(u24)

                            u24 = nil
                        end

                        if u25 then
                            task.cancel(u25)

                            u25 = nil
                        end

                        u26 = {}
                        u5 = v3
                    end

                    if u25 then
                        task.cancel(u25)

                        u25 = nil
                    end

                    local u68 = {}
                    local v4 = {"default", "advanced"}
                    local v5 = nil
                    local v6 = nil

                    for i, j in v4, v5, v6 do
                        v2 = assert(u4.getTierQuotaSummarySignals, "Model picker requires tier quotas")("PRODUCT_BUILD", j).data(a1)
                        nextResetEligibleTime = if not v2 then nil else v2.nextResetEligibleTime

                        if typeof(nextResetEligibleTime) == "string" and nextResetEligibleTime ~= "" then
                            v1 = DateTime.fromIsoDate(nextResetEligibleTime)

                            if v1 then
                                u68[nextResetEligibleTime] = v1.UnixTimestamp
                            end
                        end
                    end

                    function scheduleReset()
                        -- Line: 110
                        -- upvalues: u68 (val), u26 (upval), u25 (upval), now (upval), CreatorCreditConfig (upval)
                        -- upvalues: scheduleReset (val), u23 (upval), getUserId (upval), getCreditStore (upval)
                        local v1 = nil
                        local v2 = nil
                        local v3 = nil
                        local v4 = nil

                        for i, j in u68, v3, v4 do
                            if not u26[i] then
                                if v1 == nil or j < v1 then
                                    v1 = j
                                    v2 = i
                                end
                            end
                        end

                        if v1 and v2 then
                            local u14 = v2
                            u25 = task.delay(
                                math.max(1, v1 - now() + CreatorCreditConfig.FIntResetRefreshBufferSeconds),
                                function()
                                    -- Line: 123
                                    -- upvalues: u25 (upval), u26 (upval), u14 (val), scheduleReset (upval), u23 (upval)
                                    -- upvalues: getUserId (upval), getCreditStore (upval)
                                    u25 = nil
                                    u26[u14] = true

                                    scheduleReset()

                                    if u23 then
                                        return
                                    end

                                    local u9 = getUserId(false)
                                    local u11 = getCreditStore()
                                    u23 = task.defer(function()
                                        -- Line: 54
                                        -- upvalues: u23 (upval), u9 (val), getUserId (upval), u11 (val)
                                        -- upvalues: getCreditStore (upval)
                                        u23 = nil

                                        if u9 == getUserId(false) and u11 == getCreditStore() then
                                            u11.refreshQuotaSummary():catch(function() -- Line: 59
                                            end)

                                            local v1 = assert(u11.refreshTierQuotaSummary, "Model picker requires tier quotas")
                                            v1("PRODUCT_BUILD", "default")
                                            v1("PRODUCT_BUILD", "advanced")
                                        end
                                    end)
                                end
                            )
                        end
                    end

                    scheduleReset()
                end)
                local u14 = onUnhide:Connect(refresh)

                function u22() -- Line: 135; upvalues: u14 (val), u9 (val), u23 (upval), u24 (upval), u25 (upval)
                    u14:Disconnect()
                    u9()

                    if u23 then
                        task.cancel(u23)

                        u23 = nil
                    end

                    if u24 then
                        task.cancel(u24)

                        u24 = nil
                    end

                    if u25 then
                        task.cancel(u25)

                        u25 = nil
                    end
                end
            end

            local u16 = false

            return function() -- Line: 142; upvalues: u16 (ref), u21 (upval), u22 (upval)
                if u16 then
                    return
                end

                u16 = true
                u21 = u21 - 1

                if u21 == 0 and u22 then
                    u22()

                    u22 = nil
                end
            end
        end,
        refresh = refresh,
        settled = function()
            -- Line: 66
            -- upvalues: u24 (ref), getUserId (val), CreatorCreditConfig (upval), u23 (ref), getCreditStore (val)
            if u24 then
                task.cancel(u24)
            end

            local u6 = getUserId(false)
            u24 = task.delay(
                CreatorCreditConfig.FIntPostTurnRefreshDelaySeconds,
                function()
                    -- Line: 71
                    -- upvalues: u24 (upval), u6 (val), getUserId (upval), u23 (upval), getCreditStore (upval)
                    u24 = nil

                    if u6 == getUserId(false) then
                        if u23 then
                            return
                        end

                        local u8 = getUserId(false)
                        local u10 = getCreditStore()
                        u23 = task.defer(function()
                            -- Line: 54
                            -- upvalues: u23 (upval), u8 (val), getUserId (upval), u10 (val), getCreditStore (upval)
                            u23 = nil

                            if u8 == getUserId(false) and u10 == getCreditStore() then
                                u10.refreshQuotaSummary():catch(function() -- Line: 59
                                end)

                                local v1 = assert(u10.refreshTierQuotaSummary, "Model picker requires tier quotas")
                                v1("PRODUCT_BUILD", "default")
                                v1("PRODUCT_BUILD", "advanced")
                            end
                        end)
                    end
                end
            )
        end,
    }
end