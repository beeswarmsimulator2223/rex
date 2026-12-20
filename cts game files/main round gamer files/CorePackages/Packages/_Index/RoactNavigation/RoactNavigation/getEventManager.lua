-- Script path: game:GetService("CorePackages").Packages._Index.RoactNavigation.RoactNavigation.getEventManager
-- Decompile time: 2.69 ms

return function(a1) -- Line: 3
    local u1 = {}

    local function removeListener(a1_2, a2) -- Line: 6; upvalues: u1 (val), a1 (val)
        local v1
        local v2 = u1[a1_2]

        if not (if not v2 then nil else v2[a1]) then
            return
        end

        table.remove(v1, (table.find(v1, a2)))
    end

    return {
        addListener = function(a1_2, a2) -- Line: 18; upvalues: u1 (val), a1 (val)
            local v1 = u1
            local v2 = u1[a1_2] or {}
            v1[a1_2] = v2
            v1 = u1[a1_2]
            v2 = a1
            local v3 = u1[a1_2][a1] or {}
            v1[v2] = v3

            table.insert(u1[a1_2][a1], a2)

            return {
                remove = function() -- Line: 25; upvalues: a1_2 (val), a2 (val), u1 (upval), a1 (upval)
                    local v1
                    local v2 = u1[a1_2]

                    if not (if not v2 then nil else v2[a1]) then
                        return
                    end

                    table.remove(v1, (table.find(v1, a2)))
                end,
            }
        end,
        emit = function(a1_2, a2) -- Line: 33; upvalues: u1 (val), a1 (val)
            local v1 = u1[a1_2] or {}
            local v2 = if not v1[a1] then nil else table.clone(v1[a1])

            if v2 then
                for i, j in v2 do
                    j(a2)
                end
            end
        end,
    }
end