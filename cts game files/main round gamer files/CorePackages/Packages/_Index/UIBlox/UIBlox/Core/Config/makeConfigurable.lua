-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Config.makeConfigurable
-- Decompile time: 3.34 ms

local Config = require(script.Parent.Config)

local function trimTrailingNewline(a1) -- Line: 4
    if a1:sub(-1, -1) == "\n" then
        return a1:sub(1, -2)
    end

    return a1
end

return function(a1, a2, a3) -- Line: 12; upvalues: Config (val)
    if typeof(a2) ~= "string" then
        error("Bad argument #2 - expected a string for the name of the library")
    end

    if typeof(a3) ~= "table" then
        error("Bad argument #3 - expected a default config table for the library")
    end

    local u16 = {}
    local u21 = Config.new(a3)

    function u16.init(a1_2) -- Line: 23; upvalues: u16 (val), u21 (val), a1 (val), a2 (val)
        setmetatable(u16, nil)

        if a1_2 then
            u21.set(a1_2)
        end

        u16.Config = u21.get()
        local v1 = a1(u16.Config)

        for k, v in pairs(v1) do
            u16[k] = v
        end

        local v2 = debug.traceback()
        local u42 = if v2:sub(-1, -1) ~= "\n" then v2 else v2:sub(1, -2)

        function u16.init(a1) -- Line: 38; upvalues: a1_2 (val), a2 (upval), u42 (val)
            if a1 == a1_2 then
                return
            end

            local v1 = debug.traceback()
            local v2 = if v1:sub(-1, -1) ~= "\n" then v1 else v1:sub(1, -2)

            warn(string.format("%s has already been configured\nFirst init traceback:\n%s\nCurrent init traceback:\n%s", a2, u42, v2))
        end

        if _G.__UIBLOX_TRACK_USAGE__ then
            return (setmetatable(u16, (getmetatable(v1))))
        end

        return (setmetatable(
            u16,
            {
                __index = function(a1, a2_2) -- Line: 63; upvalues: a2 (upval)
                    error(("%q (%s) is not a valid member of %s"):format(tostring(a2_2), typeof(a2_2), a2), 2)
                end,
                __newindex = function(a1, a2_2, a3) -- Line: 69; upvalues: a2 (upval)
                    error(("%q (%s) is not a valid member of %s"):format(tostring(a2_2), typeof(a2_2), a2), 2)
                end,
            }
        ))
    end

    return (setmetatable(
        u16,
        {
            __index = function(a1, a2_2) -- Line: 78; upvalues: a2 (val)
                error(("You must call %s.init(config) before using it!"):format(a2), 2)
            end,
            __newindex = function(a1, a2_2, a3) -- Line: 82; upvalues: a2 (val)
                error(("You must call %s.init(config) before using it!"):format(a2), 2)
            end,
        }
    ))
end