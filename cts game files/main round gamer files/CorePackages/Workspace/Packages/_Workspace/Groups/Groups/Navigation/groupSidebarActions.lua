-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Navigation.groupSidebarActions
-- Decompile time: 5.71 ms

local u0 = {}
local u1 = {}
local u2 = {}

local function add(a1, a2, a3) -- Line: 16; types: a1: table, a2: string
    local u4 = a1[a2]

    if not u4 then
        u4 = {}
        a1[a2] = u4
    end

    table.insert(u4, a3)

    return function() -- Line: 23; upvalues: u4 (ref), a3 (val), a1 (val), a2 (val)
        local v1 = table.find(u4, a3)

        if v1 then
            table.remove(u4, v1)
        end

        if #u4 == 0 and a1[a2] == u4 then
            a1[a2] = nil
        end
    end
end

local function latest(a1, a2) -- Line: 34; types: a1: table, a2: string?
    local v1 = if not a2 then nil else a1[a2]

    if v1 then
        return v1[#v1]
    end

    return nil
end

local function linkedHandler(a1) -- Line: 40; upvalues: u1 (val), u0 (val); types: a1: string?
    local v1, v2, v3, v4

    if not (if not a1 then nil else u1[a1]) then
        return nil
    end

    for i = #v1, 1, -1 do
        v3 = v1[i]
        v4 = if not v3 then nil else u0[v3]
        v2 = if not v4 then nil else v4[#v4]

        if v2 then
            return v2
        end
    end

    return nil
end

return {
    register = function(a1, a2) -- Line: 55; upvalues: u0 (val); types: a1: string, a2: function
        local u2 = u0
        local u4 = u2[a1]

        if not u4 then
            u4 = {}
            u2[a1] = u4
        end

        table.insert(u4, a2)

        return function() -- Line: 23; upvalues: u4 (ref), a2 (val), u2 (val), a1 (val)
            local v1 = table.find(u4, a2)

            if v1 then
                table.remove(u4, v1)
            end

            if #u4 == 0 and u2[a1] == u4 then
                u2[a1] = nil
            end
        end
    end,
    link = function(a1, a2) -- Line: 59; upvalues: u1 (val); types: a1: string, a2: string
        local u2 = u1
        local u4 = u2[a1]

        if not u4 then
            u4 = {}
            u2[a1] = u4
        end

        table.insert(u4, a2)

        return function() -- Line: 23; upvalues: u4 (ref), a2 (val), u2 (val), a1 (val)
            local v1 = table.find(u4, a2)

            if v1 then
                table.remove(u4, v1)
            end

            if #u4 == 0 and u2[a1] == u4 then
                u2[a1] = nil
            end
        end
    end,
    openGroup = function(a1, a2, a3, a4, a5)
        -- Line: 62
        -- upvalues: u0 (val), u1 (val)
        -- types: a1: string?, a2: string?, a3: string?, a4: string?, a5: string?
        local v1, v2, v3, v4
        local v5 = if not a1 then nil else u0[a1]
        local v6 = if not v5 then nil else v5[#v5]

        if v6 then
            v1, v2, v3, v4 = a2, a3, a4, a5
        else
            local v7 = if not a1 then nil else u1[a1]

            if v7 then
                local v8, v9, v10

                for i = #v7, 1, -1 do
                    v9 = v7[i]
                    v10 = if not v9 then nil else u0[v9]
                    v8 = if not v10 then nil else v10[#v10]

                    if v8 then
                        v6 = v8

                        if v6 then
                            v6(v1, v2, v3, v4)
                        end

                        return
                    end
                end

                v6 = nil
            else
                v6 = nil
                v1, v2, v3, v4 = a2, a3, a4, a5
            end
        end

        if v6 then
            v6(v1, v2, v3, v4)
        end
    end,
    registerExplore = function(a1, a2) -- Line: 74; upvalues: u2 (val); types: a1: string, a2: function
        local u2_2 = u2
        local u4 = u2_2[a1]

        if not u4 then
            u4 = {}
            u2_2[a1] = u4
        end

        table.insert(u4, a2)

        return function() -- Line: 23; upvalues: u4 (ref), a2 (val), u2_2 (val), a1 (val)
            local v1 = table.find(u4, a2)

            if v1 then
                table.remove(u4, v1)
            end

            if #u4 == 0 and u2_2[a1] == u4 then
                u2_2[a1] = nil
            end
        end
    end,
    exploreClicked = function(a1) -- Line: 77; upvalues: u2 (val); types: a1: string?
        local v1 = if not a1 then nil else u2[a1]
        local v2 = if not v1 then nil else v1[#v1]

        if v2 then
            v2()
        end
    end,
}