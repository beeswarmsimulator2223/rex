-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.MessageUtilities.feedbackIcons
-- Decompile time: 18.43 ms

local fetchVersionNote
local HttpService = game:GetService("HttpService")
local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Promise = require(Parent.Promise)
local CreatorAgentChat = require(Parent.DataHydration.CreatorAgentChat)
local PlaceVersionHistory = require(Parent.DataHydration.PlaceVersionHistory)

require(BuildExperience.Chat.chatTypes)

local FeedbackAction = require(script.Parent.FeedbackAction)
require(script.Parent.UserFeedback)

local GetAgentRollbackRequestStore = require(BuildExperience.Stores.GetAgentRollbackRequestStore)
local IconName = Foundation.Enums.IconName
local debug = CreatorAgentChat.debug
local u51 = game:DefineFastInt("BuildAgentRollbackNoteTimeoutSeconds", 5)

local function formatDebugValue(a1) -- Line: 83; upvalues: HttpService (val)
    if typeof(a1) == "table" then
        local success, err = pcall(function() -- Line: 85; upvalues: HttpService (upval), a1 (val)
            return HttpService:JSONEncode(a1)
        end)

        if success then
            return err
        end
    end

    return (tostring(a1))
end

local function getVersionNumber(a1) -- Line: 95
    return (tonumber(a1.version))
end

local function findVersionNote(a1, a2) -- Line: 99; types: a2: number
    if a1 ~= nil and typeof(a1.placeVersions) == "table" then
        for i, j in a1.placeVersions do
            if tonumber(j.version) == a2 then
                return {title = j.title, description = j.description}
            end
        end

        return nil
    end

    return nil
end

function fetchVersionNote(a1, a2, a3, a4, a5)
    -- Line: 116
    -- upvalues: Promise (val), findVersionNote (val), fetchVersionNote (val)
    -- types: a2: number, a3: number, a4: string?, a5: number
    if a5 <= 0 then
        return Promise.resolve(nil)
    end

    return (a1.fetchPageHistory(
        a2,
        {cursor = a4}
    )):andThen(function(a1_2)
        -- Line: 126
        -- upvalues: findVersionNote (upval), a3 (val), fetchVersionNote (upval), a1 (val), a2 (val), a5 (val)
        local v1 = findVersionNote(a1_2, a3)

        if v1 ~= nil then
            return v1
        end

        if a1_2.nextCursor ~= nil and a1_2.nextCursor ~= "" then
            return fetchVersionNote(a1, a2, a3, a1_2.nextCursor, a5 - 1)
        end

        return nil
    end)
end

return {
    canRevert = function(a1) -- Line: 50
        local v1 = false

        if a1.placeId ~= nil then
            local rollbackTargetVersionNumber

            if a1.rollbackTargetVersionNumber == nil then
                local publishedVersionNumber = a1.publishedVersionNumber
                rollbackTargetVersionNumber = if publishedVersionNumber == nil then
                    nil
                else
                    if not (publishedVersionNumber > 1) then nil else publishedVersionNumber - 1
            else
                rollbackTargetVersionNumber = a1.rollbackTargetVersionNumber
            end

            v1 = rollbackTargetVersionNumber ~= nil
        end

        return v1
    end,
    getRollbackTargetVersionNumber = function(a1) -- Line: 37
        if a1.rollbackTargetVersionNumber ~= nil then
            return a1.rollbackTargetVersionNumber
        end

        local publishedVersionNumber = a1.publishedVersionNumber

        if publishedVersionNumber ~= nil and publishedVersionNumber > 1 then
            return publishedVersionNumber - 1
        end

        return nil
    end,
    getFeedbackIcons = function(a1) -- Line: 54; upvalues: IconName (val), FeedbackAction (val); types: a1: table?
        local isRatingDisabled
        local v1 = {}

        if a1 ~= nil and a1.includeCopy then
            local v2 = {}
            local copyIconName = a1.copyIconName or IconName.TwoStackedSquares
            v2.iconName = copyIconName
            v2.action = FeedbackAction.COPY
            v2.testId = a1.copyTestId

            table.insert(v1, v2)
        end

        table.insert(
            v1,
            {
                iconName = IconName.ThumbUp,
                action = FeedbackAction.THUMBS_UP,
                isDisabled = if a1 == nil then nil else a1.isRatingDisabled,
            }
        )

        table.insert(
            v1,
            {
                iconName = IconName.ThumbDown,
                action = FeedbackAction.THUMBS_DOWN,
                isDisabled = isRatingDisabled,
            }
        )

        if a1 ~= nil and a1.includeRevert then
            table.insert(
                v1,
                {
                    allowRepeatedActivation = true,
                    iconName = IconName.ArrowCurlToLeft,
                    action = FeedbackAction.REVERT,
                    isDisabled = a1.isRevertDisabled,
                }
            )
        end

        return v1
    end,
    requestAgentRollback = function(a1)
        -- Line: 138
        -- upvalues: debug (val), Promise (val), GetAgentRollbackRequestStore (val), PlaceVersionHistory (val)
        -- upvalues: findVersionNote (val), fetchVersionNote (val), u51 (val), HttpService (val)
        local rollbackTargetVersionNumber
        local placeId = a1.placeId

        if a1.rollbackTargetVersionNumber == nil then
            local publishedVersionNumber = a1.publishedVersionNumber
            rollbackTargetVersionNumber = if publishedVersionNumber == nil then
                nil
            else
                if not (publishedVersionNumber > 1) then nil else publishedVersionNumber - 1
        else
            rollbackTargetVersionNumber = a1.rollbackTargetVersionNumber
        end

        if placeId ~= nil and rollbackTargetVersionNumber ~= nil then
            local u13 = GetAgentRollbackRequestStore(false)
            local u19, v1 = u13.beginRequest({universeId = a1.universeId, placeId = placeId})

            if u19 ~= nil then
                local u23 = PlaceVersionHistory.getPlaceVersionHistoryStore()
                local v2 = u23.fetchPageHistory(
                    placeId,
                    {}
                )
                local u28 = 3
                v2 = v2:andThen(function(a1)
                    -- Line: 126
                    -- upvalues: findVersionNote (upval), rollbackTargetVersionNumber (val), fetchVersionNote (upval)
                    -- upvalues: u23 (val), placeId (val), u28 (val)
                    local v1 = findVersionNote(a1, rollbackTargetVersionNumber)

                    if v1 ~= nil then
                        return v1
                    end

                    if a1.nextCursor ~= nil and a1.nextCursor ~= "" then
                        return fetchVersionNote(u23, placeId, rollbackTargetVersionNumber, a1.nextCursor, u28 - 1)
                    end

                    return nil
                end)
                v2 = v2:timeout(u51)
                v2 = v2:catch(function(a1)
                    -- Line: 157
                    -- upvalues: debug (upval), placeId (val), rollbackTargetVersionNumber (val), HttpService (upval)
                    local v1
                    local log = debug.log
                    local v2 = {placeId = placeId, restoredVersion = rollbackTargetVersionNumber}

                    if typeof(a1) ~= "table" then
                        v1 = tostring(a1)
                    else
                        local success, err = pcall(function() -- Line: 85; upvalues: HttpService (upval), a1 (val)
                            return HttpService:JSONEncode(a1)
                        end)
                        v1 = if not success then tostring(a1) else err
                    end

                    v2.error = v1
                    v2.rawError = a1

                    log("warn", "agent feedback revert source note load failed", v2)

                    return nil
                end)
                v2 = v2:andThen(function(a1)
                    -- Line: 166
                    -- upvalues: u13 (val), u19 (val), rollbackTargetVersionNumber (val)
                    u13.setRequestData(
                        u19,
                        {
                            versionNumber = rollbackTargetVersionNumber,
                            noteTitle = if a1 ~= nil then a1.title else nil,
                            noteDescription = if a1 ~= nil then a1.description else nil,
                        }
                    )
                end)

                v2:catch(function(a1)
                    -- Line: 173
                    -- upvalues: debug (upval), placeId (val), rollbackTargetVersionNumber (val), HttpService (upval)
                    -- upvalues: u13 (val), u19 (val)
                    local v1
                    local log = debug.log
                    local v2 = {placeId = placeId, restoredVersion = rollbackTargetVersionNumber}

                    if typeof(a1) ~= "table" then
                        v1 = tostring(a1)
                    else
                        local success, err = pcall(function() -- Line: 85; upvalues: HttpService (upval), a1 (val)
                            return HttpService:JSONEncode(a1)
                        end)
                        v1 = if not success then tostring(a1) else err
                    end

                    v2.error = v1
                    v2.rawError = a1

                    log("warn", "agent feedback revert request preparation failed", v2)
                    u13.failRequest(u19)
                end)
            end

            return v1:catch(function(a1)
                -- Line: 183
                -- upvalues: debug (upval), placeId (val), rollbackTargetVersionNumber (val), HttpService (upval)
                local v1
                local log = debug.log
                local v2 = {placeId = placeId, versionToRollback = rollbackTargetVersionNumber}

                if typeof(a1) ~= "table" then
                    v1 = tostring(a1)
                else
                    local success, err = pcall(function() -- Line: 85; upvalues: HttpService (upval), a1 (val)
                        return HttpService:JSONEncode(a1)
                    end)
                    v1 = if not success then tostring(a1) else err
                end

                v2.error = v1
                v2.rawError = a1

                log("warn", "agent feedback revert request failed", v2)
                error(a1)
            end)
        end

        debug.log(
            "warn",
            "agent feedback revert missing rollback ids",
            {feedbackIds = a1}
        )

        return Promise.reject("agent_rollback_missing_ids")
    end,
}