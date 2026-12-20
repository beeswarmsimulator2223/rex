-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.ChatSession.historyPageUtils
-- Decompile time: 8.79 ms

require(script.Parent.Parent.types)
return {
    awaitRequestState = function(a1, a2, a3) -- Line: 10; types: a2: number, a3: function?
        while a1(false).status == "pending" do
            if a2 <= os.clock() then
                return a1(false)
            end

            if a3 ~= nil and a3() then
                return a1(false)
            end

            task.wait()
        end

        return a1(false)
    end,
    awaitRequestStateCancelled = function(a1, a2) -- Line: 24; types: a2: function
        while a1(false).status == "pending" do
            if a2() then
                break
            end

            task.wait()
        end

        return a1(false)
    end,
    getMaxHistorySequenceId = function(a1) -- Line: 34; types: a1: table
        local sequenceId
        local v1 = nil
        local v2 = nil
        local v3 = nil

        for i, j in a1, v2, v3 do
            sequenceId = j.sequenceId

            if typeof(sequenceId) == "number" then
                if v1 == nil or v1 < sequenceId then
                    v1 = sequenceId
                end
            end
        end

        return v1
    end,
    getSessionLoadHistory = function(a1) -- Line: 45
        local history = if a1 == nil then nil else a1.history

        if typeof(history) == "table" then
            return history
        end

        return {}
    end,
    getNextHistoryPageToken = function(a1) -- Line: 50
        local nextHistoryPageToken = if a1 == nil then nil else a1.nextHistoryPageToken

        if typeof(nextHistoryPageToken) == "string" and nextHistoryPageToken ~= "" then
            return nextHistoryPageToken
        end

        return nil
    end,
    collectSequenceIds = function(a1) -- Line: 55; types: a1: table
        local sequenceId
        local v1 = {}

        for i, j in a1 do
            sequenceId = j.sequenceId

            if typeof(sequenceId) == "number" then
                v1[sequenceId] = true
            end
        end

        return v1
    end,
    historyOverlapsSequenceIds = function(a1, a2) -- Line: 66; types: a1: table, a2: table
        local sequenceId

        for i, j in a1 do
            sequenceId = j.sequenceId

            if typeof(sequenceId) == "number" and a2[sequenceId] then
                return true
            end
        end

        return false
    end,
    appendUniqueHistoryBySequenceId = function(a1, a2, a3) -- Line: 76; types: a1: table, a2: table, a3: table
        local sequenceId
        local v1 = 0
        local v2 = nil
        local v3 = nil
        local v4, v5 = a3, a1

        for i, j in a2, v2, v3 do
            sequenceId = j.sequenceId

            if typeof(sequenceId) ~= "number" or not v4[sequenceId] then
                if typeof(sequenceId) == "number" then
                    v4[sequenceId] = true
                end

                table.insert(v5, j)

                v1 = v1 + 1
            end
        end

        return v1
    end,
    cloneHistoryBySequenceId = function(a1) -- Line: 95; types: a1: table
        return table.clone(a1)
    end,
    resolveNonNegativeNumber = function(a1, a2) -- Line: 99; types: a1: number?, a2: number
        if typeof(a1) == "number" and a1 >= 0 then
            return a1
        end

        return a2
    end,
    resolvePositiveNumber = function(a1, a2) -- Line: 106; types: a1: number?, a2: number
        if typeof(a1) == "number" and a1 > 0 then
            return a1
        end

        return a2
    end,
}