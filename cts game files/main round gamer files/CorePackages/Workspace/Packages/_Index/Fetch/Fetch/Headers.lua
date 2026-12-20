-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.Fetch.Fetch.Headers
-- Decompile time: 1.93 ms

local Parent_2 = script.Parent.Parent
local Array = (require(Parent_2.LuauPolyfill)).Array
local u7 = {}
u7.__index = u7

function u7.new(a1) -- Line: 36; upvalues: Array (val), u7 (val)
    local v1
    local v2 = {}

    if not Array.isArray(a1) then
        v1 = a1 or {}
    else
        v1 = {}

        for i, j in a1 do
            v1[j[1]] = j[2]
        end
    end

    v2.headerList = v1
    v2.guard = "none"

    setmetatable(v2, u7)

    return v2
end

function u7.append(a1, a2, a3) -- Line: 56; types: a1: table, a2: string, a3: string
    if a1.guard == "immutable" then
        error("TypeError: tried to append header to immutable Headers object")
    end

    a1.headerList[a2] = a3
end

function u7.delete(a1, a2) -- Line: 64; types: a1: table, a2: string
    if a1.guard == "immutable" then
        error("TypeError: tried to delete key on immutable Headers object")
    end

    if not a1:has(a2) then
        return
    end

    a1.headerList[a2] = nil
end

function u7.get(a1, a2) -- Line: 76; types: a1: table, a2: string
    return a1.headerList[a2]
end

function u7:has(a2) -- Line: 80; types: self: table, a2: string
    return self.headerList[a2] ~= nil
end

function u7.set(a1, a2, a3) -- Line: 84; types: a1: table, a2: string, a3: string
    if a1.guard == "immutable" then
        error("TypeError: tried to set key on immutable Headers object")
    end

    a1.headerList[a2] = a3
end

function u7.__iter(a1) -- Line: 91
    return next, a1.headerList
end

return {Headers = u7}