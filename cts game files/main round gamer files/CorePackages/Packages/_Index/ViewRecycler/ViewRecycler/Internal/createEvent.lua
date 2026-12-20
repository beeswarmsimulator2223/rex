-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Internal.createEvent
-- Decompile time: 1.48 ms

return function() -- Line: 8
    local u0 = {}
    return {
        fire = function(...) -- Line: 14; upvalues: u0 (ref)
            for i, j in u0 do
                j(...)
            end
        end,
        connect = function(a1) -- Line: 20; upvalues: u0 (ref)
            local u1 = true

            local function u2(...) -- Line: 22; upvalues: u1 (ref), a1 (val)
                if u1 then
                    a1(...)
                end
            end

            local v1 = table.clone(u0)

            table.insert(v1, u2)

            u0 = v1

            return function() -- Line: 30; upvalues: u1 (ref), u0 (upval), u2 (val)
                u1 = false
                local v1 = table.find(u0, u2)

                if v1 ~= nil then
                    local v2 = table.clone(u0)
                    table.remove(v2, v1)

                    u0 = v2
                end
            end
        end,
    }
end