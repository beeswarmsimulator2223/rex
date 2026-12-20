-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperimentLayers.ExperimentLayers.getAllAppUserLayers
-- Decompile time: 1.70 ms

local Parent = (script:FindFirstAncestor("ExperimentLayers")).Parent
local Dash = require(Parent.Dash)
local AppUserLayers = require(script.Parent.AppUserLayers)
local u19 = game:DefineFastString("IxpNewLayersForRegistration", "")

local function findNextKey(a1, a2) -- Line: 21; types: a1: table, a2: string
    local v1

    if not a1[a2] then
        a1[a2] = true
        return a2
    end

    for i = 2, 100 do
        v1 = a2 .. "_" .. i

        if not a1[v1] then
            a1[v1] = true
            return v1
        end
    end

    error("Exceeded max index for next key search: " .. a2)
end

return function(a1)
    -- Line: 37
    -- upvalues: u19 (val), AppUserLayers (val), Dash (val), findNextKey (val)
    -- types: a1: string?
    local v1 = a1 or u19

    if #v1 == 0 then
        return AppUserLayers
    end

    local v2 = Dash.copy(AppUserLayers)
    local v3 = {}
    local v4 = {}

    for i, j in v2 do
        v3[i] = true
        v4[j] = true
    end

    for k, n in (Dash.map(string.split(v1, ","), Dash.trim)) do
        if not v4[n] then
            v4[n] = true
            v2[findNextKey(v3, n)] = n
        end
    end

    return v2
end