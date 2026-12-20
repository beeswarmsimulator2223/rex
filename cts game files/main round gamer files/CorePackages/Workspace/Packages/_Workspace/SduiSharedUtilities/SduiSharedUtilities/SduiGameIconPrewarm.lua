-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiGameIconPrewarm
-- Decompile time: 3.05 ms

local collectUniverseIds, v1
local SduiSharedUtilities = script:FindFirstAncestor("SduiSharedUtilities")
local Parent = SduiSharedUtilities.Parent
local DataHydration = require(Parent.DataHydration)

require(SduiSharedUtilities.SduiIntegrationTypes)

function collectUniverseIds(a1, a2) -- Line: 16; upvalues: collectUniverseIds (val); types: a2: table
    if type(a1) ~= "table" then
        return
    end

    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        if i ~= "universe_id" then
            if type(j) == "table" then
                collectUniverseIds(j, v3)
            end
        elseif type(j) == "string" or type(j) == "number" then
            v3[(tostring(j))] = true
        elseif type(j) == "table" then
            collectUniverseIds(j, v3)
        end
    end
end

local function prewarmIcons(a1, a2)
    -- Line: 41
    -- upvalues: collectUniverseIds (val), DataHydration (val)
    -- types: a1: table
    local v1 = {}

    for i, j in a1 do
        collectUniverseIds(j, v1)
    end

    local v2 = {}

    for k in v1 do
        table.insert(v2, k)
    end

    if #v2 > 0 then
        DataHydration.Game.getGameIconStore(false).getAndFetchGameIcons(v2, a2)
    end
end

return {
    collectUniverseIds = collectUniverseIds,
    prewarmSmallIcons = function(a1) -- Line: 56; upvalues: prewarmIcons (val), DataHydration (val); types: a1: table
        prewarmIcons(a1, DataHydration.Game.GameIconSize.Small)
    end,
    prewarmLargeIcons = function(a1) -- Line: 60; upvalues: prewarmIcons (val), DataHydration (val); types: a1: table
        prewarmIcons(a1, DataHydration.Game.GameIconSize.Large)
    end,
}