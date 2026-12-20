-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.DataModelStreaming.DataModelStreaming.compactDataModelPayload
-- Decompile time: 19.20 ms

local applyNumericPrecision
local u0 = {"-inf", "-inf", "inf", "inf"}
local u5 = {0, 0}
local u8 = {0, 0, 0, 0}

local function roundToDecimalPrecision(a1) -- Line: 20; types: a1: number
    if a1 >= 0 then
        return math.floor(a1 * 100000 + 0.5) / 100000
    end

    return math.ceil(a1 * 100000 - 0.5) / 100000
end

function applyNumericPrecision(a1) -- Line: 28; upvalues: applyNumericPrecision (val)
    if typeof(a1) == "number" then
        if a1 >= 0 then
            return math.floor(a1 * 100000 + 0.5) / 100000
        end

        return math.ceil(a1 * 100000 - 0.5) / 100000
    end

    if typeof(a1) ~= "table" then
        return a1
    end

    local v1 = {}

    for i, j in a1 do
        v1[i] = (applyNumericPrecision(j))
    end

    return v1
end

local function toVectorCode(a1) -- Line: 42; types: a1: table
    local v1 = #a1

    if v1 ~= 2 and v1 ~= 4 then
        return nil
    end

    if v1 == 4
        and a1[1] == "-inf"
        and a1[2] == "-inf"
        and a1[3] == "inf"
        and a1[4] == "inf" then
        return 0
    end

    for i, j in a1 do
        if typeof(j) == "number" and j == 0 then
            continue
        end

        return nil
    end

    if v1 == 2 then
        return 1
    end

    return 2
end

local function getSchemaName(a1, a2) -- Line: 62; types: a1: string
    local v1 = "s_"
    local v2 = typeof(a2)

    if v2 == "boolean" then
        v1 = "b_"
    end

    if v2 == "number" then
        v1 = if a2 % 1 ~= 0 then "n_" else "i_"
    end

    if v2 == "table" then
        v1 = "v_"
    end

    return v1 .. a1
end

local function compressPackedProperties(a1) -- Line: 83; types: a1: table
    local v1
    local v2 = 0
    local v3 = nil

    for i, j in a1, nil, v3 do
        if j ~= "" then
            v2 = i
        end
    end

    if v2 == 0 then
        return ""
    end

    local v4 = {}
    local v5 = 1
    local v6 = a1

    while v5 <= v2 do
        if v6[v5] == "" then
            v3 = v5

            while v3 <= v2 do
                if v6[v3] ~= "" then
                    break
                end

                v3 = v3 + 1
            end

            v1 = v3 - v5

            if not (v1 > 2) then
                for k = 1, v1 do
                    table.insert(v4, "")
                end
            else
                table.insert(v4, "-" .. (tostring(v1)))
            end

            v5 = v3
        else
            table.insert(v4, v6[v5])

            v5 = v5 + 1
        end
    end

    return table.concat(v4, ",")
end

local function collectSchema(a1) -- Line: 120; types: a1: table
    local collectProperties
    local u1 = {}

    function collectProperties(a1) -- Line: 123; upvalues: u1 (val), collectProperties (val); types: a1: table
        local v1, v2
        local v3 = nil
        local v4 = nil

        for i, j in a1.Properties, v3, v4 do
            if j ~= nil then
                v1 = "s_"
                v2 = typeof(j)

                if v2 == "boolean" then
                    v1 = "b_"
                end

                if v2 == "number" then
                    v1 = if j % 1 ~= 0 then "n_" else "i_"
                end

                if v2 == "table" then
                    v1 = "v_"
                end

                u1[v1 .. i] = true
            end
        end

        for k, n in a1.Children do
            collectProperties(n)
        end
    end

    collectProperties(a1)

    local v1 = {}

    for i, j in u1 do
        table.insert(v1, i)
    end

    table.sort(v1)

    local v2 = {}

    for k, n in v1 do
        v2[n] = k
    end

    return v1, v2
end

return function(a1)
    -- Line: 151
    -- upvalues: collectSchema (val), u0 (val), u5 (val), u8 (val), toVectorCode (val), applyNumericPrecision (val)
    -- upvalues: compressPackedProperties (val)
    -- types: a1: table
    local appendNode, serializeMappingValue
    local u3, u4 = collectSchema(a1)
    local u5_2 = {}
    local u6 = {[0] = u0, u5, u8}
    local u11 = 3

    function serializeMappingValue(a1) -- Line: 162; upvalues: serializeMappingValue (val)
        local v1 = typeof(a1)

        if v1 == "nil" then
            return "nil"
        end

        if v1 == "boolean" then
            if a1 then
                return "b:1"
            end

            return "b:0"
        end

        if v1 == "number" then
            return "n:" .. tostring(a1)
        end

        if v1 == "string" then
            return "s:" .. a1
        end

        if v1 ~= "table" then
            return v1 .. ":" .. tostring(a1)
        end

        local v2 = #a1
        local v3 = table.create(v2)

        for i = 1, v2 do
            v3[i] = (serializeMappingValue(a1[i]))
        end

        local v4 = {}
        local v5 = nil
        local v6 = nil

        for j, k in a1, v5, v6 do
            if typeof(j) ~= "number" or j < 1 or v2 < j or j % 1 ~= 0 then
                table.insert(v4, (serializeMappingValue(j)) .. "=" .. (serializeMappingValue(k)))
            end
        end

        table.sort(v4)

        return "t:[" .. (table.concat(v3, ",")) .. "]{" .. (table.concat(v4, ",")) .. "}"
    end

    local function mapValue(a1)
        -- Line: 191
        -- upvalues: toVectorCode (upval), serializeMappingValue (val), u5_2 (val), u6 (val), u11 (ref)
        local v1

        if typeof(a1) == "table" then
            v1 = toVectorCode(a1)

            if v1 ~= nil then
                return v1
            end
        end

        v1 = serializeMappingValue(a1)
        local v2 = u5_2[v1]

        if v2 ~= nil then
            return v2
        end

        while u6[u11] ~= nil do
            u11 = u11 + 1
        end

        local v3 = u11
        u11 = u11 + 1
        u5_2[v1] = v3
        u6[v3] = a1

        return v3
    end

    local function encodeProperties(a1)
        -- Line: 216
        -- upvalues: u3 (val), u4 (val), mapValue (val), applyNumericPrecision (upval), compressPackedProperties (upval)
        -- types: a1: table
        local v1, v2
        local v3 = {}
        local v4 = #u3

        for i = 1, v4 do
            v3[i] = ""
        end

        local v5 = nil
        local v6 = nil

        for j, k in a1, v5, v6 do
            if k ~= nil then
                v1 = "s_"
                v2 = typeof(k)

                if v2 == "boolean" then
                    v1 = "b_"
                end

                if v2 == "number" then
                    v1 = if k % 1 ~= 0 then "n_" else "i_"
                end

                if v2 == "table" then
                    v1 = "v_"
                end

                v1 = u4[v1 .. j]

                if v1 ~= nil then
                    v3[v1] = (tostring((mapValue((applyNumericPrecision(k))))))
                end
            end
        end

        return compressPackedProperties(v3)
    end

    local u15 = {}
    local u16 = 1

    function appendNode(a1, a2)
        -- Line: 236
        -- upvalues: u16 (ref), encodeProperties (val), u15 (val), appendNode (val)
        -- types: a1: table, a2: number
        local v1 = u16
        u16 = u16 + 1
        local v2 = {id = v1, parentId = a2, p = encodeProperties(a1.Properties)}
        local v3 = ("%*,%*"):format(v2.id, v2.parentId)

        if v2.p ~= "" then
            v3 = v3 .. (",%*"):format(v2.p)
        end

        table.insert(u15, v3)

        for i, j in a1.Children do
            appendNode(j, v1)
        end
    end

    local v1 = encodeProperties(a1.Properties)
    local v2 = "0,-1"

    if v1 ~= "" then
        v2 = v2 .. (",%*"):format(v1)
    end

    table.insert(u15, v2)

    for i, j in a1.Children do
        appendNode(j, 0)
    end

    return {mappings = u6, root = table.concat(u15, "\n"), schema = u3}
end