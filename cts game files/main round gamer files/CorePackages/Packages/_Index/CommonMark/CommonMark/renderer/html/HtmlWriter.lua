-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.renderer.html.HtmlWriter
-- Decompile time: 1.69 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
local Escaping = require(CommonMark.internal.util.Escaping)

require(CommonMark.internal.port.LinkedHashMap)

local byte = string.byte
local u16 = {}
u16.__index = u16

function u16.new(a1) -- Line: 34; upvalues: u16 (val); types: a1: table
    return (setmetatable(
        {_lastChar = 0, _buffer = a1, _n = #a1},
        u16
    ))
end

function u16.raw(a1, a2) -- Line: 38; types: a2: string
    a1:append(a2)
end

function u16.text(a1, a2) -- Line: 42; upvalues: Escaping (val); types: a2: string
    a1:append((Escaping.escapeHtml(a2)))
end

function u16.tag(a1, a2, a3, a4) -- Line: 49; upvalues: Escaping (val); types: a2: string, a4: boolean?
    a1:append("<")
    a1:append(a2)

    if a3 ~= nil and not a3:isEmpty() then
        for i, j in a3:entrySet() do
            a1:append(" ")
            a1:append((Escaping.escapeHtml(i)))

            if j ~= nil then
                a1:append("=\"")
                a1:append((Escaping.escapeHtml(j)))
                a1:append("\"")
            end
        end
    end

    if a4 then
        a1:append(" /")
    end

    a1:append(">")
end

function u16.line(a1) -- Line: 70
    if a1._lastChar ~= 0 and a1._lastChar ~= 10 then
        a1:append("\n")
    end
end

function u16:append(a2) -- Line: 79; upvalues: byte (val); types: a2: string
    self._n = self._n + 1
    self._buffer[self._n] = a2
    local v1 = #a2

    if v1 ~= 0 then
        self._lastChar = byte(a2, v1)
    end
end

return u16