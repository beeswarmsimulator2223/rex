-- Script path: game:GetService("CorePackages").Packages._Index.RecycledInlineLayout.RecycledInlineLayout.Layout.layout
-- Decompile time: 19.36 ms

local RecycledInlineLayout = script:FindFirstAncestor("RecycledInlineLayout")
require(RecycledInlineLayout.Types)
require(RecycledInlineLayout.Layout.flatten)

local merge = require(RecycledInlineLayout.Layout.merge)

local function sizeOf(a1, a2, a3) -- Line: 36
    local definition = a1.definition

    if definition.split == nil and a3.reportedSize ~= nil then
        local v1 = a3.reportedSize(a1.key, a2)

        if v1 ~= nil then
            return v1
        end
    end

    return definition.measure(a2, a3)
end

local function closeRow(a1, a2) -- Line: 51; types: a1: table
    local v1 = 0
    local v2 = nil
    local v3 = nil

    for i, j in a1.pending, v2, v3 do
        v1 = v1 + j.size.X
    end

    a1.rawWidth = v1
    local v4 = a1.pending[#a1.pending]

    if v4 ~= nil and v4.leaf.definition.trimEnd ~= nil then
        v2 = v4.leaf.definition.trimEnd(v4.props)

        if v2 ~= v4.props then
            v4.props = v2
            local leaf = v4.leaf
            local definition = leaf.definition

            if definition.split ~= nil or a2.reportedSize == nil then
                v3 = definition.measure(v2, a2)
            else
                local v5 = a2.reportedSize(leaf.key, v2)
                v3 = if v5 == nil then definition.measure(v2, a2) else v5
            end

            v4.size = v3
        end
    end

    v2 = 0
    v3 = 0

    for k, n in a1.pending do
        v2 = v2 + n.size.X
        v3 = math.max(v3, n.size.Y)
    end

    a1.width = v2
    a1.height = v3
end

local function alignOffset(a1, a2, a3) -- Line: 74; types: a2: number, a3: number
    if a1 == Enum.HorizontalAlignment.Center then
        return (a2 - a3) / 2
    end

    if a1 == Enum.HorizontalAlignment.Right then
        return a2 - a3
    end

    return 0
end

local function breakIntoRows(a1, a2, a3) -- Line: 83; upvalues: closeRow (val); types: a1: table, a2: number
    local definition, definition_2, definition_3, props, v1, v2, v3, v4, v5, v6, v7, v8
    local u243 = {}
    local u245 = {width = 0, height = 0, rawWidth = 0, pending = {}}
    local u251 = false
    local u222 = a2
    local u264 = false
    local v9 = 0
    local v10 = #a1 * 16 + 1000

    local function flushRow(a1)
        -- Line: 92
        -- upvalues: closeRow (upval), u245 (ref), a3 (val), u243 (val), u222 (ref), a2 (val), u264 (ref), u251 (ref)
        -- types: a1: boolean
        closeRow(u245, a3)
        table.insert(u243, u245)

        u245 = {width = 0, height = 0, rawWidth = 0, pending = {}}
        u222 = a2
        u264 = a1
        u251 = u251 or a1
    end

    local function push(a1, a2, a3, a4)
        -- Line: 101
        -- upvalues: u245 (ref), u222 (ref)
        -- types: a3: userdata, a4: number
        table.insert(
            u245.pending,
            {leaf = a1, props = a2, size = a3, index = a4}
        )

        u222 = u222 - a3.X
    end

    local v11 = nil
    local v12 = nil

    for i, j in a1, v11, v12 do
        if j.type ~= "HardBreak" then
            definition = j.definition
            props = j.props
            v1 = 0

            while props ~= nil do
                if not (v9 < v10) then
                    break
                end

                v9 = v9 + 1

                if #u245.pending == 0 and u264 and definition.trimStart ~= nil then
                    props = definition.trimStart(props)

                    if props == nil then
                        break
                    end
                end

                v2 = props
                definition_2 = j.definition

                if definition_2.split ~= nil or a3.reportedSize == nil then
                    v3 = definition_2.measure(v2, a3)
                else
                    v5 = a3.reportedSize(j.key, v2)
                    v3 = if v5 == nil then definition_2.measure(v2, a3) else v5
                end

                if v3.X <= u222 then
                    v1 = v1 + 1
                    table.insert(
                        u245.pending,
                        {leaf = j, props = v2, size = v3, index = v1}
                    )

                    u222 = u222 - v3.X
                    break
                end

                if definition.split == nil then
                    if #u245.pending == 0 then
                        v4 = v2
                        v5 = nil

                        if definition.split ~= nil and definition.canForceSplit then
                            v6, v7 = definition.split(v2, u222, true, a3)
                            v4 = v6
                            v5 = v7
                        end

                        v1 = v1 + 1
                        definition_3 = j.definition

                        if definition_3.split ~= nil or a3.reportedSize == nil then
                            v7 = definition_3.measure(v4, a3)
                        else
                            v8 = a3.reportedSize(j.key, v4)
                            v7 = if v8 == nil then definition_3.measure(v4, a3) else v8
                        end

                        table.insert(
                            u245.pending,
                            {leaf = j, props = v4, size = v7, index = v1}
                        )

                        u222 = u222 - v7.X
                        props = v5
                    end
                else
                    v4, v5 = definition.split(v2, u222, false, a3)
                    v6 = definition.measure(v4, a3)

                    if v5 == nil or not (v6.X <= u222) then
                        if #u245.pending == 0 then
                            v4 = v2
                            v5 = nil

                            if definition.split ~= nil and definition.canForceSplit then
                                v6, v7 = definition.split(v2, u222, true, a3)
                                v4 = v6
                                v5 = v7
                            end

                            v1 = v1 + 1
                            definition_3 = j.definition

                            if definition_3.split ~= nil or a3.reportedSize == nil then
                                v7 = definition_3.measure(v4, a3)
                            else
                                v8 = a3.reportedSize(j.key, v4)
                                v7 = if v8 == nil then definition_3.measure(v4, a3) else v8
                            end

                            table.insert(
                                u245.pending,
                                {leaf = j, props = v4, size = v7, index = v1}
                            )

                            u222 = u222 - v7.X
                            props = v5
                        end
                    else
                        v1 = v1 + 1
                        table.insert(
                            u245.pending,
                            {leaf = j, props = v4, size = v6, index = v1}
                        )

                        u222 = u222 - v6.X
                        props = v5
                    end
                end

                flushRow(true)
            end
        else
            flushRow(false)
        end
    end

    if #u245.pending > 0 then
        closeRow(u245, a3)
        table.insert(u243, u245)
    end

    return {rows = u243, wrapped = u251}
end

return function(a1, a2, a3, a4)
    -- Line: 164
    -- upvalues: breakIntoRows (val), merge (val)
    -- types: a1: table, a2: number
    local decoration, members, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19,
        v20, v21, width
    local HorizontalAlignment = a3.HorizontalAlignment or Enum.HorizontalAlignment.Left
    local v22 = a3.VerticalPadding or 0
    local v23 = if not (a2 > 0) then {wrapped = false, rows = {}} else breakIntoRows(a1, a2, a4)
    local rows = v23.rows

    if a3.mergeText then
        local v24
        v21 = nil
        v2 = nil
        v24, v1, v4 = a4, a2, a3

        for i, j in rows, v21, v2 do
            j.pending = merge(j.pending, v24)
            v3 = 0

            for k, n in j.pending do
                v3 = v3 + n.size.X
            end

            j.width = v3
        end
    end

    local v25 = 0
    v21 = 0

    for m, i5 in rows do
        v25 = math.max(v25, i5.width)
        v21 = math.max(v21, i5.rawWidth)
    end

    v2 = if not v4.fitContent then v1 else v25
    local v26 = {}
    local v27 = {}
    v3 = {}
    local v28 = 0
    local v29 = nil
    local v30 = nil

    for i6, i7 in rows, v29, v30 do
        if i6 > 1 then
            v28 = v28 + v22
        end

        width = i7.width
        v5 = if HorizontalAlignment ~= Enum.HorizontalAlignment.Center then
            if HorizontalAlignment ~= Enum.HorizontalAlignment.Right then 0 else v2 - width
        else
            (v2 - width) / 2
        v6 = {}
        v7 = {}
        v9 = nil
        v10 = nil

        for i8, i9 in i7.pending, v9, v10 do
            v13 = Vector2.new(v5, v28 + (i7.height - i9.size.Y) / 2)
            table.insert(
                v26,
                {
                    key = ("%*#%*"):format(i9.leaf.key, i9.index),
                    leafKey = i9.leaf.key,
                    definition = i9.leaf.definition,
                    props = i9.props,
                    spans = i9.leaf.spans,
                    position = v13,
                    size = i9.size,
                }
            )

            members = i9.members or {i9}
            v15 = if not i9.members then
                1
            else
                i9.size.X / math.max(i9.membersWidth or 1, 1)
            v16 = v5
            v17 = nil
            v18 = nil

            for i10, i11 in members, v17, v18 do
                v19 = i11.size.X * v15

                for i12, i13 in i11.leaf.spans do
                    if i13.definition.decoration ~= nil then
                        v20 = v6[i13.key]

                        if v20 ~= nil then
                            v20.maxX = v16 + v19
                        else
                            v6[i13.key] = {minX = v16, maxX = v16 + v19}
                            table.insert(v7, i13)
                        end
                    end
                end

                v16 = v16 + v19
            end

            v5 = v5 + i9.size.X
        end

        v9 = nil
        v10 = nil

        for i14, i15 in v7, v9, v10 do
            v13 = v6[i15.key]
            v14 = v27[i15.key]

            if v14 == nil then
                v14 = {span = i15, rows = {}}
                v27[i15.key] = v14

                table.insert(v3, i15.key)
            end

            table.insert(
                v14.rows,
                {
                    position = Vector2.new(v13.minX, v28),
                    size = Vector2.new(v13.maxX - v13.minX, i7.height),
                }
            )
        end

        v28 = v28 + i7.height
    end

    local v31 = {}
    v30 = nil
    local v32 = nil

    for i16, i17 in v3, v30, v32 do
        v6 = v27[i17]
        decoration = v6.span.definition.decoration
        v8 = (1 / 0)
        v9 = (1 / 0)
        v10 = (-1 / 0)
        v11 = (-1 / 0)

        for i18, i19 in v6.rows do
            v8 = math.min(v8, i19.position.X)
            v9 = math.min(v9, i19.position.Y)
            v10 = math.max(v10, i19.position.X + i19.size.X)
            v11 = math.max(v11, i19.position.Y + i19.size.Y)
        end

        v12 = Vector2.new(v8, v9)
        v13 = table.create(#v6.rows)

        for i20, i21 in v6.rows do
            v18 = {position = i21.position - v12, size = i21.size}
            v13[i20] = v18
        end

        table.insert(
            v31,
            {
                key = i17,
                span = v6.span,
                definition = decoration,
                position = v12,
                size = Vector2.new(v10 - v8, v11 - v9),
                rows = v13,
            }
        )
    end

    return {
        fragments = v26,
        decorations = v31,
        height = v28,
        contentWidth = v25,
        wrapped = v23.wrapped,
        naturalWidth = v21,
    }
end