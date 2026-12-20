-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Layout.merge
-- Decompile time: 12.27 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
local Reactive = require(RecycledInlineLayout.Utils.Reactive)

require(RecycledInlineLayout.Types)

local u15 = setmetatable(
    {},
    {__mode = "k"}
)

local function styleNames(a1) -- Line: 28; upvalues: u15 (val)
    local v1 = u15[a1]

    if v1 == nil then
        v1 = {}

        for i, j in a1.props do
            if j.layout == "none" and j.delivery == "binding" then
                table.insert(v1, i)
            end
        end

        table.sort(v1)

        u15[a1] = v1
    end

    return v1
end

local function runKind(a1) -- Line: 44; upvalues: styleNames (val), Reactive (val); types: a1: table
    local v1
    local v2 = nil

    for i, j in styleNames(a1.leaf.definition) do
        v1 = Reactive.kindOf(a1.props[j])

        if v1 ~= nil then
            if v2 ~= nil and v2 ~= v1 then
                return false
            end

            v2 = v1
        end
    end

    return v2
end

local function canJoin(a1, a2, a3, a4, a5) -- Line: 58; upvalues: runKind (val); types: a1: table, a2: table
    if a2.leaf.definition == a1.leaf.definition
        and a2.props.testId == nil
        and a3.canMerge(a2.props) then
        if a3.labelKey(a2.props) ~= a4 then
            return false, a5
        end

        local v1 = runKind(a2)

        if v1 == false then
            return false, a5
        end

        if a5 ~= nil and v1 ~= nil and v1 ~= a5 then
            return false, a5
        end

        local v2 = true

        if a5 ~= nil then
            return v2, a5
        end

        return v2, v1
    end

    return false, a5
end

local function allShare(a1, a2) -- Line: 87; upvalues: Reactive (val); types: a1: table, a2: table
    local v1, v2, v3
    local v4 = nil
    local v5 = nil
    local v6 = a1

    for i, j in a2, v4, v5 do
        v2 = v6[1].props[j]
        v3 = #v6

        for k = 2, v3 do
            v1 = v6[k].props[j]

            if Reactive.kindOf(v2) == nil and Reactive.kindOf(v1) == nil then
                if a1[1].leaf.definition.props[j].equals(v2, v1) then
                    continue
                end

                return false
            end

            if not rawequal(v2, v1) then
                return false
            end
        end
    end

    return true
end

local function snapshot(a1, a2) -- Line: 105; upvalues: Reactive (val); types: a2: table
    local v1 = table.clone(a1)

    for i, j in a2 do
        v1[j] = (Reactive.peek(v1[j]))
    end

    return v1
end

local function combine(a1, a2, a3, a4)
    -- Line: 113
    -- upvalues: styleNames (val), Reactive (val), allShare (val)
    -- types: a1: table
    local v1, v2, v3, v4, v5, v6, v7, v8, v9, v10
    local v11 = a1[1]
    local v12 = styleNames(v11.leaf.definition)
    local u366 = table.create(#a1)
    local v13 = 0
    local v14 = 0
    local v15 = nil
    local v16 = nil
    local v17, v18 = a3, a4

    for i, j in a1, v15, v16 do
        v2 = table.clone(j.props)

        for k, n in v12 do
            v2[n] = (Reactive.peek(v2[n]))
        end

        u366[i] = v2
        v13 = v13 + j.size.X
        v14 = math.max(v14, j.size.Y)
    end

    local u372 = a2.base(u366)
    local sharedOnly = a2.sharedOnly
    v16 = {}

    if sharedOnly ~= nil then
        v1 = allShare(a1, sharedOnly)

        for m, i5 in sharedOnly do
            if not v1 then
                u372[i5] = nil
            else
                v16[i5] = true
            end
        end
    end

    v1 = table.clone(u372)
    local u343 = {}
    v2 = {}
    local v19 = nil
    local v20 = nil

    for i6, i7 in v12, v19, v20 do
        v3 = v11.props[i7]
        v4 = true
        v5 = #a1

        for i8 = 2, v5 do
            v8 = a1[i8].props[i7]

            if not rawequal(v8, v3) then
                v4 = false
                break
            end
        end

        if v16[i7] then
            v4 = true
        elseif sharedOnly ~= nil and table.find(sharedOnly, i7) ~= nil then
            v4 = false
        end

        if not v4 then
            v6 = nil
            v7 = nil

            for i9, i10 in a1, v6, v7 do
                v9 = i10.props[i7]

                if Reactive.kindOf(v9) ~= nil then
                    v10 = u343[i9] or {}
                    u343[i9] = v10
                    u343[i9][i7] = true
                    v2[("%*.%*"):format(i9, i7)] = v9
                end
            end
        elseif Reactive.kindOf(v3) == nil then
            if Reactive.kindOf(v3) ~= nil then
                v1[i7] = v3
            end
        elseif a2.label.props[i7] == nil then
            v6 = nil
            v7 = nil

            for i11, i12 in a1, v6, v7 do
                v9 = i12.props[i7]

                if Reactive.kindOf(v9) ~= nil then
                    v10 = u343[i11] or {}
                    u343[i11] = v10
                    u343[i11][i7] = true
                    v2[("%*.%*"):format(i11, i7)] = v9
                end
            end
        elseif Reactive.kindOf(v3) ~= nil then
            v1[i7] = v3
        end
    end

    v19 = table.clone(u372)
    local v21 = table.create(#a1)

    for i13, i14 in u366 do
        v21[i13] = (a2.markup(i14, u372))
    end

    v19.Markup = table.concat(v21)
    v20 = a2.label.measure(v19, v17)
    local Markup = if next(v2) == nil then
        v19.Markup
    else
        Reactive.combine(
            v18,
            v2,
            function(a1_2)
                -- Line: 178
                -- upvalues: a1 (val), u366 (val), u343 (val), a2 (val), u372 (val)
                -- types: a1_2: table?
                local v1
                local v2 = table.create(#a1)
                local v3 = nil
                local v4 = nil
                local v5 = a1_2

                for i, j in u366, v3, v4 do
                    v1 = j

                    if v5 ~= nil and u343[i] ~= nil then
                        v1 = table.clone(j)

                        for k in u343[i] do
                            v1[k] = v5[("%*.%*"):format(i, k)]
                        end
                    end

                    v2[i] = (a2.markup(v1, u372))
                end

                return table.concat(v2)
            end
        )
    v1.Markup = Markup

    return {
        leaf = {
            type = "Leaf",
            key = ("%*~merged"):format(v11.leaf.key),
            definition = a2.label,
            props = v1,
            spans = {},
        },
        props = v1,
        size = Vector2.new(math.max(v13, v20.X), v14),
        index = v11.index,
        members = a1,
        membersWidth = v13,
    }
end

return function(a1, a2) -- Line: 216; upvalues: runKind (val), canJoin (val), combine (val); types: a1: table
    local merge, v1, v2, v3, v4, v5, v6, v7, v8
    local v9 = {}
    local v10 = 1
    local v11 = a1

    while v10 <= #v11 do
        v4 = v11[v10]
        merge = v4.leaf.definition.merge
        v5 = v10
        v6 = nil
        v7 = if merge == nil then false else runKind(v4)

        if merge ~= nil
            and v7 ~= false
            and v4.props.testId == nil
            and merge.canMerge(v4.props) then
            v6 = v7
            v8 = merge.labelKey(v4.props)

            while v5 < #v11 do
                v2, v3 = canJoin(v4, v11[v5 + 1], merge, v8, v6)

                if not v2 then
                    break
                end

                v6 = v3
                v5 = v5 + 1
            end
        end

        if not (v10 < v5) then
            table.insert(v9, v4)
        else
            table.insert(
                v9,
                (combine(
                    table.move(
                        v11,
                        v10,
                        v5,
                        1,
                        {}
                    ),
                    merge,
                    v1,
                    v6
                ))
            )
        end

        v10 = v5 + 1
    end

    return v9
end