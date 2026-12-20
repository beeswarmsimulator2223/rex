-- Script path: game:GetService("CorePackages").Packages._Index.RoactGamepad.RoactGamepad.createSignal
-- Decompile time: 2.41 ms

local function addToMap(a1, a2, a3) -- Line: 15
    local v1 = {}

    for k, v in pairs(a1) do
        v1[k] = v
    end

    v1[a2] = a3

    return v1
end

local function removeFromMap(a1, a2) -- Line: 27
    local v1 = {}

    for k, v in pairs(a1) do
        if k ~= a2 then
            v1[k] = v
        end
    end

    return v1
end

return function() -- Line: 39
    local u0 = {}
    return {
        subscribe = function(a1, a2) -- Line: 42; upvalues: u0 (ref)
            assert(typeof(a2) == "function", "Can only subscribe to signals with a function.")

            local u11 = {disconnected = false, callback = a2}
            local v1 = {}

            for k, v in pairs(u0) do
                v1[k] = v
            end

            v1[a2] = u11
            u0 = v1

            return function() -- Line: 52; upvalues: u11 (val), u0 (upval), a2 (val)
                assert(not u11.disconnected, "Listeners can only be disconnected once.")

                u11.disconnected = true
                local v1 = {}

                for k, v in pairs(u0) do
                    if k ~= a2 then
                        v1[k] = v
                    end
                end

                u0 = v1
            end
        end,
        fire = function(a1, ...) -- Line: 62; upvalues: u0 (ref)
            for k, v in pairs(u0) do
                if not v.disconnected then
                    k(...)
                end
            end
        end,
    }
end