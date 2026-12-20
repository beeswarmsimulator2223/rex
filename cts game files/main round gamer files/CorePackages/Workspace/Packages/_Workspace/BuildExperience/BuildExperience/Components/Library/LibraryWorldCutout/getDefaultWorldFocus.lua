-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Library.LibraryWorldCutout.getDefaultWorldFocus
-- Decompile time: 9.10 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local FIntBuildExperienceLibraryWorldFocusRadius = require(BuildExperience.Flags.FIntBuildExperienceLibraryWorldFocusRadius)
local getModelBox = require(script.Parent.getModelBox)

local function median(a1) -- Line: 17; types: a1: table
    table.sort(a1)

    local v1 = #a1 // 2

    if #a1 % 2 == 1 then
        return a1[v1 + 1]
    end

    return (a1[v1] + a1[v1 + 1]) / 2
end

local function getSpawnPosition(a1) -- Line: 23; types: a1: userdata?
    local SpawnLocation = if a1 == nil then nil else a1:FindFirstChildWhichIsA("SpawnLocation", true)

    if SpawnLocation ~= nil then
        return SpawnLocation.Position
    end

    return nil
end

local function getMiddleModelCenter(a1) -- Line: 30; types: a1: table
    local v1 = {}
    local v2 = {}
    local v3 = {}

    for i, j in a1 do
        table.insert(v1, j.center.X)
        table.insert(v2, j.center.Y)
        table.insert(v3, j.center.Z)
    end

    table.sort(v1)

    local v4 = #v1 // 2
    local v5 = if #v1 % 2 ~= 1 then (v1[v4] + v1[v4 + 1]) / 2 else v1[v4 + 1]

    table.sort(v2)

    local v6 = #v2 // 2
    v4 = if #v2 % 2 ~= 1 then (v2[v6] + v2[v6 + 1]) / 2 else v2[v6 + 1]

    table.sort(v3)

    local v7 = #v3 // 2
    local v8 = Vector3.new(v5, v4, if #v3 % 2 ~= 1 then (v3[v7] + v3[v7 + 1]) / 2 else v3[v7 + 1])
    local center = a1[1].center
    v4 = #a1
    local v9 = a1

    for k = 2, v4 do
        if (v9[k].center - v8).Magnitude < (center - v8).Magnitude then
            center = v9[k].center
        end
    end

    return center
end

return function(a1, a2)
    -- Line: 49
    -- upvalues: getModelBox (val), getMiddleModelCenter (val), FIntBuildExperienceLibraryWorldFocusRadius (val)
    -- types: a1: table, a2: userdata?
    local v1
    local v2 = {}

    for i, j in a1 do
        v1 = getModelBox(j)

        if v1 ~= nil then
            table.insert(v2, v1)
        end
    end

    if #v2 == 0 then
        return nil
    end

    local SpawnLocation = if a2 == nil then nil else a2:FindFirstChildWhichIsA("SpawnLocation", true)
    local Position = (if SpawnLocation == nil then nil else SpawnLocation.Position)
        or getMiddleModelCenter(v2)
    local u32 = {}

    for k, n in v2 do
        u32[n] = (n.center - Position).Magnitude
    end

    table.sort(
        v2,
        function(a1, a2) -- Line: 65; upvalues: u32 (val)
            return u32[a1] < u32[a2]
        end
    )

    local minimum = v2[1].minimum
    local maximum = v2[1].maximum

    for m = 2, (math.max(1, (math.ceil(#v2 * 0.8)))) do
        minimum = minimum:Min(v2[m].minimum)
        maximum = maximum:Max(v2[m].maximum)
    end

    local v3 = (maximum - minimum).Magnitude / 2
    v1 = math.max(1, FIntBuildExperienceLibraryWorldFocusRadius)

    if v1 < v3 then
        return {position = Position, radius = v1}
    end

    return {position = (minimum + maximum) / 2, radius = v3}
end