-- Script path: game:GetService("CorePackages").Packages._Index.GenericPagination.GenericPagination.inspect
-- Decompile time: 14.87 ms

local countTableAppearances, processRecursive, v1
local u73 = {
    _VERSION = "inspect.lua 3.1.0",
    _URL = "http://github.com/kikito/inspect.lua",
    _DESCRIPTION = "human-readable representations of tables",
    _LICENSE = "\t  MIT LICENSE\n\n\t  Copyright (c) 2013 Enrique García Cota\n\n\t  Permission is hereby granted, free of charge, to any person obtaining a\n\t  copy of this software and associated documentation files (the\n\t  \"Software\"), to deal in the Software without restriction, including\n\t  without limitation the rights to use, copy, modify, merge, publish,\n\t  distribute, sublicense, and/or sell copies of the Software, and to\n\t  permit persons to whom the Software is furnished to do so, subject to\n\t  the following conditions:\n\n\t  The above copyright notice and this permission notice shall be included\n\t  in all copies or substantial portions of the Software.\n\n\t  THE SOFTWARE IS PROVIDED \"AS IS\", WITHOUT WARRANTY OF ANY KIND, EXPRESS\n\t  OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF\n\t  MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT.\n\t  IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY\n\t  CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT,\n\t  TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE\n\t  SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.\n\t",
}
local _tostring = tostring
local v2 = {
    __tostring = function() -- Line: 34
        return "inspect.KEY"
    end,
}
u73.KEY = setmetatable(
    {},
    v2
)
v2 = {
    __tostring = function() -- Line: 39
        return "inspect.METATABLE"
    end,
}
u73.METATABLE = setmetatable(
    {},
    v2
)

local function rawpairs(a1) -- Line: 44
    return next, a1, nil
end

local function smartQuote(a1) -- Line: 50
    if a1:match("\"") and not a1:match("'") then
        return "'" .. a1 .. "'"
    end

    return "\"" .. (a1:gsub("\"", "\\\"")) .. "\""
end

local u49 = {
    ["\007"] = "\\a",
    ["\008"] = "\\b",
    ["\012"] = "\\f",
    ["\n"] = "\\n",
    ["\r"] = "\\r",
    ["\t"] = "\\t",
    ["\011"] = "\\v",
}
local u50 = {}

for i = 0, 31 do
    v1 = string.char(i)

    if not u49[v1] then
        u49[v1] = "\\" .. i
        u50[v1] = (string.format("\\%03d", i))
    end
end

local function escape(a1) -- Line: 76; upvalues: u50 (val), u49 (val)
    return (((a1:gsub("\\", "\\\\")):gsub("(%c)%f[0-9]", u50)):gsub("%c", u49))
end

local function isIdentifier(a1) -- Line: 80
    local v1 = false

    if type(a1) == "string" then
        v1 = a1:match("^[_%a][_%a%d]*$")
    end

    return v1
end

local function isSequenceKey(a1, a2) -- Line: 84
    local v1 = false

    if type(a1) == "number" then
        v1 = false

        if a1 >= 1 then
            v1 = false

            if a1 <= a2 then
                v1 = math.floor(a1) == a1
            end
        end
    end

    return v1
end

local u56 = {
    number = 1,
    boolean = 2,
    string = 3,
    table = 4,
    ["function"] = 5,
    userdata = 6,
    thread = 7,
}

local function sortKeys(a1, a2) -- Line: 98; upvalues: u56 (val)
    local v1, v2
    local v3 = type(a1)
    local v4 = type(a2)

    if v3 ~= v4 then
        v1 = u56[v3]
        v2 = u56[v4]

        if v1 and v2 then
            return u56[v3] < u56[v4]
        end

        if v1 then
            return true
        end

        if v2 then
            return false
        end

        return v3 < v4
    end

    if v3 ~= "string" and v3 ~= "number" then
        v1 = u56[v3]
        v2 = u56[v4]

        if v1 and v2 then
            return u56[v3] < u56[v4]
        end

        if v1 then
            return true
        end

        if v2 then
            return false
        end

        return v3 < v4
    end

    return a1 < a2
end

local function getSequenceLength(a1) -- Line: 122
    local v1 = 1
    local v2 = rawget(a1, v1)

    while v2 ~= nil do
        v1 = v1 + 1
        v2 = rawget(a1, v1)
    end

    return v1 - 1
end

local function getNonSequentialKeys(a1) -- Line: 132; upvalues: sortKeys (val)
    local v1
    local v2 = {}
    local v3 = 0
    local v4 = 1
    local v5 = rawget(a1, v4)

    while v5 ~= nil do
        v4 = v4 + 1
        v5 = rawget(a1, v4)
    end

    local v6 = v4 - 1
    local _next = next
    local v7 = nil

    for i, j in _next, a1, v7 do
        v1 = false

        if type(i) == "number" then
            v1 = false

            if i >= 1 then
                v1 = false

                if i <= v6 then
                    v1 = math.floor(i) == i
                end
            end
        end

        if not v1 then
            v3 = v3 + 1
            v2[v3] = i
        end
    end

    table.sort(v2, sortKeys)

    return v2, v3, v6
end

function countTableAppearances(a1, a2) -- Line: 145; upvalues: countTableAppearances (val)
    local v1 = a2 or {}

    if type(a1) == "table" then
        if not v1[a1] then
            v1[a1] = 1

            for i, j in next, a1 do
                countTableAppearances(i, v1)
                countTableAppearances(j, v1)
            end

            countTableAppearances(getmetatable(a1), v1)

            return v1
        end

        v1[a1] = v1[a1] + 1
    end

    return v1
end

local function v3(a1) -- Line: 164
    local v1 = {}
    local v2 = #a1

    for i = 1, v2 do
        v1[i] = a1[i]
    end

    return v1, v2
end

local function makePath(a1, ...) -- Line: 172
    local v1 = {...}
    local v2 = {}
    local v3 = #a1

    for i = 1, v3 do
        v2[i] = a1[i]
    end

    local v4 = v2
    v2 = #v1

    for j = 1, v2 do
        v4[v3 + j] = v1[j]
    end

    return v4
end

function processRecursive(a1, a2, a3, a4) -- Line: 181; upvalues: processRecursive (val), makePath (val), u73 (val)
    if a2 == nil then
        return nil
    end

    if a4[a2] then
        return a4[a2]
    end

    local v1 = a1(a2, a3)

    if type(v1) == "table" then
        local v2, v3
        local v4 = {}
        a4[a2] = v4

        for i, j in next, v1 do
            v2 = makePath(a3, i, u73.KEY)
            v3 = processRecursive(a1, i, v2, a4)

            if v3 ~= nil then
                v2 = makePath(a3, v3)
                v4[v3] = (processRecursive(a1, j, v2, a4))
            end
        end

        local v5 = processRecursive(a1, getmetatable(v1), makePath(a3, u73.METATABLE), a4)

        if type(v5) ~= "table" then
            v5 = nil
        end

        setmetatable(v4, v5)

        v1 = v4
    end

    return v1
end

local v4 = {}
local u75 = {__index = v4}

function v4:puts(...) -- Line: 217
    local v1 = {...}
    local buffer = self.buffer
    local v2 = #buffer
    local v3 = #v1

    for i = 1, v3 do
        v2 = v2 + 1
        buffer[v2] = v1[i]
    end
end

function v4:down(a2) -- Line: 227
    self.level = self.level + 1
    a2()

    self.level = self.level - 1
end

function v4:tabify() -- Line: 233
    self:puts(self.newline, (string.rep(self.indent, self.level)))
end

function v4:alreadyVisited(a2) -- Line: 237
    return self.ids[a2] ~= nil
end

function v4:getId(a2) -- Line: 241; upvalues: _tostring (val)
    local v1 = self.ids[a2]

    if not v1 then
        local v2 = type(a2)
        v1 = (self.maxIds[v2] or 0) + 1
        self.maxIds[v2] = v1
        self.ids[a2] = v1
    end

    return (_tostring(v1))
end

function v4:putKey(a2) -- Line: 252
    local v1 = false

    if type(a2) == "string" then
        v1 = a2:match("^[_%a][_%a%d]*$")
    end

    if v1 then
        return self:puts(a2)
    end

    self:puts("[")
    self:putValue(a2)
    self:puts("]")
end

function v4:putTable(a2) -- Line: 261; upvalues: u73 (val), _tostring (val), getNonSequentialKeys (val)
    if a2 ~= u73.KEY and a2 ~= u73.METATABLE then
        if self:alreadyVisited(a2) then
            self:puts("<table ", self:getId(a2), ">")
            return
        end

        if self.depth <= self.level then
            self:puts("{...}")
            return
        end

        if 1 < self.tableAppearances[a2] then
            self:puts("<", self:getId(a2), ">")
        end

        local u40, u41, u42 = getNonSequentialKeys(a2)
        local u45 = getmetatable(a2)

        self:puts("{")

        self:down(function() -- Line: 277; upvalues: u42 (val), self (val), a2 (val), u41 (val), u40 (val), u45 (val)
            local v1
            local v2 = 0

            for i = 1, u42 do
                if v2 > 0 then
                    self:puts(",")
                end

                self:puts(" ")
                self:putValue(a2[i])

                v2 = v2 + 1
            end

            for j = 1, u41 do
                v1 = u40[j]

                if v2 > 0 then
                    self:puts(",")
                end

                self:tabify()
                self:putKey(v1)
                self:puts(" = ")
                self:putValue(a2[v1])

                v2 = v2 + 1
            end

            if type(u45) == "table" then
                if v2 > 0 then
                    self:puts(",")
                end

                self:tabify()
                self:puts("<metatable> = ")
                self:putValue(u45)
            end
        end)

        if u41 > 0 or type(u45) == "table" then
            self:tabify()
        elseif u42 > 0 then
            self:puts(" ")
        end

        self:puts("}")

        return
    end

    self:puts((_tostring(a2)))
end

function v4:putValue(a2) -- Line: 320; upvalues: u50 (val), u49 (val), _tostring (val)
    local v1 = type(a2)

    if v1 == "string" then
        local v2 = ((a2:gsub("\\", "\\\\")):gsub("(%c)%f[0-9]", u50)):gsub("%c", u49)
        self:puts(if not v2:match("\"") or v2:match("'") then "\"" .. (v2:gsub("\"", "\\\"")) .. "\"" else "'" .. v2 .. "'")

        return
    end

    if v1 ~= "number" and v1 ~= "boolean" and v1 ~= "nil" and v1 ~= "cdata" and v1 ~= "ctype" then
        if v1 == "table" then
            self:putTable(a2)
            return
        end

        self:puts("<", v1, " ", self:getId(a2), ">")

        return
    end

    self:puts((_tostring(a2)))
end

function u73.inspect(a1, a2) -- Line: 336; upvalues: processRecursive (val), countTableAppearances (val), u75 (val)
    local v1 = a2 or {}
    local v2 = v1.depth or (1 / 0)
    local v3 = v1.newline or "\n"
    local v4 = v1.indent or "  "
    local process = v1.process
    local v5 = if not process then a1 else processRecursive(
        process,
        a1,
        {},
        {}
    )
    local v6 = {
        level = 0,
        depth = v2,
        buffer = {},
        ids = {},
        maxIds = {},
        newline = v3,
        indent = v4,
        tableAppearances = countTableAppearances(v5),
    }
    local v7 = setmetatable(v6, u75)

    v7:putValue(v5)

    return table.concat(v7.buffer)
end

local v5 = {
    __call = function(a1, ...) -- Line: 365; upvalues: u73 (val)
        return u73.inspect(...)
    end,
}

setmetatable(u73, v5)

return u73