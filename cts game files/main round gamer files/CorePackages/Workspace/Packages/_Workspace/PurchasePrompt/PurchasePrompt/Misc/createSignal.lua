-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Misc.createSignal
-- Decompile time: 8.66 ms

local function addToMap(a1, a2, a3) -- Line: 16
    local v1 = table.clone(a1)
    v1[a2] = a3

    return v1
end

local function removeFromMap(a1, a2) -- Line: 26
    local v1 = {}

    for k, v in pairs(a1) do
        if k ~= a2 then
            v1[k] = v
        end
    end

    return v1
end

return function() -- Line: 38
    local u0 = {}
    return {
        subscribe = function(a1, a2) -- Line: 41; upvalues: u0 (ref)
            assert(typeof(a2) == "function", "Can only subscribe to signals with a function.")

            local u11 = {disconnected = false, callback = a2}
            local v1 = table.clone(u0)
            v1[a2] = u11
            u0 = v1

            return function() -- Line: 51; upvalues: u11 (val), u0 (upval), a2 (val)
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
        fire = function(a1, ...) -- Line: 61; upvalues: u0 (ref)
            for k, v in pairs(u0) do
                if not v.disconnected then
                    k(...)
                end
            end
        end,
    }
end