-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.renderer.html.DefaultUrlSanitizer
-- Decompile time: 2.60 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.renderer.html.UrlSanitizer)

local byte = string.byte
local gsub = string.gsub
local lower = string.lower
local sub = string.sub
local u14 = {}
u14.__index = u14

function u14.new() -- Line: 39; upvalues: u14 (val)
    return u14.newCollection({"http", "https", "mailto", "data"})
end

function u14.newCollection(a1) -- Line: 44; upvalues: u14 (val); types: a1: table
    local v1 = {}

    for i, v in ipairs(a1) do
        v1[v] = true
    end

    return (setmetatable(
        {_protocols = v1},
        u14
    ))
end

function u14:sanitizeLinkUrl(a2)
    -- Line: 53
    -- upvalues: byte (val), gsub (val), lower (val), sub (val)
    -- types: a2: string
    local v1
    local v2 = self:stripHtmlSpaces(a2)
    local v3 = #v2 - 1

    for i = 0, v3 do
        v1 = byte(v2, i + 1)

        if v1 == 47 or v1 == 35 then
            break
        end

        if v1 == 63 then
            return v2
        end

        if v1 == 58 then
            if self._protocols[(gsub(lower((sub(v2, 1, i))), "K", "k"))] then
                break
            end

            return ""
        end
    end

    return v2
end

function u14.sanitizeImageUrl(a1, a2) -- Line: 78; types: a2: string
    return a1:sanitizeLinkUrl(a2)
end

function u14:stripHtmlSpaces(a2) -- Line: 84; upvalues: byte (val), sub (val); types: a2: string
    local v1 = 0
    local v2 = #a2

    while v1 < v2 do
        if not self:isHtmlSpace((byte(a2, v2 - 1 + 1))) then
            break
        end

        v2 = v2 - 1
    end

    while v1 < v2 do
        if not self:isHtmlSpace((byte(a2, v1 + 1))) then
            break
        end

        v1 = v1 + 1
    end

    if v1 == 0 and v2 == #a2 then
        return a2
    end

    return (sub(a2, v1 + 1, v2))
end

function u14.isHtmlSpace(a1, a2) -- Line: 104; types: a2: number
    local v1 = true

    if a2 ~= 32 then
        v1 = true

        if a2 ~= 9 then
            v1 = true

            if a2 ~= 10 then
                v1 = true

                if a2 ~= 12 then
                    v1 = a2 == 13
                end
            end
        end
    end

    return v1
end

return u14