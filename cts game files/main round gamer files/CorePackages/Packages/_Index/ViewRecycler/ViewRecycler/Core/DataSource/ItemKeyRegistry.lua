-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecycler.ViewRecycler.Core.DataSource.ItemKeyRegistry
-- Decompile time: 3.68 ms

local u0 = 0
return {
    create = function(a1, a2) -- Line: 23; upvalues: u0 (ref); types: a1: function?, a2: string
        local u2 = {}
        local u7 = ("%*: keys must be strings"):format(a2)
        local u12 = ("%*: setItem must preserve the existing key"):format(a2)

        local function resolve(a1_2, a2)
            -- Line: 28
            -- upvalues: a1 (val), u0 (upval), u7 (val)
            -- types: a1_2: userdata, a2: number
            local v1

            if a1 == nil then
                u0 = u0 + 1
                v1 = ("view-recycler:%*"):format(u0)
            else
                v1 = a1(a1_2, a2)
            end

            assert(type(v1) == "string", u7)

            return v1
        end

        return {
            claim = function(a1_2, a2_2)
                -- Line: 34
                -- upvalues: a1 (val), u0 (upval), u7 (val), u2 (ref), a2 (val)
                -- types: a1_2: userdata, a2_2: number
                local v1

                if a1 == nil then
                    u0 = u0 + 1
                    v1 = ("view-recycler:%*"):format(u0)
                else
                    v1 = a1(a1_2, a2_2)
                end

                assert(type(v1) == "string", u7)

                if u2[v1] ~= nil then
                    assert(false, (("%*: duplicate key \"%*\""):format(a2, v1)))
                end

                u2[v1] = true

                return v1
            end,
            assertPreserved = function(a1_2, a2, a3) -- Line: 75; upvalues: a1 (val), u0 (upval), u7 (val), u12 (val)
                if a1 ~= nil then
                    local v1

                    if a1 == nil then
                        u0 = u0 + 1
                        v1 = ("view-recycler:%*"):format(u0)
                    else
                        v1 = a1(a2, a3)
                    end

                    assert(type(v1) == "string", u7)
                    assert(v1 == a1_2, u12)
                end
            end,
            release = function(a1) -- Line: 80; upvalues: u2 (ref), a2 (val)
                if u2[a1] == nil then
                    assert(false, (("%*: cannot release missing key \"%*\""):format(a2, a1)))
                end

                u2[a1] = nil
            end,
            adopt = function(a1) -- Line: 86; upvalues: u2 (ref)
                u2[a1] = true
            end,
            replace = function(a1_2, a2_2, a3)
                -- Line: 43
                -- upvalues: a1 (val), u0 (upval), u7 (val), u2 (ref), a2 (val)
                -- types: a1_2: string, a2_2: userdata, a3: number
                local v1

                if a1 == nil then
                    u0 = u0 + 1
                    v1 = ("view-recycler:%*"):format(u0)
                else
                    v1 = a1(a2_2, a3)
                end

                assert(type(v1) == "string", u7)

                if u2[a1_2] == nil then
                    assert(false, (("%*: cannot replace missing key \"%*\""):format(a2, a1_2)))
                end

                if v1 ~= a1_2 and u2[v1] ~= nil then
                    assert(false, (("%*: duplicate key \"%*\""):format(a2, v1)))
                end

                if v1 ~= a1_2 then
                    u2[a1_2] = nil
                    u2[v1] = true
                end

                return v1
            end,
            rebuild = function(a1_2)
                -- Line: 58
                -- upvalues: a1 (val), u0 (upval), u7 (val), a2 (val), u2 (ref)
                -- types: a1_2: table
                local v1
                local v2 = table.create(#a1_2)
                local v3 = {}
                local v4 = nil
                local v5 = nil

                for i, j in a1_2, v4, v5 do
                    if a1 == nil then
                        u0 = u0 + 1
                        v1 = ("view-recycler:%*"):format(u0)
                    else
                        v1 = a1(j, i)
                    end

                    assert(type(v1) == "string", u7)

                    if v3[v1] ~= nil then
                        assert(false, (("%*: duplicate key \"%*\""):format(a2, v1)))
                    end

                    v2[i] = v1
                    v3[v1] = true
                end

                u2 = v3

                return v2
            end,
            clear = function() -- Line: 91; upvalues: u2 (ref)
                u2 = {}
            end,
            snapshot = function() -- Line: 94; upvalues: u2 (ref)
                return table.clone(u2)
            end,
            restore = function(a1) -- Line: 97; upvalues: u2 (ref)
                u2 = table.clone(a1)
            end,
        }
    end,
    generatedKey = function() -- Line: 18; upvalues: u0 (ref)
        u0 = u0 + 1
        return (("view-recycler:%*"):format(u0))
    end,
}