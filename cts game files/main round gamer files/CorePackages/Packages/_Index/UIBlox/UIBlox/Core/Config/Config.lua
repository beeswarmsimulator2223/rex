-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Config.Config
-- Decompile time: 3.20 ms

local u0 = {}

function u0.new(a1) -- Line: 19; upvalues: u0 (val)
    local u1 = {defaultConfig = a1}
    u1.defaultConfigKeys = {}

    for k in pairs(a1) do
        table.insert(u1.defaultConfigKeys, k)
    end

    local v1 = {
        __index = function(a1, a2) -- Line: 29; upvalues: u1 (val)
            error(("Invalid global configuration key %q. Valid configuration keys are: %s"):format(tostring(a2), (table.concat(u1.defaultConfigKeys, ", "))), 3)
        end,
    }
    u1._currentConfig = setmetatable(
        {},
        v1
    )

    function u1.set(...) -- Line: 42; upvalues: u0 (upval), u1 (val)
        return u0.set(u1, ...)
    end

    function u1.get(...) -- Line: 46; upvalues: u0 (upval), u1 (val)
        return u0.get(u1, ...)
    end

    function u1.scoped(...) -- Line: 50; upvalues: u0 (upval), u1 (val)
        return u0.scoped(u1, ...)
    end

    u1.set(a1)

    return u1
end

function u0.set(a1, a2) -- Line: 59
    local v1 = {}
    local v2 = {}

    for k, v in pairs(a2) do
        if a1.defaultConfig[k] == nil then
            table.insert(v1, k)
        elseif typeof(v) == "boolean" then
            a1._currentConfig[k] = v
        else
            table.insert(v2, (tostring(k)) .. " (type " .. (typeof(v)) .. ")")
        end
    end

    if next(v1) ~= nil then
        error(("Invalid global configuration keys %s. Valid configuration keys are: %s"):format(table.concat(v1, ", "), (table.concat(a1.defaultConfigKeys, ", "))), 3)
    end

    if next(v2) ~= nil then
        error(("Invalid global configuration types for keys %s. All configuration values must be boolean."):format((table.concat(v2, ", "))), 3)
    end
end

function u0.get(a1) -- Line: 98
    return a1._currentConfig
end

return u0