-- Script path: game:GetService("CorePackages").Packages._Index["LuauPolyfill-31ab8d40-1.2.3"].LuauPolyfill.AssertionError["AssertionError.global"]
-- Decompile time: 32.08 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Collections = require(Parent.Collections)
local Array = Collections.Array
local Object = Collections.Object
local Boolean = require(Parent.Boolean)
local String = require(Parent.String)

require(Parent.ES7Types)

local inspect = Collections.inspect
local Error = require(Parent_2.Error)
local InstanceOf = require(Parent.InstanceOf)
local u25 = {}
u25.stderr = {
    isTTY = false,
    columns = 0,
    hasColors = function(...) -- Line: 48
        return true
    end,
}

function ErrorCaptureStackTrace(a1, ...) -- Line: 55; upvalues: Error (val)
    Error.captureStackTrace(a1, ...)
end

local function removeColors(a1) -- Line: 60
    return a1
end

local u30 = ""
local u31 = ""
local u32 = ""
local u33 = ""
local u34 = {
    deepStrictEqual = "Expected values to be strictly deep-equal:",
    strictEqual = "Expected values to be strictly equal:",
    strictEqualObject = "Expected \"actual\" to be reference-equal to \"expected\":",
    deepEqual = "Expected values to be loosely deep-equal:",
    notDeepStrictEqual = "Expected \"actual\" not to be strictly deep-equal to:",
    notStrictEqual = "Expected \"actual\" to be strictly unequal to:",
    notStrictEqualObject = "Expected \"actual\" not to be reference-equal to \"expected\":",
    notDeepEqual = "Expected \"actual\" not to be loosely deep-equal to:",
    notIdentical = "Values have same structure but are not reference-equal:",
    notDeepEqualUnequal = "Expected values not to be loosely deep-equal:",
}

local function copyError(a1) -- Line: 88; upvalues: Object (val)
    local v1 = {}

    for i, j in (Object.keys(a1)) do
        v1[j] = a1[j]
    end

    v1.message = a1.message

    return v1
end

local function inspectValue(a1) -- Line: 99; upvalues: inspect (val)
    return inspect(
        a1,
        {
            compact = false,
            customInspect = false,
            depth = 1000,
            maxArrayLength = (1 / 0),
            showHidden = false,
            showProxy = false,
            sorted = true,
            getters = true,
        }
    )
end

local function createErrDiff(a1, a2, a3)
    -- Line: 114
    -- upvalues: inspect (val), String (val), Boolean (val), u34 (val), u25 (val), u30 (ref), u33 (ref), Array (val)
    -- upvalues: u31 (ref), u32 (ref)
    local columns, v1, v2, v3, v4, v5, v6, v7, v8, v9, v10, v11, v12, v13, v14, v15, v16, v17, v18, v19, v20, v21,
        v22, v23
    local dispatch = 0

    while true do
        if dispatch < 29 then
            if dispatch < 14 then
                if dispatch < 7 then
                    if not (dispatch < 3) then
                        dispatch = if dispatch < 5 then
                            if dispatch < 4 then
                                if typeof(a2) ~= "table" then 5 else 4
                            else
                                if a2 ~= nil then 7 else 5
                        else
                            if dispatch < 6 then
                                if typeof(a1) ~= "function" then 8 else 6
                            else
                                if typeof(a2) ~= "function" then 8 else 7
                    elseif dispatch < 1 then
                        v17 = ""
                        v18 = ""
                        v19 = ""
                        v20 = false
                        v21 = inspect(
                            a1,
                            {
                                compact = false,
                                customInspect = false,
                                depth = 1000,
                                maxArrayLength = (1 / 0),
                                showHidden = false,
                                showProxy = false,
                                sorted = true,
                                getters = true,
                            }
                        )
                        v22 = String.split(v21, "\n")
                        v23 = String.split(
                            inspect(
                                a2,
                                {
                                    compact = false,
                                    customInspect = false,
                                    depth = 1000,
                                    maxArrayLength = (1 / 0),
                                    showHidden = false,
                                    showProxy = false,
                                    sorted = true,
                                    getters = true,
                                }
                            ),
                            "\n"
                        )
                        v1 = 0
                        v2 = ""
                        dispatch = if a3 ~= "strictEqual" then 8 else 1
                    else
                        dispatch = if dispatch < 2 then
                            if typeof(a1) ~= "table" then 5 else 2
                        else
                            if a1 == nil then 5 else 3
                    end
                elseif dispatch < 10 then
                    if dispatch < 8 then
                        a3 = "strictEqualObject"
                        dispatch = 8
                    else
                        dispatch = if dispatch < 9 then
                            if #v22 ~= 1 then 32 else 9
                        else
                            if #v23 ~= 1 then 32 else 10
                    end
                elseif dispatch < 12 then
                    if dispatch < 11 then
                        dispatch = if v22[1] == v23[1] then 32 else 11
                    else
                        v3 = v22[1]
                        dispatch = if not Boolean.toJSBoolean(false) then 13 else 12
                    end
                else
                    if dispatch < 13 then end

                    v4 = v23[1]
                    dispatch = 14
                end
            elseif dispatch < 21 then
                if not (dispatch < 17) then
                    dispatch = if dispatch < 19 then
                        if dispatch < 18 then
                            if typeof(a2) ~= "table" then 19 else 18
                        else
                            if a2 ~= nil then 32 else 19
                    else
                        if dispatch < 20 then if a1 ~= 0 then 21 else 20 else if a2 == 0 then 32 else 21
                elseif dispatch < 15 then
                    v5 = (string.len(v3)) + string.len(v4)
                    dispatch = if not (v5 <= 12) then 23 else 15
                else
                    dispatch = if dispatch < 16 then
                        if typeof(a1) ~= "table" then 17 else 16
                    else
                        if a1 ~= nil then 32 else 17
                end
            elseif dispatch < 25 then
                if dispatch < 23 then
                    return (("%s\n\n"):format(u34[a3])) .. ("%s !== %s\n"):format(v22[1], v23[1])
                else
                    dispatch = if dispatch < 24 then
                        if a3 == "strictEqualObject" then 32 else 24
                    else
                        if not u25.stderr.isTTY then 26 else 25
                end
            elseif dispatch < 27 then
                columns = if dispatch < 26 then u25.stderr.columns else 80
                dispatch = 27
            else
                dispatch = if dispatch < 28 then
                    if not (v5 < columns) then 32 else 28
                else
                    if (string.sub(v3, v1 + 1, v1 + 1))
                        ~= string.sub(v4, v1 + 1, v1 + 1) then
                        30
                    else
                        29
            end
        elseif dispatch < 43 then
            if dispatch < 36 then
                if dispatch < 32 then
                    if dispatch < 30 then
                        v1 = v1 + 1
                        dispatch = 28
                    elseif dispatch < 31 then
                        dispatch = if not (v1 > 2) then 32 else 31
                    else
                        v2 = ("\n  %s^"):format((string.rep(" ", v1)))
                        v1 = 0
                        dispatch = 32
                    end
                elseif dispatch < 34 then
                    if dispatch < 33 then
                        v3 = v22[#v22]
                        v4 = v23[#v23]
                        dispatch = 33
                    else
                        dispatch = if v3 ~= v4 then 40 else 34
                    end
                elseif dispatch < 35 then
                    v5 = v1
                    v1 = v1 + 1
                    dispatch = if not (v5 < 3) then 36 else 35
                else
                    v19 = ("\n  %s%s"):format(v3, v19)
                    dispatch = 37
                end
            elseif dispatch < 39 then
                if dispatch < 37 then
                    v17 = v3
                    dispatch = 37
                elseif dispatch < 38 then
                    table.remove(v22)
                    table.remove(v23)

                    dispatch = if #v22 == 0 then 40 else 38
                else
                    dispatch = if #v23 == 0 then 40 else 39
                end
            elseif dispatch < 41 then
                if dispatch < 40 then
                    v3 = v22[#v22]
                    v4 = v23[#v23]
                    dispatch = 33
                else
                    v5 = math.max(#v22, #v23)
                    dispatch = if v5 ~= 0 then 46 else 41
                end
            elseif dispatch < 42 then
                v6 = String.split(v21, "\n")
                dispatch = if not (#v6 > 50) then 45 else 42
            else
                v6[47] = (("%s...%s"):format(u30, u33))
                dispatch = 43
            end
        elseif dispatch < 50 then
            if dispatch < 46 then
                if dispatch < 44 then
                    dispatch = if not (#v6 > 47) then 45 else 44
                else
                    if not (dispatch < 45) then
                        return (("%s\n\n"):format("Values have same structure but are not reference-equal:"))
                            .. ("%s\n"):format((Array.join(v6, "\n")))
                    end

                    table.remove(v6)

                    dispatch = 43
                end
            elseif dispatch < 48 then
                if dispatch < 47 then
                    dispatch = if not (v1 >= 5) then 48 else 47
                else
                    v19 = ("\n%s...%s%s"):format(u30, u33, v19)
                    v20 = true
                    dispatch = 48
                end
            elseif dispatch < 49 then
                dispatch = if v17 == "" then 50 else 49
            else
                v19 = ("\n  %s%s"):format(v17, v19)
                v17 = ""
                dispatch = 50
            end
        elseif dispatch < 91 then
            if not (dispatch < 52) then
                if not (dispatch < 89) then
                    return (("%s%s\n%s\n%s...%s%s\n"):format(v8, v9, v18, u30, u33, v17))
                        .. ("%s...%s"):format(u30, u33)
                end

                v13 = v5
                local dispatchExit = nil

                for m = 1, v13 do
                    local dispatch2 = 53

                    while true do
                        if dispatch2 < 71 then
                            if dispatch2 < 62 then
                                if dispatch2 < 57 then
                                    dispatch2 = if dispatch2 < 55 then
                                        if dispatch2 < 54 then
                                            if not (v12 < m) then 66 else 54
                                        else
                                            if not (v7 > 2) then 62 else 55
                                    else
                                        if dispatch2 < 56 then
                                            if not (v7 > 3) then 61 else 56
                                        else
                                            if not (v7 > 4) then 60 else 57
                                elseif dispatch2 < 59 then
                                    if dispatch2 < 58 then
                                        dispatch2 = if v7 ~= 5 then 59 else 58
                                    else
                                        v18 = v18 .. ("\n  %s"):format(v10[m - 3])
                                        v6 = v6 + 1
                                        dispatch2 = 60
                                    end
                                elseif dispatch2 < 60 then
                                    v18 = v18 .. ("\n%s...%s"):format(u30, u33)
                                    v20 = true
                                    dispatch2 = 60
                                elseif dispatch2 < 61 then
                                    v18 = v18 .. ("\n  %s"):format(v10[m - 2])
                                    v6 = v6 + 1
                                    dispatch2 = 61
                                else
                                    v18 = v18 .. ("\n  %s"):format(v10[m - 1])
                                    v6 = v6 + 1
                                    dispatch2 = 62
                                end
                            elseif dispatch2 < 66 then
                                if dispatch2 < 64 then
                                    if dispatch2 < 63 then
                                        v7 = 0
                                        dispatch2 = if v10 ~= v22 then 64 else 63
                                    else
                                        v18 = v18 .. ("\n%s %s"):format(v11, v10[m])
                                        dispatch2 = 65
                                    end
                                elseif dispatch2 < 65 then
                                    v17 = v17 .. ("\n%s %s"):format(v11, v10[m])
                                    dispatch2 = 65
                                else
                                    v6 = v6 + 1
                                    dispatch2 = 87
                                end
                            elseif dispatch2 < 68 then
                                if dispatch2 < 67 then
                                    v14 = v23[m]
                                    v15 = v22[m]
                                    v16 = false
                                    dispatch2 = if v15 == v14 then 71 else 67
                                else
                                    v16 = not Boolean.toJSBoolean(String.endsWith(v15, ","))
                                    dispatch2 = if v16 then 71 else 68
                                end
                            elseif dispatch2 < 69 then
                                dispatch2 = if String.slice(v15, 0, -1) ~= v14 then 70 else 69
                            else
                                v16 = not (dispatch2 < 70)
                                dispatch2 = 71
                            end
                        elseif dispatch2 < 80 then
                            if not (dispatch2 < 75) then
                                dispatch2 = if dispatch2 < 77 then
                                    if dispatch2 < 76 then
                                        if not v16 then 85 else 76
                                    else
                                        if not (v7 > 2) then 84 else 77
                                else
                                    if dispatch2 < 78 then
                                        if not (v7 > 3) then 83 else 78
                                    else
                                        if dispatch2 < 79 then
                                            if not (v7 > 4) then 82 else 79
                                        else
                                            if v7 ~= 5 then 81 else 80
                            elseif dispatch2 < 73 then
                                dispatch2 = if dispatch2 < 72 then
                                    if not v16 then 75 else 72
                                else
                                    if not String.endsWith(v14, ",") then 75 else 73
                            elseif dispatch2 < 74 then
                                dispatch2 = if String.slice(v14, 0, -1) ~= v15 then 75 else 74
                            else
                                v16 = false
                                v15 = v15 .. ","
                                dispatch2 = 75
                            end
                        elseif dispatch2 < 84 then
                            if dispatch2 < 82 then
                                if dispatch2 < 81 then
                                    v18 = v18 .. ("\n  %s"):format(v22[m - 3])
                                    v6 = v6 + 1
                                else
                                    v18 = v18 .. ("\n%s...%s"):format(u30, u33)
                                    v20 = true
                                end

                                dispatch2 = 82
                            elseif dispatch2 < 83 then
                                v18 = v18 .. ("\n  %s"):format(v22[m - 2])
                                v6 = v6 + 1
                                dispatch2 = 83
                            else
                                v18 = v18 .. ("\n  %s"):format(v22[m - 1])
                                v6 = v6 + 1
                                dispatch2 = 84
                            end
                        elseif dispatch2 < 86 then
                            if dispatch2 < 85 then
                                v7 = 0
                                v18 = v18 .. ("\n%s+%s %s"):format(u31, u33, v15)
                                v17 = v17 .. ("\n%s-%s %s"):format(u32, u33, v14)
                                v6 = v6 + 2
                                dispatch2 = 87
                            else
                                v18 = v18 .. v17
                                v17 = ""
                                v7 = v7 + 1
                                dispatch2 = if not (v7 <= 2) then 87 else 86
                            end
                        elseif dispatch2 < 87 then
                            v18 = v18 .. ("\n  %s"):format(v15)
                            v6 = v6 + 1
                            dispatch2 = 87
                        else
                            if not (dispatch2 < 88) then
                                if m < v5 - 2 then
                                    return (("%s%s\n%s\n%s...%s%s\n"):format(v8, v9, v18, u30, u33, v17))
                                        .. ("%s...%s"):format(u30, u33)
                                end

                                break
                            end

                            if not (v6 > 50) then
                                break
                            else
                                dispatch2 = 88
                            end
                        end
                    end

                    if dispatchExit then
                        break
                    end
                end

                if not dispatchExit then end

                dispatch = 91
            elseif dispatch < 51 then
                v6 = 0
                v7 = 0
                v8 = u34[a3] .. ("\n%s+ actual%s %s- expected%s"):format(u31, u33, u32, u33)
                v9 = (" %s...%s Lines skipped"):format(u30, u33)
                v10 = v22
                v11 = ("%s+%s"):format(u31, u33)
                v12 = #v23
                dispatch = if not (#v22 < v5) then 52 else 51
            else
                v10 = v23
                v11 = ("%s-%s"):format(u32, u33)
                v12 = #v22
                dispatch = 52
            end
        elseif not (dispatch < 93) then
            if not (dispatch < 94) then
                return ("%s%s\n%s%s%s%s"):format(v8, v14, v18, v17, v19, v2)
            end

            v14 = ""
            dispatch = 94
        elseif dispatch < 92 then
            dispatch = if not v20 then 93 else 92
        else
            v14 = v9
            dispatch = 94
        end
    end
end

local v1 = {__index = Error}
local u41 = setmetatable(
    {},
    v1
)
u41.__index = u41

function u41.__tostring(a1) -- Line: 394
    return a1:toString()
end

function u41.new(a1)
    -- Line: 407
    -- upvalues: Error (val), u41 (val), u25 (val), u30 (ref), u31 (ref), u33 (ref), u32 (ref), Array (val)
    -- upvalues: Object (val), InstanceOf (val), createErrDiff (val), u34 (val), String (val), inspect (val)
    -- upvalues: Boolean (val)
    -- types: a1: table
    local v1, v2
    local message = a1.message
    local operator = a1.operator
    local stackStartFn = a1.stackStartFn
    local actual = a1.actual
    local expected = a1.expected

    if message == nil then
        local v3

        if u25.stderr.isTTY then
            if not u25.stderr:hasColors() then
                u30 = ""
                u31 = ""
                u33 = ""
                u32 = ""
            else
                u30 = "\027[34m"
                u31 = "\027[32m"
                u33 = "\027[39m"
                u32 = "\027[31m"
            end
        end

        if typeof(actual) == "table"
            and actual ~= nil
            and typeof(expected) == "table"
            and expected ~= nil
            and Array.indexOf(Object.keys(actual), "stack") ~= -1
            and InstanceOf(actual, Error)
            and Array.indexOf(Object.keys(expected), "stack") ~= -1
            and InstanceOf(expected, Error) then
            v3 = actual
            actual = {}

            for i, j in (Object.keys(v3)) do
                actual[j] = v3[j]
            end

            actual.message = v3.message
            v3 = expected
            expected = {}

            for k, n in (Object.keys(v3)) do
                expected[n] = v3[n]
            end

            expected.message = v3.message
        end

        if operator == "deepStrictEqual" or operator == "strictEqual" then
            v2 = Error.new(createErrDiff(actual, expected, operator))
            v1 = setmetatable(v2, u41)
        else
            local new, v4, v5

            if operator == "notDeepStrictEqual" then
                v3 = u34[operator]
                v2 = String.split(
                    inspect(
                        actual,
                        {
                            compact = false,
                            customInspect = false,
                            depth = 1000,
                            maxArrayLength = (1 / 0),
                            showHidden = false,
                            showProxy = false,
                            sorted = true,
                            getters = true,
                        }
                    ),
                    "\n"
                )

                if operator == "notStrictEqual" then
                    if typeof(actual) ~= "table" then
                        if typeof(actual) == "function" then
                            v3 = "Expected \"actual\" not to be reference-equal to \"expected\":"
                        end
                    elseif actual ~= nil or typeof(actual) == "function" then
                        v3 = "Expected \"actual\" not to be reference-equal to \"expected\":"
                    end
                end

                if #v2 > 50 then
                    v2[47] = (("%s...%s"):format(u30, u33))

                    while #v2 > 47 do
                        table.remove(v2)
                    end
                end

                if #v2 ~= 1 then
                    v4 = Error.new(("%s\n\n%s\n"):format(v3, (Array.join(v2, "\n"))))
                else
                    new = Error.new
                    v5 = v2[1]
                    v4 = new(("%s%s%s"):format(v3, if not (5 < (string.len(v2[1]))) then " " else "\n\n", v5))
                end

                v1 = setmetatable(v4, u41)
            elseif operator ~= "notStrictEqual" then
                local v6
                v3 = inspect(
                    actual,
                    {
                        compact = false,
                        customInspect = false,
                        depth = 1000,
                        maxArrayLength = (1 / 0),
                        showHidden = false,
                        showProxy = false,
                        sorted = true,
                        getters = true,
                    }
                )
                v2 = inspect(
                    expected,
                    {
                        compact = false,
                        customInspect = false,
                        depth = 1000,
                        maxArrayLength = (1 / 0),
                        showHidden = false,
                        showProxy = false,
                        sorted = true,
                        getters = true,
                    }
                )
                local v7 = u34[tostring(operator)]

                if operator ~= "notDeepEqual" or v3 ~= v2 then
                    if 512 < (string.len(v3)) then
                        v3 = ("%s..."):format((String.slice(v3, 0, 509)))
                    end

                    if 512 < (string.len(v2)) then
                        v2 = ("%s..."):format((String.slice(v2, 0, 509)))
                    end

                    if operator ~= "deepEqual" then
                        v4 = u34[("%sUnequal"):format((tostring(operator)))]

                        if not Boolean.toJSBoolean(v4) then
                            v2 = (" %s %s"):format(tostring(operator), v2)
                        else
                            v3 = ("%s\n\n%s\n\nshould not loosely deep-equal\n\n"):format(v4, v3)
                        end
                    else
                        v3 = ("%s\n\n%s\n\nshould loosely deep-equal\n\n"):format(v7, v3)
                    end

                    v6 = Error.new(("%s%s"):format(v3, v2))
                else
                    v3 = ("%s\n\n%s"):format(v7, v3)

                    if 1024 < (string.len(v3)) then
                        v3 = ("%s..."):format((String.slice(v3, 0, 1021)))
                    end

                    v6 = Error.new(v3)
                end

                v1 = setmetatable(v6, u41)
            else
                v3 = u34[operator]
                v2 = String.split(
                    inspect(
                        actual,
                        {
                            compact = false,
                            customInspect = false,
                            depth = 1000,
                            maxArrayLength = (1 / 0),
                            showHidden = false,
                            showProxy = false,
                            sorted = true,
                            getters = true,
                        }
                    ),
                    "\n"
                )

                if operator == "notStrictEqual" then
                    if typeof(actual) ~= "table" then
                        if typeof(actual) == "function" then
                            v3 = "Expected \"actual\" not to be reference-equal to \"expected\":"
                        end
                    elseif actual ~= nil or typeof(actual) == "function" then
                        v3 = "Expected \"actual\" not to be reference-equal to \"expected\":"
                    end
                end

                if #v2 > 50 then
                    v2[47] = (("%s...%s"):format(u30, u33))

                    while #v2 > 47 do
                        table.remove(v2)
                    end
                end

                if #v2 ~= 1 then
                    v4 = Error.new(("%s\n\n%s\n"):format(v3, (Array.join(v2, "\n"))))
                else
                    new = Error.new
                    v5 = v2[1]
                    v4 = new(("%s%s%s"):format(v3, if not (5 < (string.len(v2[1]))) then " " else "\n\n", v5))
                end

                v1 = setmetatable(v4, u41)
            end
        end
    else
        v2 = Error.new((tostring(message)))
        v1 = setmetatable(v2, u41)
    end

    v1.generatedMessage = not Boolean.toJSBoolean(message)
    v1.name = "AssertionError [ERR_ASSERTION]"
    v1.code = "ERR_ASSERTION"
    v1.actual = actual
    v1.expected = expected
    v1.operator = operator

    ErrorCaptureStackTrace(v1, stackStartFn or u41.new)

    v1.name = "AssertionError"

    return v1
end

function u41:toString() -- Line: 576
    return ("%s [%s]: %s"):format(self.name, self.code, self.message)
end

u41.name = "AssertionError"

return {AssertionError = u41}