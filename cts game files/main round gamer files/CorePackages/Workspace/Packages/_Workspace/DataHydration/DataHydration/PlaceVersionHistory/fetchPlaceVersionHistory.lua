-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.PlaceVersionHistory.fetchPlaceVersionHistory
-- Decompile time: 11.48 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local HttpClient = require(Parent.HttpClient)
local UrlBase = require(Parent.UrlBuilder).UrlBase
local withCsrfRetry = require(DataHydration.withCsrfRetry)

require(script.Parent.PlaceVersionHistoryStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function debugRestore(a1) -- Line: 21; types: a1: string
    print((("[PlaceVersionHistoryRestoreDebug] %*"):format(a1)))
end

local function debugNote(a1) -- Line: 25; types: a1: string
    print((("[PlaceVersionHistoryNoteDebug] %*"):format(a1)))
end

local function bodyPreview(a1) -- Line: 29
    if a1 == nil then
        return "nil"
    end

    local v1 = string.gsub(if typeof(a1) ~= "buffer" then tostring(a1) else buffer.tostring(a1), "[\r\n]+", " ")

    if #v1 > 500 then
        return (string.sub(v1, 1, 500)) .. "..."
    end

    return v1
end

local function appendQuery(a1, a2) -- Line: 43; types: a1: string, a2: table
    local v1
    local v2 = false
    local v3 = {}

    for i, j in a2 do
        if j ~= nil then
            v2 = true
            v1 = tostring(j)

            table.insert(v3, (("%s=%s"):format(i, v1)))
        end
    end

    if not v2 then
        return a1
    end

    return a1
        .. (if string.find(a1, "?", 1, true) == nil then "?" else "&")
            .. table.concat(v3, "&")
end

local function historyUrl(a1, a2, a3) -- Line: 60; upvalues: appendQuery (val); types: a1: string, a2: number
    local v1 = ("%s/place-version-history-api/v1/%d/history"):format(a1, a2)

    if a3 == nil then
        return (appendQuery(
            v1,
            {pageSize = 100}
        ))
    end

    local v2 = {cursor = a3.cursor}
    local pageSize = a3.pageSize or a3.limit
    v2.pageSize = pageSize
    v2.isPublished = a3.isPublished

    return (appendQuery(v1, v2))
end

local function notesUrl(a1, a2, a3) -- Line: 72; types: a1: string, a2: number, a3: string
    return ("%s/place-version-history-api/v1/%d/version/%s/notes"):format(a1, a2, a3)
end

local function revertUrl(a1, a2, a3) -- Line: 76; types: a1: string, a2: number, a3: number
    return ("%s/v1/assets/%d/revert-version?assetVersionNumber=%d"):format(a1, a2, a3)
end

local function rollbackUrl(a1, a2) -- Line: 80; types: a1: string, a2: number
    return ("%s/universes/v1/places/%d/rollback"):format(a1, a2)
end

local function resolveBase(a1) -- Line: 84; upvalues: UrlBase (val); types: a1: table?
    local v1 = a1 or {}
    local network = v1.network
    local baseUrl = v1.baseUrl or UrlBase.APIS

    return network, baseUrl
end

local function resolveDevelopBase(a1) -- Line: 89; upvalues: UrlBase (val); types: a1: table?
    return (a1 or {}).developBaseUrl or UrlBase.new("develop")
end

local function resolveMutatingNetwork(a1)
    -- Line: 94
    -- upvalues: withCsrfRetry (val), HttpClient (val)
    -- types: a1: table?
    return (a1 or {}).network or withCsrfRetry(HttpClient.createRequestInternalNetwork())
end

local function toNumber(a1) -- Line: 99
    if type(a1) == "number" then
        return a1
    end

    if type(a1) == "string" then
        return (tonumber(a1))
    end

    return nil
end

return {
    DEFAULT_HISTORY_PAGE_SIZE = 100,
    fetchHistory = function(a1, a2, a3)
        -- Line: 113
        -- upvalues: UrlBase (val), historyUrl (val), fetch (val), asPromise (val)
        -- types: a1: number, a2: table?
        local v1 = a2 or {}
        local network = v1.network
        v1 = historyUrl(v1.baseUrl or UrlBase.APIS, a1, a3)

        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "place-version-history.get-history",
                network = network,
                url = v1,
                decode = function(a1) -- Line: 125
                    return a1
                end,
            }))
        )
    end,
    revertVersion = function(a1, a2, a3)
        -- Line: 132
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), asPromise (val)
        -- types: a1: number, a2: number, a3: table?
        local v1 = ("%s/v1/assets/%d/revert-version?assetVersionNumber=%d"):format(
            (a3 or {}).developBaseUrl or UrlBase.new("develop"),
            a1,
            a2
        )
        local v2 = {method = "POST", analyticsKey = "place-version-history.revert-version", legacy = true}
        local network = (a3 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network
        v2.url = v1
        v2.body = {}

        function v2.decode(a1_2) -- Line: 146; upvalues: a1 (val), a2 (val)
            return {assetId = a1, assetVersionNumber = a2}
        end

        return asPromise((fetch(v2)))
    end,
    rollbackPlace = function(a1, a2, a3, a4, a5)
        -- Line: 156
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), bodyPreview (val)
        -- upvalues: asPromise (val)
        -- types: a1: number, a2: number, a3: string?, a4: boolean?, a5: table?
        local v1 = a5 or {}
        local network = v1.network
        v1 = ("%s/universes/v1/places/%d/rollback"):format(v1.baseUrl or UrlBase.APIS, a1)
        local v2 = {method = "POST", analyticsKey = "place-version-history.rollback-place"}
        local network_2 = (a5 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = v1
        v2.body = {versionToRollback = a2, message = a3, published = a4}

        function v2.analytics(a1, a2, a3, a4, a5, a6) -- Line: 175; upvalues: bodyPreview (upval)
            local v1

            if a4 == nil then
                if a6 ~= "succeeded" then
                    v1 = ("request failed method=%* url=%* status=%* durationMs=%* response=nil"):format(a2, a3, a6, (math.floor(a5)))
                    print((("[PlaceVersionHistoryRestoreDebug] %*"):format(v1)))
                end

                return
            end

            if a6 == "succeeded" and 200 <= a4.statusCode and a4.statusCode < 300 then
                return
            end

            v1 = ("request failed method=%* url=%* status=%* httpStatus=%* httpError=%* durationMs=%* body=\"%*\""):format(a2, a3, a6, a4.statusCode, tostring(a4.httpError), math.floor(a5), (bodyPreview(a4.responseBody)))
            print((("[PlaceVersionHistoryRestoreDebug] %*"):format(v1)))
        end

        function v2.decode(a1_2) -- Line: 197; upvalues: a1 (val), a2 (val), a3 (val)
            local v1 = {placeId = a1, versionToRollback = a2}
            local newVersionNumber = a1_2.newVersionNumber
            v1.newVersionNumber = if type(newVersionNumber) ~= "number" then
                if type(newVersionNumber) ~= "string" then nil else tonumber(newVersionNumber)
            else
                newVersionNumber
            v1.message = a3

            return v1
        end

        return asPromise((fetch(v2)))
    end,
    addVersionNote = function(a1, a2, a3, a4)
        -- Line: 209
        -- upvalues: UrlBase (val), fetch (val), withCsrfRetry (val), HttpClient (val), bodyPreview (val)
        -- upvalues: asPromise (val)
        -- types: a1: number, a2: string, a4: table?
        local v1 = a4 or {}
        local network = v1.network
        local baseUrl = v1.baseUrl or UrlBase.APIS
        local u18 = if a3.title ~= nil then tostring(#a3.title) else "nil"
        local u25 = if a3.description ~= nil then tostring(#a3.description) else "nil"
        local v2 = {method = "POST", analyticsKey = "place-version-history.add-note"}
        local network_2 = (a4 or {}).network
            or withCsrfRetry(HttpClient.createRequestInternalNetwork())
        v2.network = network_2
        v2.url = ("%s/place-version-history-api/v1/%d/version/%s/notes"):format(baseUrl, a1, a2)
        v2.body = a3

        function v2.analytics(a1, a2, a3, a4, a5, a6)
            -- Line: 224
            -- upvalues: u18 (val), u25 (val), bodyPreview (upval)
            local v1

            if a4 == nil then
                if a6 ~= "succeeded" then
                    v1 = ("request failed method=%* url=%* status=%* durationMs=%* titleLength=%* descriptionLength=%* response=nil"):format(a2, a3, a6, math.floor(a5), u18, u25)
                    print((("[PlaceVersionHistoryNoteDebug] %*"):format(v1)))
                end

                return
            end

            if a6 == "succeeded" and 200 <= a4.statusCode and a4.statusCode < 300 then
                return
            end

            v1 = ("request failed method=%* url=%* status=%* httpStatus=%* httpError=%* durationMs=%* titleLength=%* descriptionLength=%* body=\"%*\""):format(a2, a3, a6, a4.statusCode, tostring(a4.httpError), math.floor(a5), u18, u25, (bodyPreview(a4.responseBody)))
            print((("[PlaceVersionHistoryNoteDebug] %*"):format(v1)))
        end

        function v2.decode(a1_2) -- Line: 248; upvalues: a1 (val), a2 (val)
            return {placeId = a1, version = a2, placeVersion = a1_2.placeVersion}
        end

        return asPromise((fetch(v2)))
    end,
}