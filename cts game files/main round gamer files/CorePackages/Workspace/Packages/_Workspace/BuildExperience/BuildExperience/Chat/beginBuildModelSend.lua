-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Chat.beginBuildModelSend
-- Decompile time: 12.73 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local FFlagBuildExperienceAdvancedPreviewSpecs = require(Parent.SharedFlags).FFlagBuildExperienceAdvancedPreviewSpecs

require(Parent.DataHydration.CreatorCredit)
require(BuildExperience.Stores.GetBuildModelSelectionStore.createBuildModelSelectionStore)

local chatConstants = require(script.Parent.chatConstants)
local FFlagBuildExperiencePaywallBlockTelemetry = require(BuildExperience.Flags.FFlagBuildExperiencePaywallBlockTelemetry)

local function withModelTier(a1, a2) -- Line: 33
    local v1 = {
        modelTier = if a1 == nil then a2 else if a1.modelTier == nil then a2 else a1.modelTier,
    }
    v1.requiredRobux = if a1 == nil then nil else a1.requiredRobux
    v1.availableRobux = if a1 == nil then nil else a1.availableRobux

    return v1
end

local function isAvailable(a1, a2) -- Line: 44
    if a1 == nil then
        return a2 == "default"
    end

    for i, j in a1.available do
        if j.id == a2 then
            return true
        end
    end

    return false
end

local function awaitRefreshedQuota(a1, a2, a3) -- Line: 60; upvalues: chatConstants (val); types: a3: function
    local getTierQuotaSummarySignals = a1.getTierQuotaSummarySignals
    local refreshTierQuotaSummary = a1.refreshTierQuotaSummary

    if getTierQuotaSummarySignals ~= nil and refreshTierQuotaSummary ~= nil then
        local v1, v2
        local v3 = getTierQuotaSummarySignals("PRODUCT_BUILD", a2).data(false)
        local v4 = refreshTierQuotaSummary("PRODUCT_BUILD", a2)
        local v5 = os.clock() + chatConstants.CAS_RPC_TIMEOUT_SECONDS

        while a3() do
            if not (os.clock() < v5) then
                break
            end

            v1 = v4.status(false)

            if v1 == "Failed" then
                return nil
            end

            v2 = v4.data(false)

            if v1 == "Ready" and v2 ~= nil and v2 ~= v3 then
                return v2
            end

            task.wait()
        end

        return nil
    end

    return nil
end

return function(a1, a2, a3, a4)
    -- Line: 87
    -- upvalues: FFlagBuildExperienceAdvancedPreviewSpecs (val), CreatorAgentChat (val)
    -- upvalues: FFlagBuildExperiencePaywallBlockTelemetry (val), awaitRefreshedQuota (val), withModelTier (val)
    -- types: a4: table?
    if a1 == nil then
        return nil
    end

    local u6 = a1.acquireLock()

    if u6 == nil then
        return nil
    end

    local isSelected = false

    if a4 ~= nil then
        isSelected = a4.isSelected
    end

    local v1 = if not FFlagBuildExperienceAdvancedPreviewSpecs then
        "default"
    else
        if a4 == nil then
            "default"
        else
            if a4.previewSpecName ~= "build-on-mobile-advanced" then "default" else "advanced"
    local u38 = CreatorAgentChat.captureSendConfiguration(if not isSelected then assert((a1.getSelection(false))).intendedTier else v1, a3)
    local u39 = false
    local u40 = false
    local u41 = nil
    local u42 = nil

    local function isCurrent() -- Line: 115; upvalues: u39 (ref), a1 (val), u41 (ref), u42 (ref)
        local v1 = not u39

        if v1 then
            v1 = false

            if a1.getSelection(false) ~= nil then
                v1 = true

                if u41 ~= nil then
                    v1 = u41.getCasSessionId() == u42
                end
            end
        end

        return v1
    end

    return {
        prepare = function(a1_2)
            -- Line: 130
            -- upvalues: u40 (ref), u39 (ref), a1 (val), u41 (ref), u42 (ref), u38 (val), u6 (val)
            -- upvalues: FFlagBuildExperiencePaywallBlockTelemetry (upval), isSelected (val)
            -- upvalues: awaitRefreshedQuota (upval), a2 (val), isCurrent (val), CreatorAgentChat (upval)
            -- upvalues: withModelTier (upval)
            assert(not u40, "A model send attempt can only prepare once")

            u40 = true
            local v1 = not u39

            if v1 then
                v1 = false

                if a1.getSelection(false) ~= nil then
                    v1 = true

                    if u41 ~= nil then
                        v1 = u41.getCasSessionId() == u42
                    end
                end
            end

            if not v1 then
                return nil, nil
            end

            if a1_2.getCasSessionId() == nil then
                a1.restoreTier(u38.tier)
            end

            local v2, v3 = a1_2.prepareSession({
                sendConfiguration = u38,
                isCancelled = function() -- Line: 143; upvalues: u39 (upval), a1 (upval), u41 (upval), u42 (upval)
                    local v1 = not u39

                    if v1 then
                        v1 = false

                        if a1.getSelection(false) ~= nil then
                            v1 = true

                            if u41 ~= nil then
                                v1 = u41.getCasSessionId() == u42
                            end
                        end
                    end

                    return not v1
                end,
            })
            local v4 = not u39

            if v4 then
                v4 = false

                if a1.getSelection(false) ~= nil then
                    v4 = true

                    if u41 ~= nil then
                        v4 = u41.getCasSessionId() == u42
                    end
                end
            end

            if not v4 then
                return nil, nil
            end

            if v2 == nil and v3 == nil then
                if not u39 then
                    u39 = true
                    a1.releaseLock(u6)
                end

                return nil, nil
            end

            if v2 ~= nil and a1_2.getCasSessionId() == v2 then
                local tier, v5, v6, v7, v8
                u41 = a1_2
                u42 = v2
                v4 = a1_2.getModels(false)

                if not v1 and v4 ~= nil then
                    a1.restoreTier(v4.current)
                end

                local intendedTier = if v1 then
                    u38.tier
                else
                    if isSelected ~= true then
                        assert((a1.getSelection(false))).intendedTier
                    else
                        u38.tier
                a1.restoreTier(intendedTier)

                if v4 ~= nil then
                    v7 = nil
                    v8 = nil

                    for i, j in v4.available, v7, v8 do
                        if j.id == intendedTier then
                            if false then
                                return nil, {kind = "unavailable"}
                            end

                            v5 = table.freeze({
                                tier = intendedTier,
                                experiment = u38.experiment,
                                sessionId = v2,
                                universeId = a1_2.universeId,
                                placeId = a1_2.placeId,
                            })
                            v6 = awaitRefreshedQuota(a2, v5.tier, isCurrent)
                            v7 = not u39

                            if v7 then
                                v7 = false

                                if a1.getSelection(false) ~= nil then
                                    v7 = true

                                    if u41 ~= nil then
                                        v7 = u41.getCasSessionId() == u42
                                    end
                                end
                            end

                            if not v7 then
                                return nil, nil
                            end

                            if v6 ~= nil and v6.allowed ~= nil then
                                if not v6.allowed then
                                    return nil,
                                        {
                                            kind = "denied",
                                            errorCode = CreatorAgentChat.ErrorCodes.OutOfCredits,
                                            reason = v6.reason,
                                            blockDetails = if not FFlagBuildExperiencePaywallBlockTelemetry then
                                                nil
                                            else
                                                withModelTier(v6.blockDetails, v5.tier),
                                        }
                                end

                                v8 = a1_2.getModels(false)
                                tier = v5.tier

                                if v8 ~= nil then
                                    for k, n in v8.available do
                                        if n.id == tier then
                                            if false then
                                                return nil, {kind = "unavailable"}
                                            end

                                            return v5, nil
                                        end
                                    end

                                    v7 = false
                                else
                                    v7 = tier == "default"
                                end

                                if not v7 then
                                    return nil, {kind = "unavailable"}
                                end

                                return v5, nil
                            end

                            return nil, {kind = "quota"}
                        end
                    end

                    v5 = false
                else
                    v5 = intendedTier == "default"
                end

                if not v5 then
                    return nil, {kind = "unavailable"}
                end

                v5 = table.freeze({
                    tier = intendedTier,
                    experiment = u38.experiment,
                    sessionId = v2,
                    universeId = a1_2.universeId,
                    placeId = a1_2.placeId,
                })
                v6 = awaitRefreshedQuota(a2, v5.tier, isCurrent)
                v7 = not u39

                if v7 then
                    v7 = false

                    if a1.getSelection(false) ~= nil then
                        v7 = true

                        if u41 ~= nil then
                            v7 = u41.getCasSessionId() == u42
                        end
                    end
                end

                if not v7 then
                    return nil, nil
                end

                if v6 ~= nil and v6.allowed ~= nil then
                    if not v6.allowed then
                        return nil,
                            {
                                kind = "denied",
                                errorCode = CreatorAgentChat.ErrorCodes.OutOfCredits,
                                reason = v6.reason,
                                blockDetails = if not FFlagBuildExperiencePaywallBlockTelemetry then
                                    nil
                                else
                                    withModelTier(v6.blockDetails, v5.tier),
                            }
                    end

                    v8 = a1_2.getModels(false)
                    tier = v5.tier

                    if v8 ~= nil then
                        for m, i5 in v8.available do
                            if i5.id == tier then
                                if false then
                                    return nil, {kind = "unavailable"}
                                end

                                return v5, nil
                            end
                        end

                        v7 = false
                    else
                        v7 = tier == "default"
                    end

                    if not v7 then
                        return nil, {kind = "unavailable"}
                    end

                    return v5, nil
                end

                return nil, {kind = "quota"}
            end

            local v9 = {kind = "setup", errorCode = if v3 == nil then nil else v3.errorCode}
            v9.reason = if v3 == nil then nil else v3.fundingReason
            v9.setupError = v3
            v9.blockDetails = if not FFlagBuildExperiencePaywallBlockTelemetry
                or v3 == nil or v3.fundingReason == nil or v3.fundingDetails ~= nil then
                nil
            else
                {modelTier = u38.tier}

            return nil, v9
        end,
        isCurrent = isCurrent,
        release = function() -- Line: 120; upvalues: u39 (ref), a1 (val), u6 (val)
            if not u39 then
                u39 = true
                a1.releaseLock(u6)
            end
        end,
        unlockSelection = function() -- Line: 126; upvalues: a1 (val), u6 (val)
            a1.releaseLock(u6)
        end,
    }
end