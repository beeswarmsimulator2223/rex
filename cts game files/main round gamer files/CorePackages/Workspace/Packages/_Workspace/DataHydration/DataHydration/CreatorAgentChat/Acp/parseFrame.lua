-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.CreatorAgentChat.Acp.parseFrame
-- Decompile time: 2.58 ms

local HttpService = game:GetService("HttpService")
require(script.Parent.Parent.types)

local function trim(a1) -- Line: 10; types: a1: string
    return ((a1:gsub("^%s+", "")):gsub("%s+$", ""))
end

local function stripFrame(a1) -- Line: 14; types: a1: string
    local v1 = (a1:gsub("^%s+", "")):gsub("%s+$", "")

    if v1 == "" or v1:sub(1, 1) == ":" then
        return nil
    end

    if v1:sub(1, 5) ~= "data:" then
        return v1
    end

    v1 = (v1:sub(6):gsub("^%s+", "")):gsub("%s+$", "")

    if v1 ~= "" and v1 ~= "[DONE]" then
        return v1
    end

    return nil
end

return function(a1) -- Line: 31; upvalues: stripFrame (val), HttpService (val); types: a1: string
    local v1 = stripFrame(a1)

    if v1 == nil then
        return nil
    end

    local success, err = pcall(HttpService.JSONDecode, HttpService, v1)

    if success and typeof(err) == "table" then
        if err.jsonrpc == nil then
            return nil
        end

        local v2 = false

        if typeof(err.method) == "string" then
            v2 = err.method ~= ""
        end

        local v3 = err.id ~= nil
        local v4 = typeof(err.error) == "table"

        if v2 and not v3 then
            local params = err.params

            if params ~= nil and typeof(params) ~= "table" then
                return nil
            end

            return {
                kind = "notification",
                notification = {method = err.method, params = params or {}},
            }
        end

        if v3 and v4 and not v2 then
            return {
                kind = "response",
                response = {jsonrpc = err.jsonrpc, id = err.id, error = err.error},
            }
        end

        return nil
    end

    return nil
end