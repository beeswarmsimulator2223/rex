-- Script path: game:GetService("CorePackages").Packages._Index.RobloxRequests.RobloxRequests.src.cookies
-- Decompile time: 5.63 ms

local Parent = script.Parent.Parent
local lib = Parent.lib
local src = Parent.src
local json = require(src.json)
local url = require(lib.url)

local function maybe_number(a1) -- Line: 12
    return tonumber(a1) or a1
end

local function trim(a1) -- Line: 20
    local v1 = a1 or ""

    while v1:sub(1, 1) == " " do
        v1 = v1:sub(2)
    end

    while v1:sub(-1, -1) == " " do
        v1 = v1:sub(1, -2)
    end

    return v1
end

local u13 = {}
u13.__index = u13

function u13.new(a1, a2, a3) -- Line: 38; upvalues: u13 (val)
    local v1 = setmetatable(
        {},
        u13
    )
    local v2 = a3 or {}
    v1.name = a1
    v1.value = a2
    v1.domain = v2.domain or ""
    v1.path = v2.path or ""

    return v1
end

function u13.fromSet(a1) -- Line: 52; upvalues: trim (val), u13 (val)
    local v1, v2
    local v3 = {}
    local v4 = a1:split(";")
    local v5 = v4[1]:split("=")
    local v6 = trim(v5[1])
    local v7 = trim(v5[2])
    local v8 = #v4

    for i = 2, v8 do
        v2 = v4[i]:split("=")
        v1 = trim(v2[1]):lower()
        v3[v1] = (trim(v2[2]))
    end

    return u13.new(v6, v7, v3)
end

function u13.matches(a1, a2) -- Line: 72; upvalues: url (val)
    if not a1.domain then
        return true
    end

    local v1 = url.parse(a2)

    if a1.domain:sub(1, 1) ~= "." then
        if v1.host ~= a1.domain then
            return false
        end

        if a1.path and not v1.path:sub(1, #a1.path) == a1.path then
            return false
        end

        return true
    end

    if (v1.host:sub(-#a1.domain, -1)) ~= a1.domain
        and v1.host ~= a1.domain:sub(2) then
        return false
    end

    if a1.path and not v1.path:sub(1, #a1.path) == a1.path then
        return false
    end

    return true
end

local u17 = {}
u17.__index = u17

function u17.new() -- Line: 104; upvalues: u17 (val)
    local v1 = setmetatable(
        {},
        u17
    )
    v1.__cookiejar = true
    v1.cookies = {}

    return v1
end

function u17.insert(a1, a2, a3, a4) -- Line: 114; upvalues: u13 (val)
    a1.cookies[a2] = (u13.new(a2, a3, a4))
    return a1
end

function u17.SetCookie(a1, a2) -- Line: 122; upvalues: u13 (val)
    local v1 = u13.fromSet(a2)
    a1.cookies[v1.name] = v1
end

function u17.delete(a1, a2) -- Line: 130
    a1.cookies[a2] = nil
end

function u17.string(a1, a2) -- Line: 134
    local v1 = ""

    for k, v in pairs(a1.cookies) do
        if v1 then
            v1 = v1 .. "; "
        end

        v1 = v1 .. ("%s=%s"):format(v.name, v.value)
    end

    return v1
end

function u17.__tostring(a1) -- Line: 149; upvalues: json (val)
    return json.enc(a1.domains)
end

return u17