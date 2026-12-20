-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Utils.ApiFetchThumbnails
-- Decompile time: 3.50 ms

local Http = script:FindFirstAncestor("Http")
local Parent = Http.Parent
local Cryo = require(Parent.Cryo)
local ArgCheck = require(Parent.ArgCheck)
local PromiseUtilities = require(Parent.AppCommonLib).Utils.PromiseUtilities
local FetchSubdividedThumbnails = require(script.Parent.FetchSubdividedThumbnails)
local PerformFetch = require(Http.PerformFetch)

local function convertToId(a1) -- Line: 15
    return (tostring(a1))
end

local v1 = {}

local function u27(a1) -- Line: 21
    local targetId = a1.targetId
    local v1 = a1.iconSize and "." .. a1.iconSize or ""
    local v2 = a1.requestName and "." .. a1.requestName or ""

    return "luaapp.thumbnails." .. (tostring(targetId)) .. v1 .. v2
end

v1.KeyMapper = u27

local function subdivideIdsArray(a1, a2) -- Line: 30; upvalues: Cryo (val)
    local v1 = {}
    local v2 = #a1

    for i = 1, v2, a2 do
        table.insert(v1, (Cryo.List.getRange(a1, i, i + a2 - 1)))
    end

    return v1
end

function v1.Fetch(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 39
    -- upvalues: ArgCheck (val), subdivideIdsArray (val), FetchSubdividedThumbnails (val), u27 (val)
    -- upvalues: PromiseUtilities (val)
    ArgCheck.isType(a2, "table", "targetIds")
    ArgCheck.isType(a4, "string", "requestName")
    ArgCheck.isNonNegativeNumber(#a2, "targetIds count")

    local v1 = {}
    local v2 = {}

    for k, v in pairs(a2) do
        table.insert(
            v1,
            {targetId = v, iconSize = a3 or "150x150", requestName = a4}
        )
    end

    for i, i2 in ipairs((subdivideIdsArray(v1, 100))) do
        table.insert(v2, (a7:dispatch((FetchSubdividedThumbnails.Fetch(a1, i2, u27, a4, a5, a6)))))
    end

    return PromiseUtilities.Batch(v2)
end

function v1.GetFetchingStatus(a1, a2, a3, a4) -- Line: 75; upvalues: PerformFetch (val)
    local v1 = {targetId = a2, requestName = a4, iconSize = a3}
    return PerformFetch.GetStatus(a1, "luaapp.thumbnails." .. (tostring(v1.targetId)) .. (v1.iconSize and "." .. v1.iconSize or "") .. (v1.requestName and "." .. v1.requestName or ""))
end

return v1