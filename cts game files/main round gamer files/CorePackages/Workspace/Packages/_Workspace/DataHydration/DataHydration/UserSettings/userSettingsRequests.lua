-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.UserSettings.userSettingsRequests
-- Decompile time: 2.98 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Http = require(Parent.Http)
local HttpClient = require(Parent.HttpClient)
local withCsrfRetry = require(DataHydration.withCsrfRetry)

require(script.Parent.UserSettingsStoreTypes)

local fetch = HttpClient.fetch
local asPromise = HttpClient.asPromise

local function settingsAndOptionsUrl() -- Line: 23; upvalues: Http (val)
    return (("%*user-settings-api/v1/user-settings"):format(Http.Url.APIS_URL))
end

local function normalizeCachedUserSettings(a1) -- Line: 27
    if typeof(a1) ~= "table" then
        return {}
    end

    local v1 = {}

    for i, j in a1 do
        v1[i] = {currentValue = j}
    end

    return v1
end

local function settingsUpdateUrl() -- Line: 38; upvalues: Http (val)
    return (("%*user-settings-api/v1/user-settings"):format(Http.Url.APIS_URL))
end

return {
    fetchSettingsAndOptions = function(a1)
        -- Line: 42
        -- upvalues: HttpClient (val), fetch (val), Http (val), normalizeCachedUserSettings (val), asPromise (val)
        -- types: a1: table?
        return asPromise(
            (fetch({
                method = "GET",
                analyticsKey = "user-settings.settings-and-options.get",
                url = ("%*user-settings-api/v1/user-settings"):format(Http.Url.APIS_URL),
                network = a1 and a1.network or HttpClient.createRequestInternalNetwork(),
                decode = function(a1) -- Line: 49; upvalues: normalizeCachedUserSettings (upval)
                    return (normalizeCachedUserSettings(a1))
                end,
            }))
        )
    end,
    postUserSettings = function(a1, a2)
        -- Line: 56
        -- upvalues: HttpClient (val), fetch (val), Http (val), withCsrfRetry (val), asPromise (val)
        -- types: a1: table, a2: table?
        return asPromise(
            (fetch({
                method = "POST",
                analyticsKey = "user-settings.update.post",
                url = ("%*user-settings-api/v1/user-settings"):format(Http.Url.APIS_URL),
                body = a1,
                network = withCsrfRetry(a2 and a2.network or HttpClient.createRequestInternalNetwork()),
                decode = function(a1_2) -- Line: 64; upvalues: a1 (val)
                    return a1
                end,
            }))
        )
    end,
}