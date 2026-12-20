-- Script path: game:GetService("CorePackages").Packages._Index.ApolloClient.ApolloClient.jsutils.equal
-- Decompile time: 3.37 ms

local equal
local Parent = script.Parent.Parent.Parent
local LuauPolyfill = require(Parent.LuauPolyfill)
local Array = LuauPolyfill.Array
local Object = LuauPolyfill.Object

function equal(a1, a2) -- Line: 12; upvalues: Array (val), Object (val), equal (val)
    if (typeof(a1)) ~= typeof(a2) then
        return false
    end

    if a1 == a2 then
        return true
    end

    if typeof(a1) == "table" then
        if Array.isArray(a1) and not Array.isArray(a2) then
            return false
        end

        if #a1 == #a2 and #Object.keys(a1) == #Object.keys(a2) then
            if Array.isArray(a1) then
                for i, v in ipairs(a1) do
                    if not equal(a1[i], a2[i]) then
                        return false
                    end
                end

                return true
            end

            for k in pairs(a1) do
                if not equal(a1[tostring(k)], a2[tostring(k)]) then
                    return false
                end
            end

            return true
        end

        return false
    end

    if typeof(a1) ~= "string" and typeof(a1) ~= "number" and typeof(a1) ~= "boolean" then
        if typeof(a1) ~= "function" then
            if typeof(a1) == "thread" then
                error("unhandled equality check for type 'thread'")
            elseif typeof(a1) == "userdata" then
                error("unhandled equality check for type 'userdata'")
            end

            error("unhandled equality check for type " .. typeof(a1))

            return
        end

        local v1 = false

        if (debug.info(a1, "n")) == debug.info(a2, "n") then
            v1 = false

            if (debug.info(a1, "s")) == debug.info(a2, "s") then
                v1 = false

                if (debug.info(a1, "l")) == debug.info(a2, "l") then
                    v1 = (debug.info(a1, "a")) == debug.info(a2, "a")
                end
            end
        end

        return v1
    end

    return a1 == a2
end

return equal