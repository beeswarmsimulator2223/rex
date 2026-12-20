-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppDebug.AppDebug.logTreeGraphviz
-- Decompile time: 3.51 ms

local dfsGraphviz
local AppDebug = script:FindFirstAncestor("AppDebug")
local Parent = AppDebug.Parent
local LogTree = require(AppDebug.LogTree)
local Levels = require(Parent.Lumberyak).Logger.Levels
local u14 = {
    [Levels.Error] = "pink",
    [Levels.Warning] = "orange",
    [Levels.Info] = "yellow",
    [Levels.Debug] = "cyan",
    [Levels.Trace] = "green",
}
local u25 = {
    [Levels.Error] = 1,
    [Levels.Warning] = 2,
    [Levels.Info] = 3,
    [Levels.Debug] = 4,
    [Levels.Trace] = 5,
}

local function maxLevelToGraphvizAttr(a1) -- Line: 28; upvalues: u14 (val)
    local v1 = u14[a1]
    return v1 and string.format(" fillcolor=%s style=filled", v1) or ""
end

local function getLevelRank(a1) -- Line: 33; upvalues: u25 (val)
    return u25[a1] or 0
end

local function maxLogLevel(a1, a2) -- Line: 37; upvalues: u25 (val)
    local v1 = u25[a1] or 0
    return (u25[a2] or 0) < v1 and a1 or a2
end

function dfsGraphviz(a1, a2) -- Line: 41; upvalues: u25 (val), u14 (val), dfsGraphviz (val)
    local maxLevel_2, v1, v2
    local v3 = ""
    local v4 = tostring(a1.name)
    local sinks = a1.sinks
    local v5 = nil
    local v6 = nil
    local v7, v8 = a1, a2

    for i, j in sinks, v5, v6 do
        v4 = v4 .. "\\n(sink: " .. (tostring(j.maxLevel)) .. ")"
        v2 = v8
        maxLevel_2 = j.maxLevel
        v1 = u25[v2] or 0
        v8 = (u25[maxLevel_2] or 0) < v1 and v2 or maxLevel_2
    end

    local format = string.format
    local name_2 = v7.name
    v1 = u14[v8]
    v3 = v3
        .. format("\"%s\" [label=\"%s\"%s];\n", name_2, v4, v1 and string.format(" fillcolor=%s style=filled", v1) or "")

    for k, n in v7.children do
        v3 = (v3 .. string.format("\"%s\" -> \"%s\"\n", tostring(k.name), v7.name))
            .. dfsGraphviz(k, v8)
    end

    return v3
end

return function() -- Line: 56; upvalues: LogTree (val), dfsGraphviz (val)
    return "digraph {\n" .. (dfsGraphviz((LogTree.logger("*")))) .. "}\n"
end