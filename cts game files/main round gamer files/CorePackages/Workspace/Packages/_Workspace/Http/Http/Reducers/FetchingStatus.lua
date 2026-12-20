-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Reducers.FetchingStatus
-- Decompile time: 2.71 ms

local Http = script:FindFirstAncestor("Http")
local Parent = Http.Parent
local UpdateFetchingStatus = require(Http.Actions).UpdateFetchingStatus
local BatchUpdateFetchingStatus = require(Http.Actions).BatchUpdateFetchingStatus
local Cryo = require(Parent.Cryo)

local function mapStatusToValue(a1) -- Line: 8; upvalues: Cryo (val)
    local key, status
    local v1 = {}

    for k, v in pairs(a1) do
        key = v.key
        status = v.status
        v1[key] = if status == nil then Cryo.None else status
    end

    return v1
end

return function(a1, a2)
    -- Line: 27
    -- upvalues: UpdateFetchingStatus (val), Cryo (val), BatchUpdateFetchingStatus (val), mapStatusToValue (val)
    local v1 = a1 or {}

    if a2.type == UpdateFetchingStatus.name then
        local key = a2.key
        local status = a2.status
        v1 = Cryo.Dictionary.join(
            v1,
            {[key] = if status == nil then Cryo.None else status}
        )
    end

    if a2.type == BatchUpdateFetchingStatus.name then
        v1 = Cryo.Dictionary.join(v1, (mapStatusToValue(a2.fetchingStatuses)))
    end

    return v1
end