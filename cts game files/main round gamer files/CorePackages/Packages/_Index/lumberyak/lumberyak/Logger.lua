-- Script path: game:GetService("CorePackages").Packages._Index.lumberyak.lumberyak.Logger
-- Decompile time: 7.53 ms

local setActive, setDirty, updateCache
local Parent_2 = script.Parent.Parent
local Cryo = require(Parent_2.Cryo)
local u6 = {}
u6.__index = u6
u6.Levels = {
    Error = "Error",
    Warning = "Warning",
    Info = "Info",
    Debug = "Debug",
    Trace = "Trace",
}
local u8 = {
    u6.Levels.Error,
    u6.Levels.Warning,
    u6.Levels.Info,
    u6.Levels.Debug,
    u6.Levels.Trace,
}
local u19 = {}

for k, v in pairs(u8) do
    u19[v] = k
end

function u6.Levels.fromString(a1) -- Line: 28; upvalues: u8 (val)
    if type(a1) ~= "string" then
        return nil
    end

    for k, v in pairs(u8) do
        if (string.lower(v)) == string.lower(a1) then
            return v
        end
    end

    return nil
end

function u6.new(a1, a2) -- Line: 40; upvalues: u6 (val)
    local v1 = {
        dirty = true,
        name = a2,
        sinks = {},
        children = {},
        parent = a1,
        context = {},
        active = {},
        cache = {sinks = {}, context = {}},
    }

    for k, v in pairs(u6.Levels) do
        if not a1 then
            v1.active[k] = false
        else
            v1.active[k] = a1.active[k]
        end
    end

    if a1 then
        a1.children[v1] = true
    end

    setmetatable(v1, u6)

    return v1
end

function setActive(a1, a2) -- Line: 72; upvalues: u19 (val), u8 (val), setActive (val)
    local v1 = u19[a1]

    if v1 then
        for i = 1, v1 do
            a2.active[u8[i]] = true
        end

        for k, v in pairs(a2.children) do
            setActive(a1, k)
        end
    end
end

function setDirty(a1) -- Line: 85; upvalues: setDirty (val)
    a1.dirty = true

    for k, v in pairs(a1.children) do
        setDirty(k)
    end
end

function updateCache(a1) -- Line: 93; upvalues: updateCache (val), Cryo (val)
    if not a1.dirty then
        return
    end

    if not a1.parent then
        a1.cache.context = a1.context
        a1.cache.sinks = a1.sinks
        a1.dirty = false

        return
    end

    updateCache(a1.parent)

    a1.cache.context = Cryo.Dictionary.join(a1.parent.cache.context, a1.context)

    if a1.parent.cache.context.prefix and a1.context.prefix then
        a1.cache.context.prefix = a1.parent.cache.context.prefix
            .. a1.context.prefix
    end

    a1.cache.sinks = Cryo.List.join(a1.parent.cache.sinks, a1.sinks)
    a1.dirty = false
end

function u6.setParent(a1, a2)
    -- Line: 117
    -- upvalues: updateCache (val), u19 (val), setActive (val), u8 (val), setDirty (val)
    if a1.parent then
        a1.parent.children[a1] = nil
    end

    updateCache(a2)

    a1.parent = a2
    a1.parent.children[a1] = true
    local v1 = -1

    for k, v in pairs(a2.cache.sinks) do
        if u19[v.maxLevel] then
            v1 = math.max(v1, u19[v.maxLevel])
        end
    end

    if v1 > -1 then
        setActive(u8[v1], a1)
    end

    a1.dirty = true

    for k2, i in pairs(a1.children) do
        setDirty(k2)
    end
end

function u6.addSink(a1, a2) -- Line: 141; upvalues: setActive (val), setDirty (val)
    setActive(a2.maxLevel, a1)
    table.insert(a1.sinks, a2)

    a1.dirty = true

    for k, v in pairs(a1.children) do
        setDirty(k)
    end
end

function u6.setContext(a1, a2) -- Line: 147; upvalues: setDirty (val)
    a1.context = a2
    a1.dirty = true

    for k, v in pairs(a1.children) do
        setDirty(k)
    end
end

local function log(a1, a2, a3) -- Line: 152; upvalues: updateCache (val), u19 (val)
    if a2.dirty then
        updateCache(a2)
    end

    local u7 = {level = a1, rawMessage = a3, loggerName = a2.name}

    for k, v in pairs(a2.cache.context) do
        if type(v) ~= "function" then
            u7[k] = v
        else
            u7[k] = (v())
        end
    end

    local v1 = if a3.n ~= 0 then a3[1] else "LUMBERYAK INTERNAL: No log message given"

    if u7.prefix then
        v1 = u7.prefix .. v1
    end

    if v1:find("{") then
        local u42 = 1
        v1 = v1:gsub(
            "{(.-)}",
            function(a1) -- Line: 186; upvalues: u42 (ref), a3 (val), u7 (val)
                if a1 == "" then
                    u42 = u42 + 1
                    return (tostring(a3[u42]))
                end

                local v1 = u7[a1]

                return v1 and tostring(v1)
            end
        )

        if u42 < a3.n then
            v1 = v1 .. "\nLUMBERYAK INTERNAL: Too many arguments given for format string"
        elseif a3.n < u42 then
            v1 = v1 .. "\nLUMBERYAK INTERNAL: Too few arguments given for format string"
        end
    elseif 1 < a3.n then
        v1 = v1 .. "\nLUMBERYAK INTERNAL: Too many arguments given for format string"
    end

    local v2 = u19[a1]

    for k2, i in pairs(a2.cache.sinks) do
        if u19[i.maxLevel] and v2 <= u19[i.maxLevel] then
            i:log(v1, u7)
        end
    end
end

function u6.error(a1, ...) -- Line: 213; upvalues: u6 (val), log (val)
    if not a1.active[u6.Levels.Error] then
        return
    end

    log(u6.Levels.Error, a1, table.pack(...))
end

function u6.warning(a1, ...) -- Line: 220; upvalues: u6 (val), log (val)
    if not a1.active[u6.Levels.Warning] then
        return
    end

    log(u6.Levels.Warning, a1, table.pack(...))
end

function u6.info(a1, ...) -- Line: 227; upvalues: u6 (val), log (val)
    if not a1.active[u6.Levels.Info] then
        return
    end

    log(u6.Levels.Info, a1, table.pack(...))
end

function u6.debug(a1, ...) -- Line: 234; upvalues: u6 (val), log (val)
    if not a1.active[u6.Levels.Debug] then
        return
    end

    log(u6.Levels.Debug, a1, table.pack(...))
end

function u6.trace(a1, ...) -- Line: 241; upvalues: u6 (val), log (val)
    if not a1.active[u6.Levels.Trace] then
        return
    end

    log(u6.Levels.Trace, a1, table.pack(...))
end

return u6