-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Networking.GroupsWebApi
-- Decompile time: 14.58 ms

local HttpService = game:GetService("HttpService")
local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local Signals = require(Parent.Signals)
local HttpStore = require(Parent.HttpStore)
local Http = require(Parent.Http)

require(Groups.Common.Types)

local FFlagLuaAppUseAppHttpStore = require(Parent.SharedFlags).FFlagLuaAppUseAppHttpStore
local InternalHttpStore = require(Parent.InternalHttpStore)
local GROUPS_URL = Http.Url.GROUPS_URL
local v1 = {}

local function createApiResponse(a1) -- Line: 48; upvalues: Signals (val), HttpService (val)
    return Signals.createComputed(function(a1_2) -- Line: 49; upvalues: a1 (val), HttpService (upval)
        local v1 = a1(a1_2)

        if v1.status == "Success" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
            return {
                status = if not success then "Failed" else "Success",
                data = if not success then nil else err,
                error = if success then nil else "JSON parse error",
                statusCode = v1.response.StatusCode,
            }
        end

        if v1.status ~= "Failed" then
            return {status = "Loading"}
        end

        local response_2 = v1.response

        return {
            status = "Failed",
            error = if not response_2 then "Request failed" else response_2.ErrorMessage,
            statusCode = if not response_2 then nil else response_2.StatusCode,
        }
    end)
end

function v1.GetUserGroupsWithRoles(a1)
    -- Line: 86
    -- upvalues: GROUPS_URL (val), InternalHttpStore (val), FFlagLuaAppUseAppHttpStore (val), HttpStore (val)
    -- upvalues: Signals (val), HttpService (val)
    -- types: a1: string
    local v1 = string.format("%sv1/users/%s/groups/roles?includeLocked=true", GROUPS_URL, a1)
    local v2 = InternalHttpStore.GetHttpStore()

    if FFlagLuaAppUseAppHttpStore then
        v2 = HttpStore.Instance.get()
    end

    local v3 = {Method = "GET", Url = v1}
    local u24, v4 = v2.fetch("GetUserGroupsWithRoles_" .. a1, v3)

    return (Signals.createComputed(function(a1) -- Line: 49; upvalues: u24 (val), HttpService (upval)
        local v1 = u24(a1)

        if v1.status == "Success" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
            return {
                status = if not success then "Failed" else "Success",
                data = if not success then nil else err,
                error = if success then nil else "JSON parse error",
                statusCode = v1.response.StatusCode,
            }
        end

        if v1.status ~= "Failed" then
            return {status = "Loading"}
        end

        local response_2 = v1.response

        return {
            status = "Failed",
            error = if not response_2 then "Request failed" else response_2.ErrorMessage,
            statusCode = if not response_2 then nil else response_2.StatusCode,
        }
    end)), v4
end

function v1.GetPrimaryGroupRole(a1)
    -- Line: 111
    -- upvalues: GROUPS_URL (val), InternalHttpStore (val), FFlagLuaAppUseAppHttpStore (val), HttpStore (val)
    -- upvalues: Signals (val), HttpService (val)
    -- types: a1: string
    local v1 = string.format("%sv1/users/%s/groups/primary/role", GROUPS_URL, a1)
    local v2 = InternalHttpStore.GetHttpStore()

    if FFlagLuaAppUseAppHttpStore then
        v2 = HttpStore.Instance.get()
    end

    local v3 = {Method = "GET", Url = v1}
    local u24, v4 = v2.fetch("GetPrimaryGroupRole_" .. a1, v3)

    return (Signals.createComputed(function(a1) -- Line: 49; upvalues: u24 (val), HttpService (upval)
        local v1 = u24(a1)

        if v1.status == "Success" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
            return {
                status = if not success then "Failed" else "Success",
                data = if not success then nil else err,
                error = if success then nil else "JSON parse error",
                statusCode = v1.response.StatusCode,
            }
        end

        if v1.status ~= "Failed" then
            return {status = "Loading"}
        end

        local response_2 = v1.response

        return {
            status = "Failed",
            error = if not response_2 then "Request failed" else response_2.ErrorMessage,
            statusCode = if not response_2 then nil else response_2.StatusCode,
        }
    end)), v4
end

function v1.GetGroupPolicies(a1)
    -- Line: 136
    -- upvalues: GROUPS_URL (val), HttpService (val), InternalHttpStore (val), FFlagLuaAppUseAppHttpStore (val)
    -- upvalues: HttpStore (val), Signals (val)
    -- types: a1: table
    local v1 = table.clone(a1)
    table.sort(v1)

    local v2 = string.format("%sv1/groups/policies", GROUPS_URL)
    local v3 = HttpService:JSONEncode({groupIds = a1})
    local v4 = InternalHttpStore.GetHttpStore()

    if FFlagLuaAppUseAppHttpStore then
        v4 = HttpStore.Instance.get()
    end

    local v5 = {Method = "POST", Url = v2, Body = v3, Headers = {["Content-Type"] = "application/json"}}
    local u40, v6 = v4.fetch("GetGroupPolicies_" .. table.concat(v1, "_"), v5)

    return (Signals.createComputed(function(a1) -- Line: 49; upvalues: u40 (val), HttpService (upval)
        local v1 = u40(a1)

        if v1.status == "Success" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
            return {
                status = if not success then "Failed" else "Success",
                data = if not success then nil else err,
                error = if success then nil else "JSON parse error",
                statusCode = v1.response.StatusCode,
            }
        end

        if v1.status ~= "Failed" then
            return {status = "Loading"}
        end

        local response_2 = v1.response

        return {
            status = "Failed",
            error = if not response_2 then "Request failed" else response_2.ErrorMessage,
            statusCode = if not response_2 then nil else response_2.StatusCode,
        }
    end)), v6
end

function v1.GetGroupsMetadata()
    -- Line: 168
    -- upvalues: GROUPS_URL (val), InternalHttpStore (val), FFlagLuaAppUseAppHttpStore (val), HttpStore (val)
    -- upvalues: Signals (val), HttpService (val)
    local v1 = string.format("%sv1/groups/metadata", GROUPS_URL)
    local v2 = InternalHttpStore.GetHttpStore()

    if FFlagLuaAppUseAppHttpStore then
        v2 = HttpStore.Instance.get()
    end

    local u18, v3 = v2.fetch(
        "GetGroupsMetadata",
        {Method = "GET", Url = v1}
    )

    return (Signals.createComputed(function(a1) -- Line: 49; upvalues: u18 (val), HttpService (upval)
        local v1 = u18(a1)

        if v1.status == "Success" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
            return {
                status = if not success then "Failed" else "Success",
                data = if not success then nil else err,
                error = if success then nil else "JSON parse error",
                statusCode = v1.response.StatusCode,
            }
        end

        if v1.status ~= "Failed" then
            return {status = "Loading"}
        end

        local response_2 = v1.response

        return {
            status = "Failed",
            error = if not response_2 then "Request failed" else response_2.ErrorMessage,
            statusCode = if not response_2 then nil else response_2.StatusCode,
        }
    end)), v3
end

function v1.GetGroupRoles(a1)
    -- Line: 184
    -- upvalues: GROUPS_URL (val), InternalHttpStore (val), FFlagLuaAppUseAppHttpStore (val), HttpStore (val)
    -- upvalues: Signals (val), HttpService (val)
    -- types: a1: string
    local v1 = string.format("%sv1/groups/%s/roles", GROUPS_URL, a1)
    local v2 = InternalHttpStore.GetHttpStore()

    if FFlagLuaAppUseAppHttpStore then
        v2 = HttpStore.Instance.get()
    end

    local v3 = {Method = "GET", Url = v1}
    local u24, v4 = v2.fetch("GetGroupRoles_" .. a1, v3)

    return (Signals.createComputed(function(a1) -- Line: 49; upvalues: u24 (val), HttpService (upval)
        local v1 = u24(a1)

        if v1.status == "Success" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
            return {
                status = if not success then "Failed" else "Success",
                data = if not success then nil else err,
                error = if success then nil else "JSON parse error",
                statusCode = v1.response.StatusCode,
            }
        end

        if v1.status ~= "Failed" then
            return {status = "Loading"}
        end

        local response_2 = v1.response

        return {
            status = "Failed",
            error = if not response_2 then "Request failed" else response_2.ErrorMessage,
            statusCode = if not response_2 then nil else response_2.StatusCode,
        }
    end)), v4
end

local function fetchGet(a1, a2)
    -- Line: 200
    -- upvalues: InternalHttpStore (val), FFlagLuaAppUseAppHttpStore (val), HttpStore (val), Signals (val)
    -- upvalues: HttpService (val)
    -- types: a1: string, a2: string
    local v1 = InternalHttpStore.GetHttpStore()

    if FFlagLuaAppUseAppHttpStore then
        v1 = HttpStore.Instance.get()
    end

    local u17, v2 = v1.fetch(
        a1,
        {Method = "GET", Url = a2}
    )

    return (Signals.createComputed(function(a1) -- Line: 49; upvalues: u17 (val), HttpService (upval)
        local v1 = u17(a1)

        if v1.status == "Success" then
            local success, err = pcall(HttpService.JSONDecode, HttpService, v1.response.Body)
            return {
                status = if not success then "Failed" else "Success",
                data = if not success then nil else err,
                error = if success then nil else "JSON parse error",
                statusCode = v1.response.StatusCode,
            }
        end

        if v1.status ~= "Failed" then
            return {status = "Loading"}
        end

        local response_2 = v1.response

        return {
            status = "Failed",
            error = if not response_2 then "Request failed" else response_2.ErrorMessage,
            statusCode = if not response_2 then nil else response_2.StatusCode,
        }
    end)), v2
end

function v1.GetGroupMembers(a1, a2, a3)
    -- Line: 215
    -- upvalues: GROUPS_URL (val), HttpService (val), fetchGet (val)
    -- types: a1: string, a2: string?, a3: number?
    local v1 = a3 or 100
    local v2 = "GetGroupMembers_" .. a1 .. "_" .. (a2 or "") .. "_" .. tostring(v1)
    local v3 = string.format("%sv2/groups/%s/users?sortOrder=Asc&limit=%d", GROUPS_URL, a1, v1)

    if a2 then
        v3 = v3 .. "&cursor=" .. HttpService:UrlEncode(a2)
    end

    return fetchGet(v2, v3)
end

function v1.GetGroupRoleMembers(a1, a2, a3, a4)
    -- Line: 230
    -- upvalues: GROUPS_URL (val), HttpService (val), fetchGet (val)
    -- types: a1: string, a2: number, a3: string?, a4: number?
    local v1 = a4 or 100
    local v2 = "GetGroupRoleMembers_"
        .. a1 .. "_" .. (tostring(a2)) .. "_" .. (a3 or "") .. "_" .. tostring(v1)
    local v3 = string.format("%sv2/groups/%s/users?roleSetId=%d&sortOrder=Asc&limit=%d", GROUPS_URL, a1, a2, v1)

    if a3 then
        v3 = v3 .. "&cursor=" .. HttpService:UrlEncode(a3)
    end

    return fetchGet(v2, v3)
end

return v1