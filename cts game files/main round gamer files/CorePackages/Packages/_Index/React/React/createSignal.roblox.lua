-- Script path: game:GetService("CorePackages").Packages._Index.React.React["createSignal.roblox"]
-- Decompile time: 3.07 ms

local function fireConnections(a1, ...) -- Line: 91; types: a1: table
    for i, j in a1 do
        if not j.disconnected then
            i(...)
        end
    end

    return nil
end

if require(script.Parent.Parent.Shared).ReactFeatureFlags.enableReentrantSafeSignals then
    return function() -- Line: 104; upvalues: fireConnections (val)
        local u0 = {}
        local u1 = {}
        local u2 = 0

        return function(a1) -- Line: 109; upvalues: u2 (ref), u0 (val), u1 (val)
            assert(typeof(a1) == "function", "Can only subscribe to signals with a function.")

            local u10 = {disconnected = false, callback = a1}

            if not (u2 > 0) or u0[a1] ~= nil then
                u0[a1] = u10
            else
                u1[a1] = u10
            end

            return function() -- Line: 127; upvalues: u10 (val), u0 (upval), a1 (val), u1 (upval)
                assert(not u10.disconnected, "Listeners can only be disconnected once.")

                u10.disconnected = true

                if u0[a1] == u10 then
                    u0[a1] = nil
                end

                if u1[a1] == u10 then
                    u1[a1] = nil
                end
            end
        end,
            function(...) -- Line: 145; upvalues: u2 (ref), fireConnections (upval), u0 (val), u1 (val)
                u2 = u2 + 1
                local success, err = pcall(fireConnections, u0, ...)
                u2 = u2 - 1

                if u2 == 0 and next(u1) ~= nil then
                    for i, j in u1 do
                        u0[i] = j
                    end

                    table.clear(u1)
                end

                if not success then
                    error(err, 0)
                end
            end
    end
end

return function() -- Line: 36
    local u0 = {}
    local u1 = {}
    local u2 = false

    return function(a1) -- Line: 41; upvalues: u2 (ref), u0 (val), u1 (val)
        assert(typeof(a1) == "function", "Can only subscribe to signals with a function.")

        local u10 = {disconnected = false, callback = a1}

        if u2 and not u0[a1] then
            u1[a1] = u10
        end

        u0[a1] = u10

        return function() -- Line: 60; upvalues: u10 (val), u0 (upval), a1 (val), u1 (upval)
            assert(not u10.disconnected, "Listeners can only be disconnected once.")

            u10.disconnected = true
            u0[a1] = nil
            u1[a1] = nil
        end
    end,
        function(...) -- Line: 74; upvalues: u2 (ref), u0 (val), u1 (val)
            u2 = true

            for i, j in u0 do
                if not j.disconnected and not u1[i] then
                    i(...)
                end
            end

            u2 = false
            table.clear(u1)
        end
end