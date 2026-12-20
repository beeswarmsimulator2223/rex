-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.util.LinkScanner
-- Decompile time: 5.83 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.parser.beta.Scanner)

local byte = string.byte
local u11 = {}

for i = 1, 32 do
    u11[(byte("!\"#$%&'()*+,-./:;<=>?@[\\]^_`{|}~", i))] = true
end

local function isEscapable(a1) -- Line: 31; upvalues: u11 (val); types: a1: number
    return u11[a1] == true
end

local u31 = {}

function u31.scanLinkLabelContent(a1) -- Line: 40; upvalues: u11 (val)
    local v1

    while a1:hasNext() do
        v1 = a1:peek()

        if v1 ~= 92 then
            if v1 == 93 then
                return true
            end

            if v1 == 91 then
                return false
            end

            a1:next()
        else
            a1:next()

            if u11[a1:peek()] == true then
                a1:next()
            end
        end
    end

    return true
end

local function scanLinkDestinationWithBalancedParens(a1) -- Line: 64; upvalues: u11 (val)
    local v1
    local v2 = 0
    local v3 = true
    local v4 = a1

    while v4:hasNext() do
        v1 = v4:peek()

        if v1 == 32 then
            return not v3
        end

        if v1 == 92 then
            v4:next()

            if u11[v4:peek()] == true then
                v4:next()
            end

            v3 = false
        elseif v1 == 40 then
            v2 = v2 + 1

            if v2 > 32 then
                return false
            end

            v4:next()

            v3 = false
        elseif v1 ~= 41 then
            if not (v1 < 32) and v1 ~= 127 then
                v4:next()

                v3 = false
                continue
            end

            return not v3
        else
            if v2 == 0 then
                return true
            end

            v2 = v2 - 1
            v4:next()

            v3 = false
        end
    end

    return true
end

function u31.scanLinkDestination(a1) -- Line: 105; upvalues: u11 (val), scanLinkDestinationWithBalancedParens (val)
    local v1

    if not a1:hasNext() then
        return false
    end

    if not a1:nextChar(60) then
        return (scanLinkDestinationWithBalancedParens(a1))
    end

    local v2 = a1

    while v2:hasNext() do
        v1 = v2:peek()

        if v1 ~= 92 then
            if v1 ~= 10 and v1 ~= 60 then
                if v1 ~= 62 then
                    v2:next()
                    continue
                end

                v2:next()

                return true
            end

            return false
        else
            v2:next()

            if u11[v2:peek()] == true then
                v2:next()
            end
        end
    end

    return false
end

function u31.scanLinkTitle(a1) -- Line: 133; upvalues: u31 (val)
    if not a1:hasNext() then
        return false
    end

    local v1 = a1:peek()

    if v1 == 34 then
        a1:next()

        if not u31.scanLinkTitleContent(a1, 34) or not a1:hasNext() then
            return false
        end

        a1:next()

        return true
    end

    if v1 == 39 then
        a1:next()

        if not u31.scanLinkTitleContent(a1, 39) or not a1:hasNext() then
            return false
        end

        a1:next()

        return true
    end

    if v1 ~= 40 then
        return false
    end

    a1:next()

    if not u31.scanLinkTitleContent(a1, 41) or not a1:hasNext() then
        return false
    end

    a1:next()

    return true
end

function u31.scanLinkTitleContent(a1, a2) -- Line: 161; upvalues: u11 (val); types: a2: number
    local v1

    while a1:hasNext() do
        v1 = a1:peek()

        if v1 ~= 92 then
            if v1 == a2 then
                return true
            end

            if a2 == 41 and v1 == 40 then
                return false
            end

            a1:next()
        else
            a1:next()

            if u11[a1:peek()] == true then
                a1:next()
            end
        end
    end

    return true
end

return u31