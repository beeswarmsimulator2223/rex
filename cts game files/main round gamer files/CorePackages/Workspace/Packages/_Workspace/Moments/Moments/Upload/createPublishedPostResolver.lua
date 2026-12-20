-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Upload.createPublishedPostResolver
-- Decompile time: 73.17 ms

local v1
local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent

require(Parent.MomentsTypes)

local Promise = require(Parent.Promise)
local SharedFlags = require(Parent.SharedFlags)
local Signals = require(Parent.Signals)

require(Parent.DataHydration.MomentsStoreTypes)

local MomentsGetMomentsUserStore = require(Parent.DataHydration.MomentsGetMomentsUserStore)
local getLocalUserId = require(Moments.Utils.getLocalUserId)
local shouldShowMomentInFeed = require(Moments.Stores.GetMomentsStore.shouldShowMomentInFeed)
local postLifecycleSubscription = require(script.Parent.postLifecycleSubscription)

game:DefineFastInt("MomentsPublishedPostPollIntervalSeconds", 10)
game:DefineFastInt("MomentsPublishedPostMaxPollAttempts", 30)

local u52 = nil

local function getLogger() -- Line: 44; upvalues: u52 (ref), Parent (val)
    if u52 == nil then
        u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
    end

    return u52
end

local u54 = 0

local function waitForLifecycleChange(a1, a2, a3, a4)
    -- Line: 98
    -- upvalues: Promise (val), Signals (val), postLifecycleSubscription (val)
    -- types: a1: number, a2: number, a3: number, a4: function
    local v1

    local function u4() -- Line: 104
    end

    local u5 = nil
    _, v1 = Promise.race({
        Promise.new(function(a1_2)
            -- Line: 106
            -- upvalues: u4 (ref), Signals (upval), postLifecycleSubscription (upval), a2 (val), a1 (val), u5 (ref)
            u4 = Signals.createEffect(function(a1_3)
                -- Line: 107
                -- upvalues: postLifecycleSubscription (upval), a2 (upval), a1 (upval), u5 (upval), a1_2 (val)
                if (postLifecycleSubscription.getWakeVersion(a1_3, a2)) ~= a1 and u5 == nil then
                    u5 = task.defer(function() -- Line: 110; upvalues: u5 (upval), a1_2 (upval)
                        u5 = nil
                        a1_2(true)
                    end)
                end
            end)
        end),
        (Promise.new(function(a1) -- Line: 117; upvalues: a4 (val), a3 (val)
            a4(a3)
            a1(false)
        end)),
    }):await()

    u4()

    if u5 ~= nil then
        task.cancel(u5)
    end

    return v1 == true
end

local function fetchPage(a1, a2, a3) -- Line: 129; types: a2: number, a3: string?
    local v1, v2 = a1.getFreshUserMoments(a2, a3):await()

    if v1 then
        return v2
    end

    return nil
end

local function addToSnapshot(a1, a2) -- Line: 136; types: a1: table
    local feedItemId

    for i, j in a2.moments do
        a1.knownMomentIds[j.momentId] = true
        feedItemId = j.recommendationMetadata.feedItemId

        if feedItemId ~= nil then
            a1.knownMomentIds[feedItemId] = true
        end
    end

    for k, n in a2.excludedMomentIds or {} do
        a1.knownMomentIds[n] = true
    end
end

local function isKnown(a1, a2) -- Line: 150; types: a1: table
    local feedItemId = a2.recommendationMetadata.feedItemId
    local v1 = true

    if a1.knownMomentIds[a2.momentId] ~= true then
        v1 = false

        if feedItemId ~= nil then
            v1 = a1.knownMomentIds[feedItemId] == true
        end
    end

    return v1
end

local function trim(a1) -- Line: 156; types: a1: string?
    return string.match(a1 or "", "^%s*(.-)%s*$") or ""
end

local function textMatches(a1, a2) -- Line: 161; types: a1: string?, a2: string?
    local v1 = string.match(a1 or "", "^%s*(.-)%s*$") or ""
    local v2 = string.match(a2 or "", "^%s*(.-)%s*$") or ""

    if v1 == v2 then
        return true
    end

    local v3 = utf8.len(v1)

    if v3 ~= nil and v3 == utf8.len(v2) then
        local v4 = {}

        for i, j in utf8.codes(v1) do
            table.insert(v4, j)
        end

        local v5 = 0

        for k, n in utf8.codes(v2) do
            v5 = v5 + 1

            if n ~= v4[v5] and n ~= 35 then
                return false
            end
        end

        return true
    end

    return false
end

local function getMusicAssetId(a1) -- Line: 185
    local music = if a1 == nil then nil else a1.music

    if music ~= nil then
        return (tonumber(music.assetId))
    end

    return nil
end

local function getOverlayTexts(a1) -- Line: 190
    local v1 = {}

    for i, j in if a1 == nil then {} else if a1.textOverlays == nil then {} else a1.textOverlays do
        table.insert(v1, j.text)
    end

    return v1
end

local function getTextLength(a1) -- Line: 201; types: a1: string?
    return (utf8.len(string.match(a1 or "", "^%s*(.-)%s*$") or ""))
end

local function overlayTextsMatch(a1, a2) -- Line: 206; upvalues: getOverlayTexts (val), textMatches (val)
    local v1 = getOverlayTexts(a1)
    local v2 = getOverlayTexts(a2)

    if #v1 ~= #v2 then
        return false
    end

    for i, j in v1 do
        if not textMatches(j, v2[i]) then
            return false
        end
    end

    return true
end

local function isKnownPlace(a1) -- Line: 220; types: a1: number?
    local v1 = false

    if a1 ~= nil then
        v1 = a1 > 0
    end

    return v1
end

local function placeMatches(a1, a2) -- Line: 224; types: a1: number?, a2: number?
    local v1 = false

    if a1 ~= nil then
        v1 = a1 > 0
    end

    local v2 = not v1

    if not v2 then
        v1 = false

        if a2 ~= nil then
            v1 = a2 > 0
        end

        v2 = not v1 or a1 == a2
    end

    return v2
end

local function evaluate(a1, a2, a3)
    -- Line: 228
    -- upvalues: shouldShowMomentInFeed (val), textMatches (val), overlayTextsMatch (val)
    -- types: a2: number, a3: table
    local metadata = a1.metadata
    local v1 = {moment = a1, position = a2, visible = shouldShowMomentInFeed(a1)}
    v1.captureType = metadata.captureType == a3.captureType
    v1.caption = textMatches(a3.description, metadata.description)
    local edits = a3.edits
    local music = if edits == nil then nil else edits.music
    local v2 = if music == nil then nil else tonumber(music.assetId)
    local edits_2 = metadata.edits
    local music_2 = if edits_2 == nil then nil else edits_2.music
    v1.music = v2 == (if music_2 == nil then nil else tonumber(music_2.assetId))
    v1.overlays = overlayTextsMatch(a3.edits, metadata.edits)
    local placeId = a3.placeId
    local placeId_2 = metadata.placeId
    local v3 = false

    if placeId ~= nil then
        v3 = placeId > 0
    end

    local v4 = not v3

    if not v4 then
        v3 = false

        if placeId_2 ~= nil then
            v3 = placeId_2 > 0
        end

        v4 = not v3 or placeId == placeId_2
    end

    v1.place = v4

    return v1
end

local function isMatch(a1) -- Line: 243; types: a1: table
    return a1.visible
        and a1.captureType
            and a1.caption and a1.music and a1.overlays and a1.place
end

local function findPublishedPost(a1, a2, a3) -- Line: 252; upvalues: evaluate (val); types: a2: table, a3: table
    local feedItemId, v1, visible
    local v2 = nil
    local v3 = {}
    local v4 = nil
    local v5 = nil
    local v6 = a2

    for i, j in a1.moments, v4, v5 do
        feedItemId = j.recommendationMetadata.feedItemId
        v1 = true

        if v6.knownMomentIds[j.momentId] ~= true then
            v1 = false

            if feedItemId ~= nil then
                v1 = v6.knownMomentIds[feedItemId] == true
            end
        end

        if not v1 then
            v1 = evaluate(j, i, v7)
            table.insert(v3, v1)

            if v2 == nil then
                visible = v1.visible
                    and v1.captureType
                        and v1.caption and v1.music and v1.overlays and v1.place

                if visible then
                    v2 = j
                end
            end
        end
    end

    return v2, v3
end

local function logIds(a1, a2) -- Line: 272; upvalues: u52 (ref), Parent (val); types: a1: string, a2: table
    local v1, v2, v3, v4
    local v5 = #a2
    local v6 = a2

    for i = 1, v5, 6 do
        v3 = math.min(i + 6 - 1, #v6)

        if u52 == nil then
            u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
        end

        v4 = u52
        v1 = tostring(i)
        v2 = table.concat(v6, ",", i, v3)

        v4:debug("event={} from={} ids=[{}]", v7, v1, v2)
    end
end

local function logSnapshotPage(a1, a2, a3)
    -- Line: 279
    -- upvalues: u52 (ref), Parent (val), logIds (val)
    -- types: a1: number, a2: number
    local excludedMomentIds = a3.excludedMomentIds or {}

    if u52 == nil then
        u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
    end

    u52:debug("event=published_post_snapshot_page resolverId={} page={} moments={} excluded={} hasNext={}", tostring(a1), tostring(a2), tostring(#a3.moments), tostring(#excludedMomentIds), (tostring(a3.nextCursor ~= nil)))

    local v1 = {}

    for i, j in a3.moments do
        table.insert(v1, (("%*:%*"):format(j.momentId, j.assetId)))
    end

    logIds("published_post_snapshot_moments", v1)
    logIds("published_post_snapshot_excluded", excludedMomentIds)
end

local function logExpectation(a1)
    -- Line: 297
    -- upvalues: u52 (ref), Parent (val), getOverlayTexts (val)
    -- types: a1: table
    if u52 == nil then
        u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
    end

    local v1 = u52
    local Name = a1.captureType.Name
    local description = a1.description
    local v2 = tostring((utf8.len((string.match(description or "", "^%s*(.-)%s*$")) or "")))
    local edits = a1.edits
    local music = if edits == nil then nil else edits.music

    v1:debug("event=published_post_expectation captureType={} captionLength={} musicAssetId={} overlayCount={} placeId={}", Name, v2, tostring(if music == nil then nil else tonumber(music.assetId)), tostring(#(getOverlayTexts(a1.edits))), (tostring(a1.placeId)))
end

local function logCandidate(a1, a2)
    -- Line: 308
    -- upvalues: u52 (ref), Parent (val), getOverlayTexts (val)
    -- types: a1: number, a2: table
    local moment = a2.moment
    local metadata = moment.metadata

    if u52 == nil then
        u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
    end

    local v1 = u52
    local v2 = tostring(a1)
    local v3 = tostring(a2.position)
    local momentId = moment.momentId
    local v4 = tostring(moment.recommendationMetadata.feedItemId)
    local v5 = tostring(moment.assetId)
    local v6 = tostring(moment.status)
    local v7 = tostring(a2.visible and a2.captureType and a2.caption and a2.music and a2.overlays and a2.place)
    local v8 = tostring(a2.visible)
    local v9 = tostring(a2.captureType)
    local v10 = tostring(a2.caption)
    local v11 = tostring(a2.music)
    local v12 = tostring(a2.overlays)
    local v13 = tostring(a2.place)
    local Name = metadata.captureType.Name
    local description = metadata.description
    local v14 = tostring((utf8.len((string.match(description or "", "^%s*(.-)%s*$")) or "")))
    local edits = metadata.edits
    local music_2 = if edits == nil then nil else edits.music

    v1:debug("event=published_post_candidate attempt={} position={} momentId={} feedItemId={} assetId={} status={} matched={} visible={} captureType={} caption={} music={} overlays={} place={} storedCaptureType={} storedCaptionLength={} storedMusicAssetId={} storedOverlayCount={} storedPlaceId={}", v2, v3, momentId, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, Name, v14, tostring(if music_2 == nil then nil else tonumber(music_2.assetId)), tostring(#(getOverlayTexts(metadata.edits))), (tostring(metadata.placeId)))
end

return function(a1, a2)
    -- Line: 334
    -- upvalues: MomentsGetMomentsUserStore (val), u54 (ref), u52 (ref), Parent (val), addToSnapshot (val)
    -- upvalues: logSnapshotPage (val), getLocalUserId (val), logExpectation (val), Promise (val), SharedFlags (val)
    -- upvalues: postLifecycleSubscription (val), waitForLifecycleChange (val), findPublishedPost (val)
    -- upvalues: logCandidate (val)
    -- types: a1: table, a2: table?
    local u3 = a2

    if not u3 then
        u3 = {}
    end

    local userStore = if u3.userStore == nil then
        MomentsGetMomentsUserStore(false)
    else
        u3.userStore
    local wait = u3.wait

    if not wait then
        function wait(a1) -- Line: 342; types: a1: number
            task.wait(a1)
        end
    end

    local u13 = 0
    local u14 = nil
    local u15 = nil

    local function takeSnapshot(a1)
        -- Line: 354
        -- upvalues: wait (val), userStore (val), u52 (upval), Parent (upval), u13 (ref), addToSnapshot (upval)
        -- upvalues: logSnapshotPage (upval)
        -- types: a1: number
        local v1, v2, v3, v4, v5

        for i = 1, 3 do
            if i > 1 then
                wait(2)
            end

            v4, v5 = userStore.getFreshUserMoments(a1, nil):await()

            if (if not v4 then nil else v5) ~= nil then
                break
            end

            if u52 == nil then
                u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
            end

            u52:debug("event=published_post_snapshot_read_failed resolverId={} attempt={}", tostring(u13), (tostring(i)))
        end

        if true then
            return nil
        end

        local v6 = {knownMomentIds = {}}
        addToSnapshot(v6, v1)
        logSnapshotPage(u13, 1, v1)

        local nextCursor = v1.nextCursor

        for j = 2, 3 do
            if nextCursor == nil then
                break
            end

            v2, v3 = userStore.getFreshUserMoments(a1, nextCursor):await()

            if (if not v2 then nil else v3) == nil then
                break
            end

            addToSnapshot(v6, v5)
            logSnapshotPage(u13, j, v5)

            nextCursor = if v5.nextCursor == nextCursor then nil else v5.nextCursor
        end

        return v6
    end

    return {
        captureSnapshot = function()
            -- Line: 395
            -- upvalues: u54 (upval), u13 (ref), u3 (val), u14 (ref), getLocalUserId (upval), u52 (upval)
            -- upvalues: Parent (upval), logExpectation (upval), a1 (val), u15 (ref), Promise (upval)
            -- upvalues: takeSnapshot (val)
            u54 = u54 + 1
            u13 = u54
            u14 = if u3.getLocalUserId == nil then getLocalUserId() else u3.getLocalUserId()

            if u52 == nil then
                u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
            end

            u52:debug("event=published_post_snapshot_started resolverId={} hasUser={}", tostring(u13), (tostring(u14 ~= nil)))
            logExpectation(a1)

            local u40 = u14
            u15 = Promise.new(function(a1)
                -- Line: 413
                -- upvalues: u40 (val), takeSnapshot (upval)
                -- types: a1: function
                a1(if u40 == nil then nil else takeSnapshot(u40))
            end)
        end,
        resolve = function(a1_2, a2)
            -- Line: 418
            -- upvalues: u15 (ref), u52 (upval), Parent (upval), u14 (ref), u13 (ref), SharedFlags (upval)
            -- upvalues: postLifecycleSubscription (upval), waitForLifecycleChange (upval), wait (val), u54 (upval)
            -- upvalues: userStore (val), findPublishedPost (upval), a1 (val), logCandidate (upval)
            -- types: a1_2: string?, a2: function?
            local FFlagMomentsOptimisticProfilePending, FFlagMomentsPostFeedbackListener, FastInt, FastInt_2,
                excludedMomentIds, feedItemId, feedItemId_2, moments, publishedMoment, v1, v2, v3, v4, v5, v6, v7, v8,
                v9, v10, v11, v12, v13, v14, v15, v16, v17
            local dispatch = 0

            while true do
                if dispatch < 42 then
                    if dispatch < 21 then
                        if dispatch < 10 then
                            if dispatch < 5 then
                                if dispatch < 2 then
                                    dispatch = if dispatch < 1 then
                                        if u15 ~= nil then 4 else 1
                                    else
                                        if u52 ~= nil then 3 else 2
                                elseif dispatch < 3 then
                                    u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
                                    dispatch = 3
                                elseif dispatch < 4 then
                                    u52:debug("event=published_post_unresolved reason=no_snapshot_started")
                                    return nil
                                else
                                    v12, v14 = u15:await()
                                    v15 = u14
                                    dispatch = if not v12 then 7 else 5
                                end
                            elseif dispatch < 7 then
                                dispatch = if dispatch < 6 then
                                    if v14 == nil then 7 else 6
                                else
                                    if v15 ~= nil then 10 else 7
                            elseif dispatch < 8 then
                                dispatch = if u52 ~= nil then 9 else 8
                            else
                                if not (dispatch < 9) then
                                    u52:debug("event=published_post_unresolved resolverId={} reason=snapshot_unavailable", (tostring(u13)))
                                    return nil
                                end

                                u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
                                dispatch = 9
                            end
                        elseif dispatch < 15 then
                            if dispatch < 12 then
                                if dispatch < 11 then
                                    FastInt = game:GetFastInt("MomentsPublishedPostPollIntervalSeconds")
                                    FastInt_2 = game:GetFastInt("MomentsPublishedPostMaxPollAttempts")
                                    dispatch = if u52 ~= nil then 12 else 11
                                else
                                    u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
                                    dispatch = 12
                                end
                            elseif dispatch < 13 then
                                u52:debug("event=published_post_polling resolverId={} intervalSeconds={} maxAttempts={}", tostring(u13), tostring(FastInt), (tostring(FastInt_2)))

                                FFlagMomentsOptimisticProfilePending = SharedFlags.FFlagMomentsOptimisticProfilePending
                                dispatch = if not FFlagMomentsOptimisticProfilePending then 16 else 13
                            elseif dispatch < 14 then
                                dispatch = if a1_2 ~= nil then 15 else 14
                            else
                                FFlagMomentsOptimisticProfilePending = false
                                dispatch = 16
                            end
                        elseif dispatch < 18 then
                            if dispatch < 16 then
                                FFlagMomentsOptimisticProfilePending = true
                                dispatch = 16
                            elseif dispatch < 17 then
                                dispatch = if not FFlagMomentsOptimisticProfilePending then 18 else 17
                            else
                                v16 = postLifecycleSubscription.getWakeVersion(false, v15)
                                dispatch = 19
                            end
                        elseif dispatch < 19 then
                            v16 = 0
                            dispatch = 19
                        elseif dispatch < 20 then
                            v17 = os.clock() + FastInt
                            v2 = 0
                            v3 = 0
                            v4 = false
                            v5 = a2
                            dispatch = 20
                        else
                            dispatch = if v2 < FastInt_2 then 23 else 21
                        end
                    elseif dispatch < 31 then
                        if dispatch < 26 then
                            dispatch = if dispatch < 23 then
                                if dispatch < 22 then
                                    if not SharedFlags.FFlagMomentsPostFeedbackListener then 107 else 22
                                else
                                    if not v4 then 107 else 23
                            else
                                if dispatch < 24 then
                                    if not SharedFlags.FFlagMomentsPostFeedbackListener then 27 else 24
                                else
                                    if dispatch < 25 then
                                        if not (FastInt_2 <= v2) then 27 else 25
                                    else
                                        if v5 == nil then 27 else 26
                        elseif dispatch < 28 then
                            if dispatch < 27 then
                                v5()

                                v5 = nil
                                dispatch = 27
                            else
                                dispatch = if not FFlagMomentsOptimisticProfilePending then 32 else 28
                            end
                        elseif dispatch < 29 then
                            dispatch = if not (v3 > 0) then 31 else 29
                        elseif dispatch < 30 then
                            dispatch = if waitForLifecycleChange(v16, v15, math.max(0, v17 - (os.clock())), wait) then
                                31
                            else
                                30
                        else
                            v2 = v2 + 1
                            v17 = os.clock() + FastInt
                            dispatch = 31
                        end
                    elseif dispatch < 36 then
                        if dispatch < 33 then
                            if dispatch < 32 then
                                v16 = postLifecycleSubscription.getWakeVersion(false, v15)
                            else
                                wait(FastInt)

                                v2 = v2 + 1
                            end

                            dispatch = 33
                        elseif dispatch < 34 then
                            v3 = v3 + 1
                            v6 = false
                            dispatch = if u13 == 0 then 37 else 34
                        elseif dispatch < 35 then
                            dispatch = if u13 == u54 then 36 else 35
                        else
                            v6 = false
                            dispatch = 37
                        end
                    elseif dispatch < 39 then
                        if dispatch < 37 then
                            v6 = true
                            dispatch = 37
                        else
                            dispatch = if dispatch < 38 then
                                if v6 then 43 else 38
                            else
                                if not SharedFlags.FFlagMomentsOptimisticProfilePending then 40 else 39
                        end
                    elseif dispatch < 40 then
                        dispatch = if v1 ~= nil then 43 else 40
                    elseif dispatch < 41 then
                        dispatch = if u52 ~= nil then 42 else 41
                    else
                        u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
                        dispatch = 42
                    end
                elseif dispatch < 86 then
                    if dispatch < 63 then
                        if dispatch < 47 then
                            if dispatch < 44 then
                                if dispatch < 43 then
                                    u52:debug("event=published_post_unresolved resolverId={} reason=superseded attempt={}", tostring(u13), (tostring(v3)))
                                    return nil
                                else
                                    dispatch = if not SharedFlags.FFlagMomentsOptimisticProfilePending then
                                        63
                                    else
                                        44
                                end
                            elseif dispatch < 45 then
                                dispatch = if v1 == nil then 63 else 45
                            elseif dispatch < 46 then
                                v6 = false
                                v7 = userStore.getPendingUserMoments(false)[v15]
                                dispatch = if v7 then 47 else 46
                            else
                                v7 = {}
                                dispatch = 47
                            end
                        elseif dispatch < 55 then
                            if not (dispatch < 50) then
                                return i25.publishedMoment
                            end

                            v8 = v7
                            v9 = nil
                            v10 = nil
                            local dispatchExit = nil

                            for i24, i25 in v8, v9, v10 do
                                local dispatch2 = 48

                                while true do
                                    if dispatch2 < 54 then
                                        if dispatch2 < 51 then
                                            if not (dispatch2 < 49) then
                                                if i25.publishedMoment ~= nil then
                                                    return i25.publishedMoment
                                                end

                                                dispatch2 = 51
                                            elseif i25.moment.momentId ~= v1 then
                                                break
                                            else
                                                dispatch2 = 49
                                            end
                                        elseif dispatch2 < 52 then
                                            dispatch2 = if not SharedFlags.FFlagMomentsPostFeedbackListener then
                                                56
                                            else
                                                52
                                        elseif dispatch2 < 53 then
                                            dispatch2 = if i25.status ~= "Moderated" then 56 else 53
                                        elseif u52 ~= nil then
                                            u52:debug("event=published_post_unresolved resolverId={} reason=moderated attempt={}", tostring(u13), (tostring(v3)))
                                            return nil
                                        else
                                            dispatch2 = 54
                                        end
                                    elseif dispatch2 < 57 then
                                        if dispatch2 < 56 then
                                            u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
                                            u52:debug("event=published_post_unresolved resolverId={} reason=moderated attempt={}", tostring(u13), (tostring(v3)))

                                            return nil
                                        else
                                            v6 = true
                                            FFlagMomentsPostFeedbackListener = SharedFlags.FFlagMomentsPostFeedbackListener
                                            dispatch2 = if not FFlagMomentsPostFeedbackListener then 59 else 57
                                        end
                                    elseif dispatch2 < 58 then
                                        FFlagMomentsPostFeedbackListener = false
                                        dispatch2 = if i25.correlationId == nil then 59 else 58
                                    else
                                        if not (dispatch2 < 59) then
                                            v4 = FFlagMomentsPostFeedbackListener
                                            dispatchExit = 61
                                            break
                                        end

                                        FFlagMomentsPostFeedbackListener = not postLifecycleSubscription.hasPostOutcome(v1)
                                        dispatch2 = 59
                                    end
                                end

                                if dispatchExit then
                                    break
                                end
                            end

                            if not dispatchExit then end

                            dispatch = 61
                        elseif dispatch < 61 then
                            u52:debug("event=published_post_unresolved resolverId={} reason=moderated attempt={}", tostring(u13), (tostring(v3)))
                            return nil
                        else
                            if not (dispatch < 62) then
                                return nil
                            end

                            dispatch = if v6 then 63 else 62
                        end
                    elseif dispatch < 68 then
                        if dispatch < 65 then
                            if dispatch < 64 then
                                v8, v9 = userStore.getFreshUserMoments(v15, nil):await()
                                dispatch = if not v8 then 65 else 64
                            else
                                v6 = v9
                                dispatch = 66
                            end
                        elseif dispatch < 66 then
                            v6 = nil
                            dispatch = 66
                        else
                            dispatch = if dispatch < 67 then
                                if not SharedFlags.FFlagMomentsOptimisticProfilePending then 87 else 67
                            else
                                if v1 == nil then 87 else 68
                        end
                    elseif dispatch < 71 then
                        if dispatch < 69 then
                            dispatch = if v6 == nil then 87 else 69
                        elseif dispatch < 70 then
                            v7 = {}
                            v8 = userStore.getPendingUserMoments(false)[v15]
                            dispatch = if v8 then 71 else 70
                        else
                            v8 = {}
                            dispatch = 71
                        end
                    elseif dispatch < 75 then
                        v9 = v8
                        v10 = nil
                        v11 = nil
                        local dispatchExit2 = nil

                        for i26, i27 in v9, v10, v11 do
                            local dispatch3 = 72

                            while true do
                                if dispatch3 < 76 then
                                    if dispatch3 < 73 then
                                        publishedMoment = i27.publishedMoment

                                        if publishedMoment == nil then
                                            break
                                        else
                                            dispatch3 = 73
                                        end
                                    elseif dispatch3 < 74 then
                                        dispatch3 = if not SharedFlags.FFlagMomentsPostFeedbackListener then
                                            76
                                        else
                                            74
                                    else
                                        if i27.moment.momentId == v1 then
                                            return publishedMoment
                                        end

                                        dispatch3 = 76
                                    end
                                elseif dispatch3 < 77 then
                                    v7[publishedMoment.momentId] = true
                                    feedItemId_2 = publishedMoment.recommendationMetadata.feedItemId

                                    if feedItemId_2 == nil then
                                        break
                                    else
                                        dispatch3 = 77
                                    end
                                else
                                    if not (dispatch3 < 78) then
                                        v7[feedItemId_2] = true
                                        break
                                    end

                                    if feedItemId_2 == "" then
                                        break
                                    else
                                        dispatch3 = 78
                                    end
                                end
                            end

                            if dispatchExit2 then
                                break
                            end
                        end

                        dispatch = 80
                    elseif dispatch < 80 then
                        return publishedMoment
                    else
                        v9 = {}
                        moments = v6.moments
                        v11 = nil
                        v13 = nil
                        local dispatchExit3 = nil

                        for i28, i29 in moments, v11, v13 do
                            local dispatch4 = 81

                            while true do
                                if not (dispatch4 < 83) then
                                    if not (dispatch4 < 84) then
                                        table.insert(v9, i29)
                                        break
                                    end

                                    if v7[feedItemId] then
                                        break
                                    else
                                        dispatch4 = 84
                                    end
                                elseif dispatch4 < 82 then
                                    feedItemId = i29.recommendationMetadata.feedItemId

                                    if v7[i29.momentId] then
                                        break
                                    else
                                        dispatch4 = 82
                                    end
                                else
                                    dispatch4 = if feedItemId == nil then 84 else 83
                                end
                            end

                            if dispatchExit3 then
                                break
                            end
                        end

                        dispatch = 86
                    end
                elseif dispatch < 99 then
                    if dispatch < 91 then
                        if dispatch < 88 then
                            if dispatch < 87 then
                                v6 = table.clone(v6)
                                v6.moments = v9
                                dispatch = 87
                            else
                                dispatch = if v6 ~= nil then 91 else 88
                            end
                        elseif dispatch < 89 then
                            dispatch = if u52 ~= nil then 90 else 89
                        elseif dispatch < 90 then
                            u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
                            dispatch = 90
                        else
                            u52:debug("event=published_post_poll_read_failed resolverId={} attempt={}", tostring(u13), (tostring(v3)))

                            dispatch = 106
                        end
                    elseif dispatch < 94 then
                        if dispatch < 92 then
                            v7, v8 = findPublishedPost(v6, v14, a1)
                            excludedMomentIds = v6.excludedMomentIds
                            dispatch = if excludedMomentIds then 93 else 92
                        elseif dispatch < 93 then
                            excludedMomentIds = {}
                            dispatch = 93
                        else
                            dispatch = if u52 ~= nil then 95 else 94
                        end
                    elseif dispatch < 95 then
                        u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
                        dispatch = 95
                    elseif dispatch < 98 then
                        u52:debug("event=published_post_poll resolverId={} attempt={} moments={} excluded={} unknown={}", tostring(u13), tostring(v3), tostring(#v6.moments), tostring(#excludedMomentIds), (tostring(#v8)))

                        v10 = v8
                        v11 = nil
                        v13 = nil
                        local dispatchExit4 = nil

                        for i30, i31 in v10, v11, v13 do
                            local dispatch5 = 96

                            while true do
                                logCandidate(v3, i31)
                                break
                            end

                            if dispatchExit4 then
                                break
                            end
                        end

                        dispatch = 98
                    else
                        dispatch = if v7 == nil then 106 else 99
                    end
                elseif dispatch < 104 then
                    if dispatch < 101 then
                        dispatch = if dispatch < 100 then
                            if not SharedFlags.FFlagMomentsOptimisticProfilePending then 103 else 100
                        else
                            if v1 == nil then 103 else 101
                    elseif dispatch < 102 then
                        dispatch = if userStore.resolvePendingUserMoment(v15, v1, v7) then 103 else 102
                    elseif dispatch < 103 then
                        return nil
                    else
                        userStore.invalidateUser(v15)

                        dispatch = if u52 ~= nil then 105 else 104
                    end
                elseif dispatch < 107 then
                    if dispatch < 105 then
                        u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
                        dispatch = 105
                    elseif dispatch < 106 then
                        u52:debug("event=published_post_resolved resolverId={} attempt={} momentId={} feedItemId={} assetId={}", tostring(u13), tostring(v3), v7.momentId, tostring(v7.recommendationMetadata.feedItemId), (tostring(v7.assetId)))
                        return v7
                    else
                        dispatch = 20
                    end
                elseif dispatch < 108 then
                    dispatch = if u52 ~= nil then 109 else 108
                else
                    if not (dispatch < 109) then
                        u52:debug("event=published_post_unresolved resolverId={} reason=budget_exhausted attempts={}", tostring(u13), (tostring(FastInt_2)))
                        return nil
                    end

                    u52 = require(Parent.Loggers).Logger:new("Moments.Upload")
                    dispatch = 109
                end
            end
        end,
        isCurrent = function() -- Line: 350; upvalues: u13 (ref), u54 (upval)
            local v1 = false

            if u13 ~= 0 then
                v1 = u13 == u54
            end

            return v1
        end,
    }
end