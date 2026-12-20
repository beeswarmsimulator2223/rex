-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataHydration.DataHydration.Moments.Util.constructApiUrl
-- Decompile time: 3.38 ms

local DataHydration = script:FindFirstAncestor("DataHydration")
local Parent = DataHydration.Parent
local Http = require(Parent.Http)

require(Parent.HttpClient)

local FStringArgusApiUrlBase = require(DataHydration.Moments.FStringArgusApiUrlBase)

local function normalizeBaseUrl(a1) -- Line: 14; types: a1: string
    if a1:sub(#a1) == "/" then
        return a1:sub(1, #a1 - 1)
    end

    return a1
end

local function normalizePath(a1) -- Line: 22; types: a1: string
    if a1:sub(1, 1) == "/" then
        return a1
    end

    return (("/%*"):format(a1))
end

local function getFStringApiUrlBase() -- Line: 30; upvalues: FStringArgusApiUrlBase (val)
    local v1
    local v2 = FStringArgusApiUrlBase()

    if v2 == "" then
        return nil
    end

    if (if v2:sub(#v2) ~= "/" then v2 else v2:sub(1, #v2 - 1)):match("^https?://") == nil then
        return nil
    end

    return v1
end

return function(a1) -- Line: 44; upvalues: FStringArgusApiUrlBase (val), Http (val); types: a1: string
    local APIS_URL, v1, v2
    assert(type(a1) == "string", "path must be a string")

    local LocalPlayer = game:GetService("Players").LocalPlayer
    local v3 = FStringArgusApiUrlBase()

    if v3 ~= "" then
        v2 = if v3:sub(#v3) ~= "/" then v3 else v3:sub(1, #v3 - 1)
        v1 = if v2:match("^https?://") ~= nil then v2 else nil
    else
        v1 = nil
    end

    v2 = (if APIS_URL:sub(#(if v1 == nil then Http.Url.APIS_URL else v1)) ~= "/" then
        APIS_URL
    else
        APIS_URL:sub(1, #APIS_URL - 1))
        == "https://apis.roblox.com"
    local v4 = ("%*%*"):format(v3, if a1:sub(1, 1) ~= "/" then ("/%*"):format(a1) else a1)

    if not v2 and LocalPlayer ~= nil then
        return v4, {["robloxctx-authenticated-userid"] = tostring(LocalPlayer.UserId)}
    end

    return v4, nil
end