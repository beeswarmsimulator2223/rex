-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AppDebug.AppDebug.LogTree
-- Decompile time: 6.31 ms

local AppDebug = script:FindFirstAncestor("AppDebug")
local Parent = AppDebug.Parent
local Dash = require(Parent.Dash)
local Lumberyak = require(Parent.Lumberyak)
local Levels = Lumberyak.Logger.Levels
local SharedSink = require(AppDebug.SharedSink)
local u21 = Lumberyak.Logger.new(nil, "root")
local u23 = tick()
local u24 = {["*"] = u21}

u21:setContext({
    tostring = function(a1) -- Line: 46; upvalues: Dash (val)
        if typeof(a1) == "string" then
            return a1
        end

        local v1 = getmetatable(a1)

        if v1 and v1.__tostring then
            return (tostring(a1))
        end

        return Dash.pretty(a1)
    end,
})

local function newLogger(a1, a2) -- Line: 63; upvalues: Lumberyak (val), u24 (val)
    local v1 = Lumberyak.Logger.new(a1, a2)
    u24[a2] = v1

    return v1
end

local function createLoggerTree(a1) -- Line: 69; upvalues: u21 (val), u24 (val), Lumberyak (val); types: a1: string
    local v1
    local v2 = ""
    local v3 = u21
    local v4 = (a1:split("."))
    local v5 = nil
    local v6 = nil

    for i, j in v4, v5, v6 do
        if j == "" then
            error("Invalid log tag: " .. a1)
        end

        v2 = if i ~= 1 then v2 .. "." .. j else j
        v1 = u24[v2]

        if not v1 then
            u24[v2] = (Lumberyak.Logger.new(v3, v2))
        end

        v3 = v1
    end

    return v3
end

local function parseTag(a1) -- Line: 92; upvalues: Dash (val), Levels (val); types: a1: string
    local v1 = a1:split(":")

    if #v1 ~= 2 then
        warn("Invalid LogTree value: " .. a1)
        return nil, nil
    end

    local v2, v3 = table.unpack(v1)

    return (Dash.trim(v2)), Levels.fromString(v3)
end

local function splitNonEmpty(a1) -- Line: 123; upvalues: Dash (val); types: a1: string
    return Dash.filter(
        Dash.splitOn(a1, "%s+"),
        function(a1) -- Line: 125
            return #a1 > 0
        end
    )
end

return {
    logger = function(a1) -- Line: 88; upvalues: u24 (val), createLoggerTree (val); types: a1: string
        return u24[a1] or createLoggerTree(a1)
    end,
    formatLog = function(a1, a2, a3) -- Line: 103; upvalues: u23 (val)
        local v1 = string.format("%s [%s] %s", a2.level:sub(1, 1), a2.loggerName, a1)

        if a3 then
            v1 = string.format("[%0.3f] %s", tick() - u23, v1)
        end

        return v1
    end,
    logToConsole = function(a1, a2, a3) -- Line: 113; upvalues: Levels (val)
        local level = a3.level
        local v1 = string.format("%s [%s] %s", a3.level:sub(1, 1), a3.loggerName, a2)

        if level ~= Levels.Error and level ~= Levels.Warning then
            print(v1)
            return
        end

        warn(v1)
    end,
    setLogTags = function(a1, a2)
        -- Line: 130
        -- upvalues: SharedSink (val), Dash (val), Levels (val), u24 (val), createLoggerTree (val)
        -- types: a1: string
        local v1, v2, v3, v4, v5
        local v6 = SharedSink.new(a2)
        local v7 = Dash.filter(
            Dash.splitOn(a1, "%s+"),
            function(a1) -- Line: 125
                return #a1 > 0
            end
        )
        local v8 = nil
        local v9 = nil

        for i, j in v7, v8, v9 do
            v2 = j:split(":")

            if #v2 == 2 then
                v3, v4 = table.unpack(v2)
                v5 = Dash.trim(v3)
                v1 = Levels.fromString(v4)
            else
                warn("Invalid LogTree value: " .. j)

                v5 = nil
                v1 = nil
            end

            if v5 ~= nil then
                v3 = tostring(v5)
                ;(u24[v3] or createLoggerTree(v3)):addSink((v6:newSink(v1)))
            end
        end
    end,
}