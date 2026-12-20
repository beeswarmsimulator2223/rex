-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Stores.GetAdUpsellEventStore.createAdUpsellEventStore
-- Decompile time: 27.76 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local Signals = require(Parent.Signals)
local UniverseConfiguration = require(Parent.DataHydration.UniverseConfiguration)
local chatTypes = require(BuildExperience.Chat.chatTypes)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local FFlagBuildAdUpsellPinned = require(BuildExperience.Flags.FFlagBuildAdUpsellPinned)
local getAdUpsellEligibility = require(BuildExperience.Components.Ads.getAdUpsellEligibility)
local observeAdUpsellEligibility = require(BuildExperience.Components.Ads.observeAdUpsellEligibility)
local GameConfigurationLabels = require(BuildExperience.utils.GameConfigurationLabels)
local EngineFeature = game:GetEngineFeature("BuildAppStorageKey")
local BuildAppStorage = if not EngineFeature then
    nil
else
    require(BuildExperience.Storage.BuildAppStorage)

require(BuildExperience.Storage.createAdCampaignCardStorage)

local function defaultDependencies()
    -- Line: 98
    -- upvalues: EngineFeature (val), FFlagBuildAgentAdCampaignCard (val), BuildAppStorage (val)
    -- upvalues: UniverseConfiguration (val), GameConfigurationLabels (val), getAdUpsellEligibility (val)
    -- upvalues: observeAdUpsellEligibility (val)
    if not EngineFeature then
        return nil
    end

    return {
        getAdCampaignCardStorage = if not FFlagBuildAgentAdCampaignCard then nil else BuildAppStorage.getAdCampaignCardStorage,
        recordCompletedTurn = BuildAppStorage.recordAdUpsellCompletedTurn,
        recordPublish = BuildAppStorage.recordAdUpsellPublish,
        attachPendingMilestones = BuildAppStorage.attachPendingAdUpsellMilestones,
        pruneAnchors = BuildAppStorage.pruneAdUpsellAnchors,
        markAnchorImpressed = BuildAppStorage.markAdUpsellAnchorImpressed,
        dismissPermanently = BuildAppStorage.markAdUpsellDismissedPermanently,
        isDismissedPermanently = function(a1) -- Line: 112; upvalues: BuildAppStorage (upval); types: a1: number
            local v1 = BuildAppStorage.getAdUpsellState(a1, nil)
            return v1.isAvailable and v1.dismissedPermanently
        end,
        retryStorageRead = BuildAppStorage.retryAdUpsellRead,
        refreshSummary = function(a1) -- Line: 117; upvalues: UniverseConfiguration (upval); types: a1: number
            return UniverseConfiguration.getUniverseConfigurationStore().refreshSummary(a1)
        end,
        getAudience = function(a1) -- Line: 120; upvalues: GameConfigurationLabels (upval)
            return GameConfigurationLabels.getAudience(a1)
        end,
        publicAudience = UniverseConfiguration.PrivacyType.Public,
        getEligibility = getAdUpsellEligibility,
        observeEligibility = observeAdUpsellEligibility,
        scheduleRetry = function(a1, a2) -- Line: 126; types: a1: number, a2: function
            return task.delay(a1, a2)
        end,
        cancelRetry = function(a1) -- Line: 129; types: a1: thread
            task.cancel(a1)
        end,
    }
end

local function hasSuccessfulPublish(a1) -- Line: 135; upvalues: CreatorAgentChat (val)
    return CreatorAgentChat.PublishToolUtils.getLatestSuccessfulResult(
        a1,
        {parseDirectText = true}
    )
        ~= nil
end

return function(a1)
    -- Line: 141
    -- upvalues: defaultDependencies (val), Signals (val), FFlagBuildAdUpsellPinned (val), chatTypes (val)
    -- upvalues: CreatorAgentChat (val), FFlagBuildAgentAdCampaignCard (val)
    -- types: a1: table?
    local u32
    local u3 = a1

    if not u3 then
        u3 = defaultDependencies()
    end

    local v1, u8 = Signals.createSignal(0)
    local v2, u13 = Signals.createSignal(0)
    local u14 = {}
    local u15 = {}
    local u16 = {}
    local u17 = nil
    local u18 = {}
    local u19 = 0
    local u20 = nil

    local function bumpRevision() -- Line: 155; upvalues: u8 (val)
        u8(function(a1) -- Line: 156
            return a1 + 1
        end)
    end

    local function getCardStorage() -- Line: 161; upvalues: u3 (val)
        if u3 ~= nil then
            return (u3.getAdCampaignCardStorage())
        end

        return nil
    end

    local function bumpAdCampaignRevision() -- Line: 165; upvalues: u13 (val), u8 (val)
        u13(function(a1) -- Line: 166
            return a1 + 1
        end)

        u8(function(a1) -- Line: 156
            return a1 + 1
        end)
    end

    local function recordCardMutation(a1, a2, a3)
        -- Line: 172
        -- upvalues: u13 (val), u8 (val)
        -- types: a1: boolean, a2: boolean, a3: boolean
        if a2 or a1 and a3 then
            u13(function(a1) -- Line: 166
                return a1 + 1
            end)

            u8(function(a1) -- Line: 156
                return a1 + 1
            end)
        end

        return a1, a2
    end

    local function disposeEligibilitySubscription(a1) -- Line: 183; upvalues: u18 (val); types: a1: string
        local v1 = u18[a1]

        if v1 == nil then
            return
        end

        u18[a1] = nil
        v1()
    end

    local function removePending(a1) -- Line: 193; upvalues: u14 (val), u18 (val), u15 (val); types: a1: string
        if u14[a1] == nil then
            return
        end

        local v1 = u18[a1]

        if v1 ~= nil then
            u18[a1] = nil
            v1()
        end

        u14[a1] = nil
        v1 = table.find(u15, a1)

        if v1 ~= nil then
            table.remove(u15, v1)
        end
    end

    local function retainPending(a1) -- Line: 205; upvalues: u14 (val), u15 (val), u18 (val); types: a1: table
        local v1, v2
        local v3 = u14[a1.id]

        if v3 ~= nil then
            return v3
        end

        u14[a1.id] = a1
        table.insert(u15, a1.id)

        while true do
            if not (#u15 > 50) then
                break
            end

            v1 = table.remove(u15, 1)

            if v1 ~= nil then
                v2 = u18[v1]

                if v2 ~= nil then
                    u18[v1] = nil
                    v2()
                end

                u14[v1] = nil
            end
        end

        return a1
    end

    local function canRetryAutomatically(a1) -- Line: 224; types: a1: table
        if a1.isAwaitingEligibility then
            return false
        end

        if a1.requiresAudienceVerification and a1.isEligiblePublish == nil then
            return not a1.isVerifyingAudience and a1.audienceVerificationAttempts < 3
        end

        return a1.storagePersistenceAttempts < 3
    end

    local function hasAutomaticallyRetryableEvent() -- Line: 237; upvalues: u15 (val), u14 (val)
        local v1
        local v2 = nil
        local v3 = nil

        for i, j in u15, v2, v3 do
            v1 = u14[j]

            if v1 ~= nil
                and (if not v1.isAwaitingEligibility then
                    if not v1.requiresAudienceVerification then
                        v1.storagePersistenceAttempts < 3
                    else
                        if v1.isEligiblePublish ~= nil then
                            v1.storagePersistenceAttempts < 3
                        else
                            not v1.isVerifyingAudience and v1.audienceVerificationAttempts < 3
                else
                    false) then
                return true
            end
        end

        return false
    end

    function u32() -- Line: 247; upvalues: u3 (val), u17 (ref), u15 (val), u14 (val), u19 (ref), u20 (ref), u32 (ref)
        if u3 ~= nil and u17 == nil then
            local u43, v1
            local v2 = nil
            local v3 = nil

            for i, j in u15, v2, v3 do
                v1 = u14[j]

                if v1 ~= nil
                    and (if not v1.isAwaitingEligibility then
                        if not v1.requiresAudienceVerification then
                            v1.storagePersistenceAttempts < 3
                        else
                            if v1.isEligiblePublish ~= nil then
                                v1.storagePersistenceAttempts < 3
                            else
                                not v1.isVerifyingAudience and v1.audienceVerificationAttempts < 3
                    else
                        false) then
                    if false then
                        return
                    end

                    u43 = u19
                    u17 = u3.scheduleRetry(
                        1,
                        function()
                            -- Line: 252
                            -- upvalues: u17 (upval), u19 (upval), u43 (val), u15 (upval), u14 (upval), u20 (upval)
                            -- upvalues: u32 (upval)
                            local v1, v2
                            u17 = nil

                            if u19 ~= u43 then
                                return
                            end

                            local v3 = table.clone(u15)
                            local v4 = nil
                            local v5 = nil

                            for i, j in v3, v4, v5 do
                                v1 = u14[j]

                                if v1 ~= nil
                                    and (if not v1.isAwaitingEligibility then
                                        if not v1.requiresAudienceVerification then
                                            v1.storagePersistenceAttempts < 3
                                        else
                                            if v1.isEligiblePublish ~= nil then
                                                v1.storagePersistenceAttempts < 3
                                            else
                                                not v1.isVerifyingAudience
                                                    and v1.audienceVerificationAttempts < 3
                                    else
                                        false) then
                                    u20(v1)
                                end
                            end

                            v5 = nil
                            local v6 = nil

                            for k, n in u15, v5, v6 do
                                v2 = u14[n]

                                if v2 ~= nil
                                    and (if not v2.isAwaitingEligibility then
                                        if not v2.requiresAudienceVerification then
                                            v2.storagePersistenceAttempts < 3
                                        else
                                            if v2.isEligiblePublish ~= nil then
                                                v2.storagePersistenceAttempts < 3
                                            else
                                                not v2.isVerifyingAudience
                                                    and v2.audienceVerificationAttempts < 3
                                    else
                                        false) then
                                    if true then
                                        u32()
                                    end

                                    return
                                end
                            end

                            if false then
                                u32()
                            end
                        end
                    )

                    return
                end
            end

            if false then
                u43 = u19
                u17 = u3.scheduleRetry(
                    1,
                    function()
                        -- Line: 252
                        -- upvalues: u17 (upval), u19 (upval), u43 (val), u15 (upval), u14 (upval), u20 (upval)
                        -- upvalues: u32 (upval)
                        local v1, v2
                        u17 = nil

                        if u19 ~= u43 then
                            return
                        end

                        local v3 = table.clone(u15)
                        local v4 = nil
                        local v5 = nil

                        for i, j in v3, v4, v5 do
                            v1 = u14[j]

                            if v1 ~= nil
                                and (if not v1.isAwaitingEligibility then
                                    if not v1.requiresAudienceVerification then
                                        v1.storagePersistenceAttempts < 3
                                    else
                                        if v1.isEligiblePublish ~= nil then
                                            v1.storagePersistenceAttempts < 3
                                        else
                                            not v1.isVerifyingAudience
                                                and v1.audienceVerificationAttempts < 3
                                else
                                    false) then
                                u20(v1)
                            end
                        end

                        v5 = nil
                        local v6 = nil

                        for k, n in u15, v5, v6 do
                            v2 = u14[n]

                            if v2 ~= nil
                                and (if not v2.isAwaitingEligibility then
                                    if not v2.requiresAudienceVerification then
                                        v2.storagePersistenceAttempts < 3
                                    else
                                        if v2.isEligiblePublish ~= nil then
                                            v2.storagePersistenceAttempts < 3
                                        else
                                            not v2.isVerifyingAudience
                                                and v2.audienceVerificationAttempts < 3
                                else
                                    false) then
                                if true then
                                    u32()
                                end

                                return
                            end
                        end

                        if false then
                            u32()
                        end
                    end
                )
            end
        end
    end

    local function persistEvent(a1)
        -- Line: 270
        -- upvalues: u3 (val), FFlagBuildAdUpsellPinned (upval), u16 (val), u8 (val), u14 (val), u18 (val), u15 (val)
        -- upvalues: u32 (ref)
        -- types: a1: table
        local v1, v2, v3

        if u3 == nil then
            return
        end

        local v4 = {
            universeId = a1.universeId,
            sessionId = a1.sessionId,
            eventId = a1.id,
            afterMessageKey = a1.afterMessageKey,
            isEligiblePublish = a1.isEligiblePublish == true,
        }

        if not a1.isCompletedTurn then
            v2, v3 = u3.recordPublish(v4)
        else
            v2, v3 = u3.recordCompletedTurn(v4)
        end

        if v3 then
            if FFlagBuildAdUpsellPinned and a1.afterMessageKey ~= nil then
                u16[a1.id] = a1.afterMessageKey
            end

            u8(function(a1) -- Line: 156
                return a1 + 1
            end)
        end

        if not v2 and not v1 then
            a1.storagePersistenceAttempts = a1.storagePersistenceAttempts + 1

            if a1.storagePersistenceAttempts < 3 then
                u32()
            end

            return
        end

        local id = a1.id

        if u14[id] == nil then
            return
        end

        v3 = u18[id]

        if v3 ~= nil then
            u18[id] = nil
            v3()
        end

        u14[id] = nil
        v3 = table.find(u15, id)

        if v3 == nil then
            return
        end

        table.remove(u15, v3)
    end

    local function handleAudienceVerificationFailure(a1) -- Line: 304; upvalues: u32 (ref); types: a1: table
        a1.isVerifyingAudience = false
        a1.audienceVerificationAttempts = a1.audienceVerificationAttempts + 1

        if a1.audienceVerificationAttempts < 3 then
            u32()
        end
    end

    local function awaitEligibility(a1, a2)
        -- Line: 317
        -- upvalues: u3 (val), u19 (ref), u14 (val), u18 (val), persistEvent (val)
        -- types: a1: table
        if u3 == nil then
            return
        end

        a1.isVerifyingAudience = false

        if a1.isAwaitingEligibility then
            return
        end

        a1.isAwaitingEligibility = true
        local u6 = u19
        local u7 = nil
        local u8 = false
        local v1 = u3.observeEligibility(
            a1.universeId,
            function()
                -- Line: 330
                -- upvalues: u19 (upval), u6 (val), u14 (upval), a1 (val), u3 (upval), u7 (ref), u18 (upval), u8 (ref)
                -- upvalues: a2 (val), persistEvent (upval)
                if u19 == u6 then
                    local v1 = u14[a1.id]

                    if v1 == a1 then
                        v1 = u3.getEligibility(a1.universeId)

                        if not v1.isResolved then
                            return
                        end

                        a1.isAwaitingEligibility = false

                        if u7 == nil then
                            u8 = true
                        else
                            local id = a1.id
                            local v2 = u18[id]

                            if v2 ~= nil then
                                u18[id] = nil
                                v2()
                            end
                        end

                        local isEligible = false

                        if (u3.getAudience(a2)) == u3.publicAudience then
                            isEligible = v1.isEligible and 0 < v1.freePromotionsRemaining
                        end

                        a1.isEligiblePublish = isEligible
                        persistEvent(a1)
                    end
                end
            end
        )
        u7 = v1

        if u8 then
            v1()
            return
        end

        u18[a1.id] = v1
    end

    function u20(a1)
        -- Line: 363
        -- upvalues: u3 (val), u14 (val), persistEvent (val), u32 (ref), u19 (ref), awaitEligibility (val)
        -- types: a1: table
        if u3 ~= nil and u14[a1.id] == a1 then
            if a1.requiresAudienceVerification and a1.isEligiblePublish == nil then
                if not a1.isVerifyingAudience and not a1.isAwaitingEligibility then
                    a1.isVerifyingAudience = true
                    local success, err = pcall(u3.refreshSummary, a1.universeId)

                    if success and err ~= nil then
                        local u16 = u19
                        err:andThen(
                            function(a1_2)
                                -- Line: 382
                                -- upvalues: u19 (upval), u16 (val), u14 (upval), a1 (val), u3 (upval)
                                -- upvalues: awaitEligibility (upval), persistEvent (upval)
                                if u19 == u16 then
                                    local v1 = u14[a1.id]

                                    if v1 == a1 then
                                        v1 = u3.getEligibility(a1.universeId)

                                        if not v1.isResolved then
                                            awaitEligibility(a1, a1_2)
                                            return
                                        end

                                        a1.isVerifyingAudience = false
                                        local isEligible = false

                                        if (u3.getAudience(a1_2)) == u3.publicAudience then
                                            isEligible = v1.isEligible
                                                and 0 < v1.freePromotionsRemaining
                                        end

                                        a1.isEligiblePublish = isEligible
                                        persistEvent(a1)
                                    end
                                end
                            end,
                            function()
                                -- Line: 399
                                -- upvalues: u19 (upval), u16 (val), u14 (upval), a1 (val), u32 (upval)
                                if u19 == u16 and u14[a1.id] == a1 then
                                    a1.isVerifyingAudience = false
                                    a1.audienceVerificationAttempts = a1.audienceVerificationAttempts + 1

                                    if a1.audienceVerificationAttempts < 3 then
                                        u32()
                                    end
                                end
                            end
                        )

                        return
                    end

                    a1.isVerifyingAudience = false
                    a1.audienceVerificationAttempts = a1.audienceVerificationAttempts + 1

                    if a1.audienceVerificationAttempts < 3 then
                        u32()
                    end

                    return
                end

                return
            end

            persistEvent(a1)
        end
    end

    local function disposeAllEligibilitySubscriptions() -- Line: 527; upvalues: u18 (val)
        local v1
        local v2 = {}

        for i in u18 do
            table.insert(v2, i)
        end

        for j, k in v2 do
            v1 = u18[k]

            if v1 ~= nil then
                u18[k] = nil
                v1()
            end
        end
    end

    return {
        recordAdCampaignAttempt = if not FFlagBuildAgentAdCampaignCard then
            nil
        else
            function(a1, a2) -- Line: 573; upvalues: u3 (val), u13 (val), u8 (val)
                local v1 = if u3 == nil then nil else u3.getAdCampaignCardStorage()

                if v1 ~= nil and v1.saveAttempt(a1, a2) then
                    u13(function(a1) -- Line: 166
                        return a1 + 1
                    end)

                    u8(function(a1) -- Line: 156
                        return a1 + 1
                    end)

                    return true
                end

                return false
            end,
        getAdCampaignCard = if not FFlagBuildAgentAdCampaignCard then
            nil
        else
            function(a1, a2) -- Line: 583; upvalues: u3 (val)
                local v1

                if (if u3 == nil then nil else u3.getAdCampaignCardStorage()) == nil then
                    return {isAvailable = false, isPersisted = false}
                end

                return v1.get(a1, a2)
            end,
        listAdCampaignCards = if not FFlagBuildAgentAdCampaignCard then
            nil
        else
            function(a1) -- Line: 592; upvalues: u3 (val)
                local v1

                if (if u3 == nil then nil else u3.getAdCampaignCardStorage()) == nil then
                    return {isAvailable = false, records = {}}
                end

                return v1.list(a1)
            end,
        recordAdCampaignCreatedReceipt = if not FFlagBuildAgentAdCampaignCard then
            nil
        else
            function(a1) -- Line: 601; upvalues: u3 (val), recordCardMutation (val)
                local v1

                if (if u3 == nil then nil else u3.getAdCampaignCardStorage()) == nil then
                    return false, false
                end

                local v2 = v1.hasPendingWrites()
                local v3, v4 = v1.confirm(a1)

                return recordCardMutation(v3, v4, v2)
            end,
        retryAdCampaignCardWrites = if not FFlagBuildAgentAdCampaignCard then
            nil
        else
            function() -- Line: 612; upvalues: u3 (val), u13 (val), u8 (val)
                local v1

                if (if u3 == nil then nil else u3.getAdCampaignCardStorage()) == nil then
                    return false
                end

                local v2 = v1.hasPendingWrites()

                if not v1.retryWrites() then
                    return false
                end

                if v2 then
                    u13(function(a1) -- Line: 166
                        return a1 + 1
                    end)

                    u8(function(a1) -- Line: 156
                        return a1 + 1
                    end)
                end

                return true
            end,
        pruneAdCampaignCards = if not FFlagBuildAgentAdCampaignCard then
            nil
        else
            function(a1) -- Line: 628; upvalues: u3 (val), u13 (val), u8 (val)
                local v1

                if (if u3 == nil then nil else u3.getAdCampaignCardStorage()) == nil then
                    return false, false
                end

                local v2, v3 = v1.prune(a1)

                if v3 then
                    u13(function(a1) -- Line: 166
                        return a1 + 1
                    end)

                    u8(function(a1) -- Line: 156
                        return a1 + 1
                    end)
                end

                return v2, v3
            end,
        getRevision = v1,
        getAdCampaignRevision = v2,
        reportAssistantTurnCompleted = function(a1)
            -- Line: 407
            -- upvalues: u3 (val), chatTypes (upval), CreatorAgentChat (upval), retainPending (val), u20 (ref)
            if u3 ~= nil
                and a1.universeId ~= 0
                and not u3.isDismissedPermanently(a1.universeId) then
                local v1 = chatTypes.makeAssistantTurnAnchorKey(a1.sessionId, a1.latestSequenceId)

                if v1 == nil then
                    return
                end

                local v2 = ("chat:%*:%*"):format(a1.universeId, v1)
                local v3 = CreatorAgentChat.PublishToolUtils.getLatestSuccessfulResult(
                    a1.turnState,
                    {parseDirectText = true}
                )
                    ~= nil
                local v4 = retainPending({
                    isCompletedTurn = true,
                    isVerifyingAudience = false,
                    isAwaitingEligibility = false,
                    audienceVerificationAttempts = 0,
                    storagePersistenceAttempts = 0,
                    id = v2,
                    universeId = a1.universeId,
                    sessionId = if a1.sessionId ~= "" then a1.sessionId else nil,
                    afterMessageKey = v1,
                    isEligiblePublish = if not v3 then false else nil,
                    requiresAudienceVerification = v3,
                })

                u20(v4)
            end
        end,
        reportMenuPublish = function(a1, a2, a3, a4)
            -- Line: 438
            -- upvalues: u3 (val), retainPending (val), u20 (ref)
            -- types: a1: number, a2: string?, a3: string, a4: boolean
            if u3 ~= nil and a1 ~= 0 and a3 ~= "" and not u3.isDismissedPermanently(a1) then
                local v1 = u3.getEligibility(a1)
                local v2 = a4 and not v1.isResolved
                local v3 = retainPending({
                    isCompletedTurn = false,
                    isVerifyingAudience = false,
                    isAwaitingEligibility = false,
                    audienceVerificationAttempts = 0,
                    storagePersistenceAttempts = 0,
                    id = ("menu:%*:%*"):format(a1, a3),
                    universeId = a1,
                    sessionId = if a2 ~= "" then a2 else nil,
                    isEligiblePublish = if not v2 then
                        a4 and v1.isEligible and 0 < v1.freePromotionsRemaining
                    else
                        nil,
                    requiresAudienceVerification = v2,
                })

                u20(v3)
            end
        end,
        retryStorageRead = function()
            -- Line: 466
            -- upvalues: FFlagBuildAgentAdCampaignCard (upval), u3 (val), u13 (val), u8 (val), u15 (val), u14 (val)
            -- upvalues: u20 (ref)
            if FFlagBuildAgentAdCampaignCard then
                local v1 = if u3 == nil then nil else u3.getAdCampaignCardStorage()

                if v1 ~= nil and v1.hasPendingWrites() and v1.retryWrites() then
                    u13(function(a1) -- Line: 166
                        return a1 + 1
                    end)

                    u8(function(a1) -- Line: 156
                        return a1 + 1
                    end)
                end
            end

            if u3 ~= nil and u3.retryStorageRead() then
                local v2

                if FFlagBuildAgentAdCampaignCard then
                    u13(function(a1) -- Line: 166
                        return a1 + 1
                    end)
                end

                u8(function(a1) -- Line: 156
                    return a1 + 1
                end)

                for i, j in (table.clone(u15)) do
                    v2 = u14[j]

                    if v2 ~= nil then
                        v2.storagePersistenceAttempts = 0
                        u20(v2)
                    end
                end
            end
        end,
        attachPendingMilestones = function(a1, a2, a3) -- Line: 490; upvalues: u3 (val), u8 (val); types: a1: number, a2: string, a3: string?
            if u3 ~= nil then
                u3.attachPendingMilestones(a1, a2, a3)

                u8(function(a1) -- Line: 156
                    return a1 + 1
                end)
            end
        end,
        pruneAnchors = function(a1, a2, a3)
            -- Line: 497
            -- upvalues: FFlagBuildAdUpsellPinned (upval), u3 (val), u8 (val)
            -- types: a1: number, a2: string, a3: table
            if not FFlagBuildAdUpsellPinned and u3 ~= nil then
                local v1, v2 = u3.pruneAnchors(a1, a2, a3)

                if v2 then
                    u8(function(a1) -- Line: 156
                        return a1 + 1
                    end)
                end

                return v1
            end

            return false
        end,
        getTransientCongratsMessageKey = function(a1) -- Line: 512; upvalues: FFlagBuildAdUpsellPinned (upval), u16 (val); types: a1: string
            if FFlagBuildAdUpsellPinned then
                return u16[a1]
            end

            return nil
        end,
        markAnchorImpressed = function(a1, a2, a3) -- Line: 516; upvalues: u3 (val), u8 (val); types: a1: number, a2: string, a3: string
            if u3 == nil then
                return false
            end

            local v1 = u3.markAnchorImpressed(a1, a2, a3)

            if v1 then
                u8(function(a1) -- Line: 156
                    return a1 + 1
                end)
            end

            return v1
        end,
        dismissPermanently = function(a1) -- Line: 538; upvalues: u3 (val), u15 (val), u14 (val), u18 (val), u8 (val); types: a1: number
            if u3 ~= nil then
                local v1, v2
                local v3 = table.clone(u15)
                local v4 = nil
                local v5 = nil
                local v6 = a1

                for i, j in v3, v4, v5 do
                    v1 = u14[j]

                    if v1 ~= nil and v1.universeId == v6 and u14[j] ~= nil then
                        v2 = u18[j]

                        if v2 ~= nil then
                            u18[j] = nil
                            v2()
                        end

                        u14[j] = nil
                        v2 = table.find(u15, j)

                        if v2 ~= nil then
                            table.remove(u15, v2)
                        end
                    end
                end

                u3.dismissPermanently(v6)

                u8(function(a1) -- Line: 156
                    return a1 + 1
                end)
            end
        end,
        reset = function()
            -- Line: 555
            -- upvalues: u19 (ref), u3 (val), u17 (ref), disposeAllEligibilitySubscriptions (val), u14 (val), u15 (val)
            -- upvalues: FFlagBuildAdUpsellPinned (upval), u16 (val), u8 (val), u13 (val)
            u19 = u19 + 1

            if u3 ~= nil and u17 ~= nil then
                u3.cancelRetry(u17)
            end

            u17 = nil
            disposeAllEligibilitySubscriptions()
            table.clear(u14)
            table.clear(u15)

            if FFlagBuildAdUpsellPinned then
                table.clear(u16)
            end

            u8(0)
            u13(0)
        end,
    }
end