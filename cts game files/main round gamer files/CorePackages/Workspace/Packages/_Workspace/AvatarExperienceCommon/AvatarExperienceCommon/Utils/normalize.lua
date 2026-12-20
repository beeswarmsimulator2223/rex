-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Utils.normalize
-- Decompile time: 10.94 ms

local function normalizeType(a1, a2) -- Line: 3
    if type(a1) == a2 then
        return a1
    end

    return nil, (("Type %* required, got %*."):format(a2, (type(a1))))
end

local function prepareValuesForError(a1) -- Line: 10; types: a1: table
    local v1 = {}

    for i, j in a1 do
        table.insert(v1, (tostring(j)))
    end

    return table.concat(v1, ", ")
end

local function normalizeValue(a1, a2) -- Line: 18; upvalues: prepareValuesForError (val); types: a2: table
    if table.find(a2, a1) then
        return a1
    end

    return nil, (("Expected value to be one of %*, got %*."):format(prepareValuesForError(a2), a1))
end

local function normalizeString(a1) -- Line: 29; upvalues: normalizeType (val)
    return normalizeType(a1, "string")
end

local function normalizeTable(a1, a2) -- Line: 37; types: a2: table
    local fn, required, v1, v2, v3
    local v4 = {}

    if type(a1) ~= "table" then
        return nil, (("Type table required, got %*."):format((type(a1))))
    end

    local v5 = {}
    local v6 = nil
    local v7 = nil

    for i, j in a2, v6, v7 do
        required = if type(j) ~= "table" then false else j.required
        fn = if type(j) ~= "table" then j else j.fn
        v1 = v8[i]

        if type(v1) == "nil" and not required then
            continue
        end

        v2, v3 = fn(v1)

        if v3 then
            table.insert(v4, (("%* normalization failed with: %*"):format(i, v3)))
        end

        if v3 and required then
            return nil, table.concat(v4, " ")
        end

        v5[i] = v2
    end

    local v9 = nil

    if next(v4) then
        v9 = table.concat(v4, " ")
    end

    return v5, v9
end

local function normalizeList(a1, a2) -- Line: 85; types: a2: function
    local v1, v2

    if type(a1) ~= "table" then
        return nil, (("Type table required, got %*."):format((type(a1))))
    end

    local v3 = {}
    local v4 = {}
    local v5 = nil
    local v6 = nil

    for i, j in a1, v5, v6 do
        v2, v1 = a2(j)

        if v1 then
            table.insert(v3, (("%* normalization failed with: %*"):format(i, v1)))
        end

        if v2 then
            table.insert(v4, v2)
        end
    end

    local v7 = nil

    if next(v3) then
        v7 = table.concat(v3, " ")
    end

    return v4, v7
end

local function normalizeUnion(a1, a2) -- Line: 107; types: a2: table
    local v1

    for i, j in a2 do
        v1 = j(a1)

        if v1 then
            return v1
        end
    end

    return nil, "Value did not match any union."
end

return {
    normalizeType = normalizeType,
    normalizeValue = normalizeValue,
    normalizeBoolean = function(a1) -- Line: 25; upvalues: normalizeType (val)
        return normalizeType(a1, "boolean")
    end,
    normalizeString = normalizeString,
    normalizeNumber = function(a1) -- Line: 33; upvalues: normalizeType (val)
        return normalizeType(a1, "number")
    end,
    normalizeTable = normalizeTable,
    normalizeList = normalizeList,
    normalizeUnion = normalizeUnion,
    normalizeStringToBoolean = function(a1) -- Line: 118; types: a1: string?
        if a1 then
            return a1 == "true"
        end

        return nil, "value is nil"
    end,
    makeNormalizeTableFn = function(a1) -- Line: 125; upvalues: normalizeTable (val); types: a1: table
        return function(a1_2) -- Line: 128; upvalues: normalizeTable (upval), a1 (val); types: a1_2: userdata?
            return normalizeTable(a1_2, a1)
        end
    end,
    makeNormalizeListFn = function(a1) -- Line: 133; upvalues: normalizeList (val); types: a1: function
        return function(a1_2) -- Line: 134; upvalues: normalizeList (upval), a1 (val); types: a1_2: userdata?
            return normalizeList(a1_2, a1)
        end
    end,
    makeNormalizeUnionFn = function(a1) -- Line: 139; upvalues: normalizeUnion (val); types: a1: table
        return function(a1_2) -- Line: 140; upvalues: normalizeUnion (upval), a1 (val); types: a1_2: userdata?
            return normalizeUnion(a1_2, a1)
        end
    end,
    makeNormalizeValueFn = function(a1) -- Line: 145; upvalues: normalizeValue (val)
        return function(a1_2) -- Line: 146; upvalues: normalizeValue (upval), a1 (val); types: a1_2: userdata?
            return normalizeValue(a1_2, a1)
        end
    end,
    makeRequired = function(a1) -- Line: 151; types: a1: function
        return {required = true, fn = a1}
    end,
    normalizeNotEmptyString = function(a1) -- Line: 156; upvalues: normalizeString (val)
        if a1 ~= nil and a1 ~= "" then
            return normalizeString(a1)
        end

        return nil, nil
    end,
}