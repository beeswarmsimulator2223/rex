-- Script path: game:GetService("CorePackages").Packages._Index.Dash.Dash.pretty
-- Decompile time: 13.96 ms

local prettyLines
local Parent = script.Parent

require(Parent.Types)

local append = require(Parent.append)
local assign = require(Parent.assign)
local cycles = require(Parent.cycles)
local includes = require(Parent.includes)
local join = require(Parent.join)
local map = require(Parent.map)
local keys = require(Parent.keys)
local slice = require(Parent.slice)
local concat = table.concat
local insert = table.insert
local sort = table.sort

local function indentLines(a1, a2) -- Line: 38; upvalues: map (val); types: a1: table, a2: string
    return map(
        a1,
        function(a1) -- Line: 39; upvalues: a2 (val); types: a1: string
            return a2 .. a1
        end
    )
end

local function sortObjectKeys(a1) -- Line: 44; upvalues: keys (val), sort (val)
    local v1 = keys(a1)
    sort(
        v1,
        function(a1, a2) -- Line: 46
            if type(a1) == "number" and type(a2) == "number" then
                return a1 < a2
            end

            return (tostring(a1)) < tostring(a2)
        end
    )

    return v1
end

local function constructValueOptions(a1, a2) -- Line: 56; upvalues: assign (val), cycles (val); types: a1: table
    local v1 = {depth = a1.depth and a1.depth - 1 or nil}
    local cycles_2 = a1.cycles

    if not cycles_2 then
        local depth = a1.depth
        local v2 = {nextRef = 0, visited = {}, refs = {}, depth = a1.depth}
        local omit = a1.omit or {}
        v2.omit = omit
        cycles_2 = cycles(a2, depth, v2)
    end

    v1.cycles = cycles_2

    return (assign(
        {indent = "\t", depth = 2, visited = {}},
        a1,
        v1
    ))
end

local function insertClosedBracket(a1, a2, a3)
    -- Line: 78
    -- upvalues: insert (val)
    -- types: a1: table, a2: boolean, a3: boolean
    local v1

    if not a2 then
        v1 = #a1
        a1[v1] = (("%s}"):format(a1[#a1]))

        return
    end

    if not a3 then
        insert(a1, "}")
        return
    end

    v1 = #a1
    a1[v1] = a1[#a1] .. "}"
end

local u36 = nil

function prettyLines(a1, a2)
    -- Line: 93
    -- upvalues: constructValueOptions (val), join (val), keys (val), sort (val), includes (val), append (val)
    -- upvalues: indentLines (val), prettyLines (val), map (val), slice (val), u36 (ref), insert (val)
    -- types: a2: table?
    local v1, v2, v3, v4, v5, v6, v7, v8, v9
    local v10 = a2 or {}

    if type(a1) ~= "table" then
        if type(a1) == "string" and v10 and not v10.noQuotes then
            return {("\"%s\""):format(a1)}
        end

        return {(tostring(a1))}
    end

    local v11 = constructValueOptions(v10, a1)

    if v11.depth == -1 then
        return {"..."}
    end

    if v11.visited[a1] then
        return {"&" .. v11.cycles.refs[a1]}
    end

    v11.visited[a1] = true
    local multiline = v11.multiline
    local v12 = if not multiline then ", " else ","
    local v13 = v11.cycles.refs[a1]
    local v14 = {(v13 and ("<%s>"):format(v13) or "") .. "{"}
    local v15 = join(
        v11,
        {noQuotes = true, multiline = false}
    )
    local v16 = 0
    local v17 = true
    local v18 = keys(a1)

    sort(
        v18,
        function(a1, a2) -- Line: 46
            if type(a1) == "number" and type(a2) == "number" then
                return a1 < a2
            end

            return (tostring(a1)) < tostring(a2)
        end
    )

    if #a1 > 0 and v11.arrayLength then
        v14[1] = (("#%d %s"):format(#a1, v14[1]))
    end

    for i, v in ipairs(v18) do
        if type(v) == "number" and v == v16 + 1 then
            v16 = v
        end

        if not v11.omit or not includes(v11.omit, v) then
            v2 = v19[v]
            v3 = false

            if type(v) == "number" then
                v3 = false

                if v >= 1 then
                    v3 = v <= v16
                end
            end

            if not v17 then
                v4 = #v14
                v14[v4] = v14[#v14] .. v12
            else
                v17 = false
            end

            if not multiline then
                if not v3 then
                    v4 = #v14
                    v14[v4] = v14[#v14] .. (u36(v, v15)) .. " = " .. u36(v2, v11)
                else
                    v4 = #v14
                    v14[v4] = v14[#v14] .. u36(v2, v11)
                end
            elseif not v3 then
                v4 = prettyLines(v, v15)
                local indent = v11.indent
                v5 = map(
                    v4,
                    function(a1) -- Line: 39; upvalues: indent (val); types: a1: string
                        return indent .. a1
                    end
                )
                v6 = prettyLines(v2, v11)
                v7 = slice(v6, 2)
                local indent_2 = v11.indent
                v8 = map(
                    v7,
                    function(a1) -- Line: 39; upvalues: indent_2 (val); types: a1: string
                        return indent_2 .. a1
                    end
                )
                v9 = #v5
                v5[v9] = (("%s = %s"):format(v5[#v5], v6[1]))

                append(v14, v5)
                append(v14, v8)
            else
                append(v14, indentLines(prettyLines(v2, v11), v11.indent))
            end
        end
    end

    if not multiline then
        v1 = #v14
        v14[v1] = (("%s}"):format(v14[#v14]))

        return v14
    end

    if not v17 then
        insert(v14, "}")
        return v14
    end

    v1 = #v14
    v14[v1] = v14[#v14] .. "}"

    return v14
end

function u36(a1, a2) -- Line: 199; upvalues: concat (val), prettyLines (val); types: a2: table?
    return concat(prettyLines(a1, a2), "\n")
end

return u36