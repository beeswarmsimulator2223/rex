-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Storage.BuildAppStorage
-- Decompile time: 59.50 ms

local v1, v2
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local AppStorageService = game:GetService("AppStorageService")
local HttpService = game:GetService("HttpService")
local FFlagBuildAdUpsell = require(BuildExperience.Flags.FFlagBuildAdUpsell)
local FFlagBuildAdUpsellPinned = require(BuildExperience.Flags.FFlagBuildAdUpsellPinned)
local FFlagBuildAgentAdCampaignCard = require(BuildExperience.Flags.FFlagBuildAgentAdCampaignCard)
local createAdCampaignCardStorage = require(script.Parent.createAdCampaignCardStorage)

local function sanitizeCount(a1) -- Line: 91
    if type(a1) == "number" and a1 >= 0 then
        return (math.floor(a1))
    end

    return 0
end

local function sanitizeDisplayCount(a1) -- Line: 95
    if type(a1) == "number" and a1 >= 0 then
        return (math.floor(a1))
    end

    return 0
end

local function getUtcDate(a1) -- Line: 99; types: a1: string
    return string.match(a1, "^(%d%d%d%d%-%d%d%-%d%d)")
end

local function isSameUtcDate(a1, a2) -- Line: 103; types: a1: string?, a2: string
    local v1 = false

    if a1 ~= nil then
        v1 = (string.match(a1, "^(%d%d%d%d%-%d%d%-%d%d)"))
            == string.match(a2, "^(%d%d%d%d%-%d%d%-%d%d)")
    end

    return v1
end

local function makeEmptyAdUpsellScheduler() -- Line: 107; upvalues: FFlagBuildAdUpsellPinned (val)
    return {
        nextOrder = 1,
        version = if not FFlagBuildAdUpsellPinned then 3 else 4,
        universes = {},
        anchors = {},
        pendingMilestones = {},
        recentEventIds = {},
    }
end

local function pruneUniverseCap(a1) -- Line: 118; types: a1: table
    local v1 = 0
    local v2 = nil
    local lastTouchedOrder = (1 / 0)
    local v3 = nil
    local v4 = nil
    local v5 = a1

    for i, j in a1.universes, v3, v4 do
        v1 = v1 + 1

        if j.lastTouchedOrder < lastTouchedOrder then
            v2 = i
            lastTouchedOrder = j.lastTouchedOrder
        elseif j.lastTouchedOrder == lastTouchedOrder then
            if v2 == nil or i < v2 then
                v2 = i
                lastTouchedOrder = j.lastTouchedOrder
            end
        end
    end

    if v1 > 50 and v2 ~= nil then
        v5.universes[v2] = nil
        local v6 = tonumber(v2)

        if v6 ~= nil then
            for k = #v5.anchors, 1, -1 do
                if v5.anchors[k].universeId == v6 then
                    table.remove(v5.anchors, k)
                end
            end

            for n = #v5.pendingMilestones, 1, -1 do
                if v5.pendingMilestones[n].universeId == v6 then
                    table.remove(v5.pendingMilestones, n)
                end
            end
        end
    end
end

local function sanitizeAdUpsellScheduler(a1)
    -- Line: 153
    -- upvalues: makeEmptyAdUpsellScheduler (val), pruneUniverseCap (val)
    local v1, v2, v3, v4, v5, v6

    if type(a1) ~= "table" then
        return (makeEmptyAdUpsellScheduler())
    end

    if a1.version ~= 4 and a1.version ~= 3 then
        return (makeEmptyAdUpsellScheduler())
    end

    local v7 = makeEmptyAdUpsellScheduler()
    local v8 = 0
    local v9 = 0

    if type(a1.universes) ~= "table" then
        v1 = a1
    else
        local lastTouchedOrder, universes_3, v10
        v3 = nil
        v4 = nil
        v1 = a1

        for i, j in a1.universes, v3, v4 do
            if type(i) == "string" and type(j) == "table" then
                lastTouchedOrder = j.lastTouchedOrder
                v8 = math.max(v8, if type(lastTouchedOrder) ~= "number" then 0 else if not (lastTouchedOrder >= 0) then 0 else math.floor(lastTouchedOrder))
                universes_3 = v7.universes
                v10 = {
                    hasShownUpsell = j.hasShownUpsell == true,
                    dismissedPermanently = j.dismissedPermanently == true,
                    lastTouchedOrder = v6,
                }
                universes_3[i] = v10
                v9 = v9 + 1
            end
        end
    end

    if type(v1.anchors) == "table" then
        v3 = nil
        v4 = nil

        for k, n in v1.anchors, v3, v4 do
            if type(n) == "table"
                and type(n.id) == "string"
                and type(n.universeId) == "number"
                and type(n.sessionId) == "string"
                and type(n.order) == "number" then
                v6 = math.max(1, (math.floor(n.order)))
                v8 = math.max(v8, v6)

                table.insert(
                    v7.anchors,
                    {
                        id = n.id,
                        universeId = n.universeId,
                        sessionId = n.sessionId,
                        afterMessageKey = if type(n.afterMessageKey) ~= "string" then nil else n.afterMessageKey,
                        order = v6,
                        impressed = n.impressed == true,
                    }
                )
            end
        end
    end

    if type(v1.pendingMilestones) == "table" then
        v3 = nil
        v4 = nil

        for m, i5 in v1.pendingMilestones, v3, v4 do
            if type(i5) == "table"
                and type(i5.id) == "string"
                and type(i5.universeId) == "number" then
                if i5.sessionId == nil then
                    if type(i5.order) == "number" then
                        v6 = math.max(1, (math.floor(i5.order)))
                        v8 = math.max(v8, v6)

                        table.insert(
                            v7.pendingMilestones,
                            {
                                id = i5.id,
                                universeId = i5.universeId,
                                sessionId = i5.sessionId,
                                order = v6,
                            }
                        )
                    end
                elseif type(i5.sessionId) == "string" and type(i5.order) == "number" then
                    v6 = math.max(1, (math.floor(i5.order)))
                    v8 = math.max(v8, v6)

                    table.insert(
                        v7.pendingMilestones,
                        {
                            id = i5.id,
                            universeId = i5.universeId,
                            sessionId = i5.sessionId,
                            order = v6,
                        }
                    )
                end
            end
        end
    end

    if type(v1.recentEventIds) == "table" then
        for i6, i7 in v1.recentEventIds do
            if type(i7) == "string" then
                table.insert(v7.recentEventIds, i7)
            end
        end
    end

    for i8 = 51, v9 do
        pruneUniverseCap(v7)
    end

    table.sort(
        v7.anchors,
        function(a1, a2) -- Line: 235
            return a1.order < a2.order
        end
    )

    local v11 = {}

    for i9 = #v7.anchors, 1, -1 do
        v5 = v7.anchors[i9]
        v6 = ("%*:%*"):format(v5.universeId, v5.sessionId)
        v2 = v11[v6] or 0

        if not (v2 >= 10) then
            v11[v6] = v2 + 1
        else
            table.remove(v7.anchors, i9)
        end
    end

    table.sort(
        v7.pendingMilestones,
        function(a1, a2) -- Line: 249
            return a1.order < a2.order
        end
    )

    while true do
        if not (#v7.anchors > 50) then
            break
        end

        table.remove(v7.anchors, 1)
    end

    while true do
        if not (#v7.pendingMilestones > 50) then
            break
        end

        table.remove(v7.pendingMilestones, 1)
    end

    while true do
        if not (#v7.recentEventIds > 50) then
            break
        end

        table.remove(v7.recentEventIds, 1)
    end

    local nextOrder = v1.nextOrder
    local v12 = v8 + 1
    v7.nextOrder = math.max(if type(nextOrder) ~= "number" then 0 else if not (nextOrder >= 0) then 0 else math.floor(nextOrder), v12, 1)

    return v7
end

local function createBuildAppStorage(a1, a2)
    -- Line: 265
    -- upvalues: createAdCampaignCardStorage (val), FFlagBuildAdUpsell (val), makeEmptyAdUpsellScheduler (val)
    -- upvalues: sanitizeAdUpsellScheduler (val), FFlagBuildAdUpsellPinned (val), pruneUniverseCap (val)
    -- upvalues: FFlagBuildAgentAdCampaignCard (val)
    local scheduleAdUpsellWriteRetry
    local u2 = nil
    local u3 = false
    local u4 = 0
    local u5 = nil
    local u6 = false
    local u7 = false
    local u8 = 0
    local u9 = nil
    local u10 = false
    local u11 = nil

    local function tryReadData() -- Line: 277; upvalues: a1 (val), a2 (val)
        local success, err = pcall(a1.GetItem, a1, "BuildAppStorageKey")

        if not success then
            return false, {}
        end

        if type(err) == "string" and err ~= "" then
            local success_2, err_2 = pcall(a2.JSONDecode, a2, err)

            if success_2 and type(err_2) == "table" then
                return true, err_2
            end

            return true, {}
        end

        return true, {}
    end

    local function tryReadDataStrict() -- Line: 294; upvalues: a1 (val), a2 (val)
        local success, err = pcall(a1.GetItem, a1, "BuildAppStorageKey")

        if not success then
            return false, {}
        end

        if type(err) == "string" and err ~= "" then
            local success_2, err_2 = pcall(a2.JSONDecode, a2, err)

            if success_2 and type(err_2) == "table" then
                return true, err_2
            end

            return false, {}
        end

        return true, {}
    end

    local function readData() -- Line: 310; upvalues: tryReadData (val)
        local v1
        _, v1 = tryReadData()

        return v1
    end

    local function tryReadDataWithRetry(a1) -- Line: 315; types: a1: function
        local v1, v2 = a1()

        if v1 then
            return true, v2
        end

        return a1()
    end

    local function writeData(a1_2) -- Line: 323; upvalues: a2 (val), a1 (val); types: a1_2: table
        local success, err = pcall(a2.JSONEncode, a2, a1_2)

        if success and type(err) == "string" then
            return (pcall(function() -- Line: 329; upvalues: a1 (upval), err (val)
                a1:SetItem("BuildAppStorageKey", err)
                a1:Flush()
            end))
        end

        return false
    end

    local function updateData(a1_2)
        -- Line: 336
        -- upvalues: tryReadData (val), a2 (val), a1 (val)
        -- types: a1_2: function
        local v1, v2
        local v3, v4 = tryReadData()

        if not v3 then
            local v5, v6 = tryReadData()
            v1 = v5
            v2 = v6
        else
            v1 = true
            v2 = v4
        end

        if not v1 then
            return false
        end

        a1_2(v2)

        local success, err = pcall(a2.JSONEncode, a2, v2)

        if success and type(err) == "string" then
            return (pcall(function() -- Line: 329; upvalues: a1 (upval), err (val)
                a1:SetItem("BuildAppStorageKey", err)
                a1:Flush()
            end))
        end

        return false
    end

    local function loadAdUpsell()
        -- Line: 471
        -- upvalues: u5 (ref), u6 (ref), tryReadDataStrict (val), makeEmptyAdUpsellScheduler (upval)
        -- upvalues: sanitizeAdUpsellScheduler (upval)
        local v1, v2

        if u5 ~= nil then
            return true, u5
        end

        if u6 then
            return false, nil
        end

        local v3, v4 = tryReadDataStrict()

        if not v3 then
            local v5, v6 = tryReadDataStrict()
            v1 = v5
            v2 = v6
        else
            v1 = true
            v2 = v4
        end

        if not v1 then
            u6 = true
            return false, nil
        end

        local adUpsell = v2.adUpsell
        v3.dismissedPermanently = (if type(adUpsell) ~= "table" then {} else table.clone(adUpsell)).dismissedPermanently
            == true
        v4 = if not v3.dismissedPermanently then
            sanitizeAdUpsellScheduler(v3.scheduler)
        else
            makeEmptyAdUpsellScheduler()
        v3.scheduler = v4
        u5 = v3

        return true, v3
    end

    local function persistCachedAdUpsell(a1_2)
        -- Line: 505
        -- upvalues: u5 (ref), tryReadData (val), tryReadDataStrict (val), a2 (val), a1 (val)
        -- types: a1_2: boolean?
        local v1, v2, v3

        if u5 == nil then
            return false
        end

        local v4, v5 = (if not a1_2 then tryReadDataStrict else tryReadData)()

        if not v4 then
            local v6, v7
            v3, v7 = v6()
            v1 = v3
            v2 = v7
        else
            v1 = true
            v2 = v5
        end

        if not v1 then
            return false
        end

        local adUpsell = v2.adUpsell
        v5 = if type(adUpsell) ~= "table" then {} else table.clone(adUpsell)
        v3 = u5
        v5.dismissedPermanently = v3.dismissedPermanently
        v5.scheduler = v3.scheduler
        v2.adUpsell = v5
        local success, err = pcall(a2.JSONEncode, a2, v2)

        if success and type(err) == "string" then
            return (pcall(function() -- Line: 329; upvalues: a1 (upval), err (val)
                a1:SetItem("BuildAppStorageKey", err)
                a1:Flush()
            end))
        end

        return false
    end

    function scheduleAdUpsellWriteRetry(a1)
        -- Line: 523
        -- upvalues: u9 (ref), u8 (ref), u7 (ref), persistCachedAdUpsell (val), u10 (ref)
        -- upvalues: scheduleAdUpsellWriteRetry (val)
        -- types: a1: boolean?
        if u9 == nil and not (u8 >= 3) then
            local function retryWrite()
                -- Line: 527
                -- upvalues: u9 (upval), u7 (upval), u8 (upval), persistCachedAdUpsell (upval), u10 (upval)
                -- upvalues: scheduleAdUpsellWriteRetry (upval)
                u9 = nil

                if u7 and not (u8 >= 3) then
                    u8 = u8 + 1

                    if not persistCachedAdUpsell(u10) then
                        scheduleAdUpsellWriteRetry(true)
                        return
                    end

                    u7 = false
                    u8 = 0
                    u10 = false
                end
            end

            u9 = if not a1 then task.defer(retryWrite) else task.delay(1, retryWrite)
        end
    end

    local function persistAdUpsellMutation(a1, a2)
        -- Line: 546
        -- upvalues: u8 (ref), u7 (ref), u10 (ref), scheduleAdUpsellWriteRetry (val), persistCachedAdUpsell (val)
        -- upvalues: u9 (ref)
        -- types: a1: boolean?, a2: boolean?
        u8 = 0

        if a2 then
            u7 = true
            u10 = u10 or a1 == true

            scheduleAdUpsellWriteRetry()

            return true
        end

        u8 = u8 + 1
        local v1 = persistCachedAdUpsell(a1)
        u7 = not v1

        if u7 then
            u10 = u10 or a1 == true
            scheduleAdUpsellWriteRetry()

            return v1
        end

        u8 = 0
        u10 = false

        if u9 ~= nil then
            task.cancel(u9)

            u9 = nil
        end

        return v1
    end

    local function getAdUpsellScheduler() -- Line: 572; upvalues: loadAdUpsell (val)
        local v1, v2 = loadAdUpsell()

        if v1 and v2 ~= nil then
            return true, v2, v2.scheduler
        end

        return false, nil, nil
    end

    local function getOrCreateUniverseState(a1, a2) -- Line: 580; types: a1: table, a2: number
        local v1 = tostring(a2)
        local v2 = a1.universes[v1]

        if v2 == nil then
            a1.universes[v1] = {hasShownUpsell = false, dismissedPermanently = false, lastTouchedOrder = 0}
        end

        return v2
    end

    local function hasRecentEvent(a1, a2) -- Line: 594; types: a1: table, a2: string
        return table.find(a1.recentEventIds, a2) ~= nil
    end

    local function rememberEvent(a1, a2) -- Line: 598; types: a1: table, a2: string
        table.insert(a1.recentEventIds, a2)

        while true do
            if not (#a1.recentEventIds > 50) then
                break
            end

            table.remove(a1.recentEventIds, 1)
        end
    end

    local function pruneAnchorCaps(a1, a2, a3) -- Line: 605; types: a1: table, a2: number, a3: string
        local v1
        local v2 = 0

        for i, j in a1.anchors do
            if j.universeId == a2 and j.sessionId == a3 then
                v2 = v2 + 1
            end
        end

        while v2 > 10 do
            for k, n in v1.anchors do
                if n.universeId == v3 and n.sessionId == v4 then
                    table.remove(v1.anchors, k)

                    v2 = v2 - 1
                    break
                end
            end
        end

        while true do
            if not (#v1.anchors > 50) then
                break
            end

            table.remove(v1.anchors, 1)
        end
    end

    local function addMilestone(a1, a2, a3, a4, a5, a6)
        -- Line: 626
        -- upvalues: FFlagBuildAdUpsellPinned (upval), pruneAnchorCaps (val)
        -- types: a1: table, a2: string, a3: number, a4: string?, a5: string?, a6: number
        if a4 == nil then
            table.insert(
                a1.pendingMilestones,
                {id = a2, universeId = a3, sessionId = a4, order = a6}
            )

            while true do
                if not (#a1.pendingMilestones > 50) then
                    break
                end

                table.remove(a1.pendingMilestones, 1)
            end

            return
        end

        if not FFlagBuildAdUpsellPinned and a5 == nil then
            table.insert(
                a1.pendingMilestones,
                {id = a2, universeId = a3, sessionId = a4, order = a6}
            )

            while true do
                if not (#a1.pendingMilestones > 50) then
                    break
                end

                table.remove(a1.pendingMilestones, 1)
            end

            return
        end

        table.insert(
            a1.anchors,
            {
                impressed = false,
                id = a2,
                universeId = a3,
                sessionId = a4,
                afterMessageKey = if not FFlagBuildAdUpsellPinned then a5 else nil,
                order = a6,
            }
        )

        pruneAnchorCaps(a1, a3, a4)
    end

    local function recordAdUpsellEvent(a1)
        -- Line: 657
        -- upvalues: loadAdUpsell (val), u7 (ref), persistAdUpsellMutation (val), rememberEvent (val)
        -- upvalues: pruneUniverseCap (upval), addMilestone (val)
        -- types: a1: table
        local scheduler, v1, v2
        local v3, v4 = loadAdUpsell()

        if not v3 then
            v1 = false
            v2 = nil
            scheduler = nil
        elseif v4 ~= nil then
            v1 = true
            v2 = v4
            scheduler = v4.scheduler
        else
            v1 = false
            v2 = nil
            scheduler = nil
        end

        if v1 and v2 ~= nil and scheduler ~= nil then
            v3 = scheduler.universes[tostring(a1.universeId)]

            if v2.dismissedPermanently == true then
                return true, false
            end

            if v3 ~= nil and v3.dismissedPermanently then
                return true, false
            end

            if not a1.isEligiblePublish then
                return true, false
            end

            if v3 ~= nil and v3.hasShownUpsell then
                return if not u7 then true else persistAdUpsellMutation(), false
            end

            if table.find(scheduler.recentEventIds, a1.eventId) ~= nil then
                return if not u7 then true else persistAdUpsellMutation(), false
            end

            rememberEvent(scheduler, a1.eventId)

            local v5 = tostring(a1.universeId)
            v3 = scheduler.universes[v5]

            if v3 == nil then
                scheduler.universes[v5] = {hasShownUpsell = false, dismissedPermanently = false, lastTouchedOrder = 0}
            end

            local nextOrder = scheduler.nextOrder
            scheduler.nextOrder = scheduler.nextOrder + 1
            v3.lastTouchedOrder = nextOrder
            v3.hasShownUpsell = true

            pruneUniverseCap(scheduler)
            addMilestone(scheduler, a1.eventId, a1.universeId, a1.sessionId, a1.afterMessageKey, nextOrder)

            return persistAdUpsellMutation(), true
        end

        return false, false
    end

    return {
        STORAGE_KEY = "BuildAppStorageKey",
        AD_UPSELL_SCHEDULER_VERSION = 4,
        getAdCampaignCardStorage = if not FFlagBuildAgentAdCampaignCard then
            nil
        else
            function()
                -- Line: 345
                -- upvalues: u11 (ref), createAdCampaignCardStorage (upval), tryReadDataWithRetry (val)
                -- upvalues: tryReadDataStrict (val), writeData (val)
                if u11 == nil then
                    u11 = createAdCampaignCardStorage({
                        readData = function() -- Line: 348; upvalues: tryReadDataWithRetry (upval), tryReadDataStrict (upval)
                            return tryReadDataWithRetry(tryReadDataStrict)
                        end,
                        writeData = writeData,
                    })
                end

                return u11
            end,
        getChatDraft = function(a1) -- Line: 356; upvalues: tryReadData (val); types: a1: string
            local v1
            _, v1 = tryReadData()
            local chatDrafts = v1.chatDrafts

            if type(chatDrafts) ~= "table" then
                return nil
            end

            local v2 = chatDrafts[a1]

            if type(v2) == "string" and v2 ~= "" then
                return v2
            end

            return nil
        end,
        setChatDraft = function(a1_2, a2_2)
            -- Line: 365
            -- upvalues: tryReadData (val), a2 (val), a1 (val)
            -- types: a1_2: string, a2_2: string
            local v1, v2

            local function v3(a1) -- Line: 366; upvalues: a1_2 (val), a2_2 (val)
                local v1 = if type(a1.chatDrafts) ~= "table" then
                    {}
                else
                    table.clone(a1.chatDrafts)
                v1[a1_2] = if a2_2 == "" then nil else a2_2
                a1.chatDrafts = v1
            end

            local v4, v5 = tryReadData()

            if not v4 then
                local v6, v7 = tryReadData()
                v1 = v6
                v2 = v7
            else
                v1 = true
                v2 = v5
            end

            if not v1 then
                return false
            end

            local v8 = if type(v2.chatDrafts) ~= "table" then
                {}
            else
                table.clone(v2.chatDrafts)
            v8[a1_2] = if a2_2 == "" then nil else a2_2
            v2.chatDrafts = v8
            local success, err = pcall(a2.JSONEncode, a2, v2)

            if success and type(err) == "string" then
                return (pcall(function() -- Line: 329; upvalues: a1 (upval), err (val)
                    a1:SetItem("BuildAppStorageKey", err)
                    a1:Flush()
                end))
            end

            return false
        end,
        getHadNoBuildAccess = function(a1) -- Line: 373; upvalues: tryReadData (val); types: a1: string
            local v1
            _, v1 = tryReadData()
            local hadNoBuildAccessByUserId = v1.hadNoBuildAccessByUserId
            local v2 = false

            if type(hadNoBuildAccessByUserId) == "table" then
                v2 = hadNoBuildAccessByUserId[a1] == true
            end

            return v2
        end,
        setHadNoBuildAccess = function(a1_2, a2_2)
            -- Line: 378
            -- upvalues: tryReadData (val), a2 (val), a1 (val)
            -- types: a1_2: string, a2_2: boolean
            local v1, v2

            local function v3(a1) -- Line: 379; upvalues: a1_2 (val), a2_2 (val)
                local v1 = if type(a1.hadNoBuildAccessByUserId) ~= "table" then
                    {}
                else
                    table.clone(a1.hadNoBuildAccessByUserId)
                v1[a1_2] = if not a2_2 then nil else true
                a1.hadNoBuildAccessByUserId = if next(v1) == nil then nil else v1
            end

            local v4, v5 = tryReadData()

            if not v4 then
                local v6, v7 = tryReadData()
                v1 = v6
                v2 = v7
            else
                v1 = true
                v2 = v5
            end

            if not v1 then
                return false
            end

            v3(v2)

            local success, err = pcall(a2.JSONEncode, a2, v2)

            if success and type(err) == "string" then
                return (pcall(function() -- Line: 329; upvalues: a1 (upval), err (val)
                    a1:SetItem("BuildAppStorageKey", err)
                    a1:Flush()
                end))
            end

            return false
        end,
        getDictationU13PolicyShown = function(a1) -- Line: 391; upvalues: tryReadData (val); types: a1: string
            local v1
            _, v1 = tryReadData()
            local dictationU13PolicyShownByUserId = v1.dictationU13PolicyShownByUserId
            local v2 = false

            if type(dictationU13PolicyShownByUserId) == "table" then
                v2 = dictationU13PolicyShownByUserId[a1] == true
            end

            return v2
        end,
        setDictationU13PolicyShown = function(a1_2) -- Line: 396; upvalues: tryReadData (val), a2 (val), a1 (val); types: a1_2: string
            local v1, v2

            local function v3(a1) -- Line: 397; upvalues: a1_2 (val)
                local v1 = if type(a1.dictationU13PolicyShownByUserId) ~= "table" then
                    {}
                else
                    table.clone(a1.dictationU13PolicyShownByUserId)
                v1[a1_2] = true
                a1.dictationU13PolicyShownByUserId = v1
            end

            local v4, v5 = tryReadData()

            if not v4 then
                local v6, v7 = tryReadData()
                v1 = v6
                v2 = v7
            else
                v1 = true
                v2 = v5
            end

            if not v1 then
                return false
            end

            local v8 = if type(v2.dictationU13PolicyShownByUserId) ~= "table" then
                {}
            else
                table.clone(v2.dictationU13PolicyShownByUserId)
            v8[a1_2] = true
            v2.dictationU13PolicyShownByUserId = v8
            local success, err = pcall(a2.JSONEncode, a2, v2)

            if success and type(err) == "string" then
                return (pcall(function() -- Line: 329; upvalues: a1 (upval), err (val)
                    a1:SetItem("BuildAppStorageKey", err)
                    a1:Flush()
                end))
            end

            return false
        end,
        getUnpublishedPlaytestModeTooltipDisplayCount = function() -- Line: 406; upvalues: tryReadData (val), u4 (ref)
            local v1
            _, v1 = tryReadData()
            local unpublishedPlaytestModeTooltipDisplayCount = v1.unpublishedPlaytestModeTooltipDisplayCount

            return (math.max(if type(unpublishedPlaytestModeTooltipDisplayCount) ~= "number" then 0 else if not (unpublishedPlaytestModeTooltipDisplayCount >= 0) then 0 else math.floor(unpublishedPlaytestModeTooltipDisplayCount), u4))
        end,
        incrementUnpublishedPlaytestModeTooltipDisplayCount = function() -- Line: 411; upvalues: FFlagBuildAdUpsell (upval), u4 (ref), tryReadData (val), a2 (val), a1 (val)
            local v1, v2, v3

            if not FFlagBuildAdUpsell then
                _, v1 = tryReadData()
                local v4 = v1
                local unpublishedPlaytestModeTooltipDisplayCount_2 = v4.unpublishedPlaytestModeTooltipDisplayCount
                v1 = math.max(if type(unpublishedPlaytestModeTooltipDisplayCount_2) ~= "number" then 0 else if not (unpublishedPlaytestModeTooltipDisplayCount_2 >= 0) then 0 else math.floor(unpublishedPlaytestModeTooltipDisplayCount_2), u4)
                    + 1
                u4 = v1
                v4.unpublishedPlaytestModeTooltipDisplayCount = v1
                local success_2, err_2 = pcall(a2.JSONEncode, a2, v4)

                if success_2 and type(err_2) == "string" then
                    return (pcall(function() -- Line: 329; upvalues: a1 (upval), err_2 (val)
                        a1:SetItem("BuildAppStorageKey", err_2)
                        a1:Flush()
                    end))
                end

                return false
            end

            local u2 = u4 + 1
            u4 = u2

            function v1(a1) -- Line: 415; upvalues: u2 (val), u4 (upval)
                local unpublishedPlaytestModeTooltipDisplayCount = a1.unpublishedPlaytestModeTooltipDisplayCount
                local v1 = math.max((if type(unpublishedPlaytestModeTooltipDisplayCount) ~= "number" then 0 else if not (unpublishedPlaytestModeTooltipDisplayCount >= 0) then 0 else math.floor(unpublishedPlaytestModeTooltipDisplayCount)) + 1, u2)
                u4 = v1
                a1.unpublishedPlaytestModeTooltipDisplayCount = v1
            end

            local v5, v6 = tryReadData()

            if not v5 then
                local v7, v8 = tryReadData()
                v2 = v7
                v3 = v8
            else
                v2 = true
                v3 = v6
            end

            if not v2 then
                return false
            end

            local unpublishedPlaytestModeTooltipDisplayCount = v3.unpublishedPlaytestModeTooltipDisplayCount
            v5 = math.max((if type(unpublishedPlaytestModeTooltipDisplayCount) ~= "number" then 0 else if not (unpublishedPlaytestModeTooltipDisplayCount >= 0) then 0 else math.floor(unpublishedPlaytestModeTooltipDisplayCount)) + 1, u2)
            u4 = v5
            v3.unpublishedPlaytestModeTooltipDisplayCount = v5
            local success, err = pcall(a2.JSONEncode, a2, v3)

            if success and type(err) == "string" then
                return (pcall(function() -- Line: 329; upvalues: a1 (upval), err (val)
                    a1:SetItem("BuildAppStorageKey", err)
                    a1:Flush()
                end))
            end

            return false
        end,
        wasPushNotificationsUpsellShownToday = function(a1) -- Line: 430; upvalues: u2 (ref), tryReadData (val); types: a1: userdata?
            local v1
            local v2 = (a1 or DateTime.now()):ToIsoDate()
            local v3 = u2
            local v4 = false

            if v3 ~= nil then
                v4 = (string.match(v3, "^(%d%d%d%d%-%d%d%-%d%d)"))
                    == string.match(v2, "^(%d%d%d%d%-%d%d%-%d%d)")
            end

            if v4 then
                return true
            end

            _, v1 = tryReadData()
            local pushNotificationsUpsell = v1.pushNotificationsUpsell
            v3 = false

            if type(pushNotificationsUpsell) == "table" then
                local lastShownAt = pushNotificationsUpsell.lastShownAt
                v3 = false

                if lastShownAt ~= nil then
                    v3 = (string.match(lastShownAt, "^(%d%d%d%d%-%d%d%-%d%d)"))
                        == string.match(v2, "^(%d%d%d%d%-%d%d%-%d%d)")
                end
            end

            return v3
        end,
        markPushNotificationsUpsellShown = function(a1_2)
            -- Line: 441
            -- upvalues: u2 (ref), FFlagBuildAdUpsell (upval), tryReadData (val), a2 (val), a1 (val)
            -- types: a1_2: userdata?
            local v1, v2
            local u7 = (a1_2 or DateTime.now()):ToIsoDate()
            u2 = u7

            if not FFlagBuildAdUpsell then
                _, v1 = tryReadData()
                local v3 = v1
                local pushNotificationsUpsell_2 = v3.pushNotificationsUpsell
                v1 = if type(pushNotificationsUpsell_2) ~= "table" then
                    {}
                else
                    table.clone(pushNotificationsUpsell_2)
                v1.lastShownAt = u7
                v3.pushNotificationsUpsell = v1
                local success_2, err_2 = pcall(a2.JSONEncode, a2, v3)

                if success_2 and type(err_2) == "string" then
                    return (pcall(function() -- Line: 329; upvalues: a1 (upval), err_2 (val)
                        a1:SetItem("BuildAppStorageKey", err_2)
                        a1:Flush()
                    end))
                end

                return false
            end

            local function v4(a1) -- Line: 446; upvalues: u7 (val)
                local pushNotificationsUpsell = a1.pushNotificationsUpsell
                local v1 = if type(pushNotificationsUpsell) ~= "table" then
                    {}
                else
                    table.clone(pushNotificationsUpsell)
                v1.lastShownAt = u7
                a1.pushNotificationsUpsell = v1
            end

            local v5, v6 = tryReadData()

            if not v5 then
                local v7, v8 = tryReadData()
                v1 = v7
                v2 = v8
            else
                v1 = true
                v2 = v6
            end

            if not v1 then
                return false
            end

            local pushNotificationsUpsell = v2.pushNotificationsUpsell
            v5 = if type(pushNotificationsUpsell) ~= "table" then
                {}
            else
                table.clone(pushNotificationsUpsell)
            v5.lastShownAt = u7
            v2.pushNotificationsUpsell = v5
            local success, err = pcall(a2.JSONEncode, a2, v2)

            if success and type(err) == "string" then
                return (pcall(function() -- Line: 329; upvalues: a1 (upval), err (val)
                    a1:SetItem("BuildAppStorageKey", err)
                    a1:Flush()
                end))
            end

            return false
        end,
        retryAdUpsellRead = function() -- Line: 499; upvalues: u6 (ref), loadAdUpsell (val)
            u6 = false
            return (loadAdUpsell())
        end,
        getAdUpsellState = function(a1, a2) -- Line: 775; upvalues: loadAdUpsell (val); types: a1: number, a2: string?
            local scheduler, v1, v2
            local v3, v4 = loadAdUpsell()

            if not v3 then
                v1 = false
                v2 = nil
                scheduler = nil
            elseif v4 ~= nil then
                v1 = true
                v2 = v4
                scheduler = v4.scheduler
            else
                v1 = false
                v2 = nil
                scheduler = nil
            end

            if v1 and v2 ~= nil and scheduler ~= nil then
                v3 = scheduler.universes[tostring(a1)]
                v4 = {}

                if a2 ~= nil then
                    for i, j in scheduler.anchors do
                        if j.universeId == a1 and j.sessionId == a2 then
                            table.insert(v4, (table.clone(j)))
                        end
                    end
                end

                local v5 = 0
                local v6 = nil
                local v7 = nil

                for k, n in scheduler.pendingMilestones, v6, v7 do
                    if n.universeId == a1 then
                        if a2 == nil or n.sessionId == nil or n.sessionId == a2 then
                            v5 = v5 + 1
                        end
                    end
                end

                local v8 = {isAvailable = true}
                local dismissedPermanently = true

                if v2.dismissedPermanently ~= true then
                    dismissedPermanently = false

                    if v3 ~= nil then
                        dismissedPermanently = v3.dismissedPermanently
                    end
                end

                v8.dismissedPermanently = dismissedPermanently
                v8.hasShownUpsell = if v3 == nil then false else v3.hasShownUpsell
                v8.anchors = v4
                v8.pendingMilestoneCount = v5

                return v8
            end

            return {
                isAvailable = false,
                dismissedPermanently = true,
                hasShownUpsell = false,
                pendingMilestoneCount = 0,
                anchors = {},
            }
        end,
        recordAdUpsellCompletedTurn = function(a1) -- Line: 690; upvalues: recordAdUpsellEvent (val); types: a1: table
            return recordAdUpsellEvent(a1)
        end,
        recordAdUpsellPublish = function(a1) -- Line: 694; upvalues: recordAdUpsellEvent (val); types: a1: table
            return recordAdUpsellEvent(a1)
        end,
        attachPendingAdUpsellMilestones = function(a1, a2, a3)
            -- Line: 698
            -- upvalues: loadAdUpsell (val), FFlagBuildAdUpsellPinned (upval), pruneAnchorCaps (val)
            -- upvalues: persistAdUpsellMutation (val)
            -- types: a1: number, a2: string, a3: string?
            local scheduler, v1, v2
            local v3, v4 = loadAdUpsell()

            if not v3 then
                v1 = false
                v2 = nil
                scheduler = nil
            elseif v4 ~= nil then
                v1 = true
                v2 = v4
                scheduler = v4.scheduler
            else
                v1 = false
                v2 = nil
                scheduler = nil
            end

            if v1 and v2 ~= nil and scheduler ~= nil then
                if v2.dismissedPermanently == true then
                    return true
                end

                v3 = {}
                v4 = false
                local v5 = nil
                local v6 = nil

                for i, j in scheduler.pendingMilestones, v5, v6 do
                    if j.universeId ~= a1 then
                        table.insert(v3, j)
                    elseif j.sessionId == nil then
                        if FFlagBuildAdUpsellPinned then
                            table.insert(
                                scheduler.anchors,
                                {
                                    impressed = false,
                                    id = j.id,
                                    universeId = a1,
                                    sessionId = a2,
                                    afterMessageKey = if not FFlagBuildAdUpsellPinned then a3 else nil,
                                    order = j.order,
                                }
                            )

                            v4 = true
                        elseif a3 == nil then
                            table.insert(v3, j)
                        else
                            table.insert(
                                scheduler.anchors,
                                {
                                    impressed = false,
                                    id = j.id,
                                    universeId = a1,
                                    sessionId = a2,
                                    afterMessageKey = if not FFlagBuildAdUpsellPinned then a3 else nil,
                                    order = j.order,
                                }
                            )

                            v4 = true
                        end
                    elseif j.sessionId ~= a2 then
                        table.insert(v3, j)
                    elseif FFlagBuildAdUpsellPinned then
                        table.insert(
                            scheduler.anchors,
                            {
                                impressed = false,
                                id = j.id,
                                universeId = a1,
                                sessionId = a2,
                                afterMessageKey = if not FFlagBuildAdUpsellPinned then a3 else nil,
                                order = j.order,
                            }
                        )

                        v4 = true
                    elseif a3 == nil then
                        table.insert(v3, j)
                    else
                        table.insert(
                            scheduler.anchors,
                            {
                                impressed = false,
                                id = j.id,
                                universeId = a1,
                                sessionId = a2,
                                afterMessageKey = if not FFlagBuildAdUpsellPinned then a3 else nil,
                                order = j.order,
                            }
                        )

                        v4 = true
                    end
                end

                if not v4 then
                    return true
                end

                scheduler.pendingMilestones = v3
                table.sort(
                    scheduler.anchors,
                    function(a1, a2) -- Line: 736
                        return a1.order < a2.order
                    end
                )

                pruneAnchorCaps(scheduler, a1, a2)

                return (persistAdUpsellMutation())
            end

            return false
        end,
        pruneAdUpsellAnchors = function(a1, a2, a3)
            -- Line: 743
            -- upvalues: FFlagBuildAdUpsellPinned (upval), loadAdUpsell (val), persistAdUpsellMutation (val)
            -- types: a1: number, a2: string, a3: table
            local scheduler, v1

            if FFlagBuildAdUpsellPinned then
                return true, false
            end

            local v2, v3 = loadAdUpsell()

            if not v2 then
                v1 = false
                scheduler = nil
            elseif v3 ~= nil then
                v1 = true
                scheduler = v3.scheduler
            else
                v1 = false
                scheduler = nil
            end

            if v1 and scheduler ~= nil then
                v2 = {}
                v3 = false
                local v4 = nil
                local v5 = nil

                for i, j in scheduler.anchors, v4, v5 do
                    if j.universeId ~= a1 or j.sessionId ~= a2 then
                        table.insert(v2, j)
                    elseif j.afterMessageKey == nil then
                        v3 = true
                    elseif a3[j.afterMessageKey] then
                        table.insert(v2, j)
                    else
                        v3 = true
                    end
                end

                if not v3 then
                    return true, false
                end

                scheduler.anchors = v2

                return persistAdUpsellMutation(), true
            end

            return false, false
        end,
        markAdUpsellAnchorImpressed = function(a1, a2, a3)
            -- Line: 814
            -- upvalues: loadAdUpsell (val), u8 (ref), u7 (ref), u10 (ref), scheduleAdUpsellWriteRetry (val)
            -- types: a1: number, a2: string, a3: string
            local scheduler, v1, v2
            local v3, v4 = loadAdUpsell()

            if not v3 then
                v1 = false
                v2 = nil
                scheduler = nil
            elseif v4 ~= nil then
                v1 = true
                v2 = v4
                scheduler = v4.scheduler
            else
                v1 = false
                v2 = nil
                scheduler = nil
            end

            if v1 and v2 ~= nil and scheduler ~= nil and v2.dismissedPermanently ~= true then
                for i, j in scheduler.anchors do
                    if j.universeId == a1 and j.sessionId == a2 and j.id == a3 then
                        if j.impressed then
                            return false
                        end

                        j.impressed = true
                        u8 = 0
                        u7 = true
                        u10 = u10 or false

                        scheduleAdUpsellWriteRetry()

                        return true
                    end
                end

                return false
            end

            return false
        end,
        markAdUpsellDismissedPermanently = function(a1)
            -- Line: 832
            -- upvalues: loadAdUpsell (val), tryReadData (val), sanitizeAdUpsellScheduler (upval), u5 (ref), u6 (ref)
            -- upvalues: u8 (ref), persistCachedAdUpsell (val), u7 (ref), u10 (ref), scheduleAdUpsellWriteRetry (val)
            -- upvalues: u9 (ref)
            -- types: a1: number
            local v1, v2, v3
            local v4, v5 = loadAdUpsell()

            if v4 and v5 ~= nil and v5.dismissedPermanently == true then
                return true
            end

            local v6 = false

            if not v4 or v5 == nil then
                local v7
                v3, v7 = tryReadData()

                if not v3 then
                    local v8, v9 = tryReadData()
                    v1 = v9
                else
                    v1 = v7
                end

                v2.dismissedPermanently = (if type(v1.adUpsell) ~= "table" then {} else table.clone(v1.adUpsell)).dismissedPermanently
                    == true
                v2.scheduler = sanitizeAdUpsellScheduler(v2.scheduler)
                u5 = v2
                u6 = false
                v6 = true
            end

            local scheduler = u5.scheduler
            v2 = tostring(a1)
            v1 = scheduler.universes[v2]

            if v1 == nil then
                scheduler.universes[v2] = {hasShownUpsell = false, dismissedPermanently = false, lastTouchedOrder = 0}
            end

            v1.hasShownUpsell = false
            v1.dismissedPermanently = true
            v2 = {}

            for i, j in scheduler.anchors do
                if j.universeId ~= a1 then
                    table.insert(v2, j)
                end
            end

            scheduler.anchors = v2
            v3 = {}

            for k, n in scheduler.pendingMilestones do
                if n.universeId ~= a1 then
                    table.insert(v3, n)
                end
            end

            scheduler.pendingMilestones = v3
            u8 = 0
            u8 = u8 + 1
            u7 = not persistCachedAdUpsell(v6)

            if not u7 then
                u8 = 0
                u10 = false

                if u9 ~= nil then
                    task.cancel(u9)

                    u9 = nil
                end
            else
                u10 = u10 or (if v6 then true else false)
                scheduleAdUpsellWriteRetry()
            end

            return not u7
        end,
        isPushNotificationsUpsellDismissedPermanently = function() -- Line: 873; upvalues: u3 (ref), tryReadData (val)
            local v1

            if u3 then
                return true
            end

            _, v1 = tryReadData()
            local pushNotificationsUpsell = v1.pushNotificationsUpsell
            local v2 = false

            if type(pushNotificationsUpsell) == "table" then
                v2 = pushNotificationsUpsell.dismissedPermanently == true
            end

            return v2
        end,
        markPushNotificationsUpsellDismissedPermanently = function() -- Line: 882; upvalues: u3 (ref), FFlagBuildAdUpsell (upval), tryReadData (val), a2 (val), a1 (val)
            local v1, v2
            u3 = true

            if not FFlagBuildAdUpsell then
                _, v1 = tryReadData()
                local v3 = v1
                local pushNotificationsUpsell_2 = v3.pushNotificationsUpsell
                v1 = if type(pushNotificationsUpsell_2) ~= "table" then
                    {}
                else
                    table.clone(pushNotificationsUpsell_2)
                v1.dismissedPermanently = true
                v3.pushNotificationsUpsell = v1
                local success_2, err_2 = pcall(a2.JSONEncode, a2, v3)

                if success_2 and type(err_2) == "string" then
                    return (pcall(function() -- Line: 329; upvalues: a1 (upval), err_2 (val)
                        a1:SetItem("BuildAppStorageKey", err_2)
                        a1:Flush()
                    end))
                end

                return false
            end

            local function v4(a1) -- Line: 886
                local pushNotificationsUpsell = a1.pushNotificationsUpsell
                local v1 = if type(pushNotificationsUpsell) ~= "table" then
                    {}
                else
                    table.clone(pushNotificationsUpsell)
                v1.dismissedPermanently = true
                a1.pushNotificationsUpsell = v1
            end

            local v5, v6 = tryReadData()

            if not v5 then
                local v7, v8 = tryReadData()
                v1 = v7
                v2 = v8
            else
                v1 = true
                v2 = v6
            end

            if not v1 then
                return false
            end

            local pushNotificationsUpsell = v2.pushNotificationsUpsell
            v5 = if type(pushNotificationsUpsell) ~= "table" then
                {}
            else
                table.clone(pushNotificationsUpsell)
            v5.dismissedPermanently = true
            v2.pushNotificationsUpsell = v5
            local success, err = pcall(a2.JSONEncode, a2, v2)

            if success and type(err) == "string" then
                return (pcall(function() -- Line: 329; upvalues: a1 (upval), err (val)
                    a1:SetItem("BuildAppStorageKey", err)
                    a1:Flush()
                end))
            end

            return false
        end,
        clearSessionCacheForTests = function()
            -- Line: 911
            -- upvalues: FFlagBuildAgentAdCampaignCard (upval), u11 (ref), u2 (ref), u3 (ref), u4 (ref), u5 (ref)
            -- upvalues: u6 (ref), u7 (ref), u8 (ref), u9 (ref), u10 (ref)
            if FFlagBuildAgentAdCampaignCard and u11 ~= nil then
                u11.reset()
            end

            u2 = nil
            u3 = false
            u4 = 0
            u5 = nil
            u6 = false
            u7 = false
            u8 = 0

            if u9 ~= nil then
                task.cancel(u9)
            end

            u9 = nil
            u10 = false
        end,
    }
end

local v3 = createBuildAppStorage(AppStorageService, HttpService)

return {
    STORAGE_KEY = "BuildAppStorageKey",
    AD_UPSELL_SCHEDULER_VERSION = 4,
    getAdCampaignCardStorage = if not FFlagBuildAgentAdCampaignCard then nil else v3.getAdCampaignCardStorage,
    getChatDraft = v3.getChatDraft,
    setChatDraft = v3.setChatDraft,
    getHadNoBuildAccess = v3.getHadNoBuildAccess,
    setHadNoBuildAccess = v3.setHadNoBuildAccess,
    getDictationU13PolicyShown = v3.getDictationU13PolicyShown,
    setDictationU13PolicyShown = v3.setDictationU13PolicyShown,
    getUnpublishedPlaytestModeTooltipDisplayCount = v3.getUnpublishedPlaytestModeTooltipDisplayCount,
    incrementUnpublishedPlaytestModeTooltipDisplayCount = v3.incrementUnpublishedPlaytestModeTooltipDisplayCount,
    wasPushNotificationsUpsellShownToday = v3.wasPushNotificationsUpsellShownToday,
    markPushNotificationsUpsellShown = v3.markPushNotificationsUpsellShown,
    retryAdUpsellRead = v3.retryAdUpsellRead,
    getAdUpsellState = v3.getAdUpsellState,
    recordAdUpsellCompletedTurn = v3.recordAdUpsellCompletedTurn,
    recordAdUpsellPublish = v3.recordAdUpsellPublish,
    attachPendingAdUpsellMilestones = v3.attachPendingAdUpsellMilestones,
    pruneAdUpsellAnchors = v3.pruneAdUpsellAnchors,
    markAdUpsellAnchorImpressed = v3.markAdUpsellAnchorImpressed,
    markAdUpsellDismissedPermanently = v3.markAdUpsellDismissedPermanently,
    isPushNotificationsUpsellDismissedPermanently = v3.isPushNotificationsUpsellDismissedPermanently,
    markPushNotificationsUpsellDismissedPermanently = v3.markPushNotificationsUpsellDismissedPermanently,
    clearSessionCacheForTests = v3.clearSessionCacheForTests,
    createForTests = createBuildAppStorage,
}