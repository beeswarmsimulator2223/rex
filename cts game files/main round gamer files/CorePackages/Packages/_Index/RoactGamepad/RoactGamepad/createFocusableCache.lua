-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.createFocusableCache
-- Decompile time: 2.21 ms

local asFocusable = require(script.Parent.asFocusable)

local function checkHostProperties(a1) -- Line: 3
    assert((Instance.new(a1):IsA("GuiObject")))
end

local function isValidFocusable(a1) -- Line: 9; upvalues: checkHostProperties (val)
    local v1 = typeof(a1)

    if v1 == "string" then
        return (pcall(checkHostProperties, a1))
    end

    if v1 ~= "function" and v1 ~= "table" then
        return false
    end

    return true
end

return function() -- Line: 25; upvalues: checkHostProperties (val), asFocusable (val)
    local u0 = {}
    local v1 = {
        __index = function(a1, a2) -- Line: 29; upvalues: checkHostProperties (upval), asFocusable (upval), u0 (val)
            local v1
            local v2 = typeof(a2)

            if v2 ~= "string" then
                v1 = if v2 == "function" then true else not (v2 ~= "table")
            else
                v1 = (pcall(checkHostProperties, a2))
            end

            if not v1 then
                error("Component " .. (tostring(a2)) .. " (" .. (typeof(a2)) .. ") is not a valid focusable component", 2)
            end

            v1 = asFocusable(a2)
            u0[a2] = v1

            return v1
        end,
        __tostring = function(a1) -- Line: 39
            local v1 = "{"

            for k, v in pairs(a1) do
                v1 = ("%s\n\t%s -> %s"):format(v1, tostring(k), (tostring(v)))
            end

            return v1 .. "\n}"
        end,
    }

    setmetatable(u0, v1)

    return u0
end