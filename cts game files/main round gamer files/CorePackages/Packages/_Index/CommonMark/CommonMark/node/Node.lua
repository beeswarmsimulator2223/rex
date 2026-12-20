-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.node.Node
-- Decompile time: 4.20 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.node.SourceSpan)

local u9 = {}
u9.__index = u9
local u12 = table.freeze({})

function u9.new(a1, a2) -- Line: 52; upvalues: u9 (val); types: a1: string, a2: boolean
    return (setmetatable(
        {kind = a1, isBlock = a2},
        u9
    ))
end

function u9.accept(a1, a2) -- Line: 69
    local visitCustomBlock = a2["visit" .. a1.kind]

    if visitCustomBlock == nil then
        visitCustomBlock = if not a1.isBlock then a2.visitCustomNode else a2.visitCustomBlock
    end

    visitCustomBlock(a2, a1)
end

function u9.getNext(a1) -- Line: 77
    return a1._next
end

function u9.getPrevious(a1) -- Line: 81
    return a1._prev
end

function u9.getFirstChild(a1) -- Line: 85
    return a1._firstChild
end

function u9.getLastChild(a1) -- Line: 89
    return a1._lastChild
end

function u9.getParent(a1) -- Line: 93
    return a1._parent
end

function u9:setParent(a2) -- Line: 98
    if self.isBlock and not a2.isBlock then
        error("Parent of block must also be block (can not be inline)")
    end

    self._parent = a2
end

function u9.appendChild(a1, a2) -- Line: 105
    a2:unlink()
    a2:setParent(a1)

    if a1._lastChild == nil then
        a1._firstChild = a2
    else
        a1._lastChild._next = a2
        a2._prev = a1._lastChild
    end

    a1._lastChild = a2
end

function u9.prependChild(a1, a2) -- Line: 117
    a2:unlink()
    a2:setParent(a1)

    if a1._firstChild == nil then
        a1._firstChild = a2
        a1._lastChild = a2

        return
    end

    a1._firstChild._prev = a2
    a2._next = a1._firstChild
    a1._firstChild = a2
end

function u9:unlink() -- Line: 130
    if self._prev ~= nil then
        self._prev._next = self._next
    elseif self._parent ~= nil then
        self._parent._firstChild = self._next
    end

    if self._next ~= nil then
        self._next._prev = self._prev
    elseif self._parent ~= nil then
        self._parent._lastChild = self._prev
    end

    self._parent = nil
    self._next = nil
    self._prev = nil
end

function u9.insertAfter(a1, a2) -- Line: 146
    a2:unlink()

    a2._next = a1._next

    if a2._next ~= nil then
        a2._next._prev = a2
    end

    a2._prev = a1
    a1._next = a2
    a2._parent = a1._parent

    if a2._next == nil then
        a2._parent._lastChild = a2
    end
end

function u9.insertBefore(a1, a2) -- Line: 161
    a2:unlink()

    a2._prev = a1._prev

    if a2._prev ~= nil then
        a2._prev._next = a2
    end

    a2._next = a1
    a1._prev = a2
    a2._parent = a1._parent

    if a2._prev == nil then
        a2._parent._firstChild = a2
    end
end

function u9.getSourceSpans(a1) -- Line: 178; upvalues: u12 (val)
    if a1._sourceSpans ~= nil then
        return a1._sourceSpans
    end

    return u12
end

function u9.setSourceSpans(a1, a2) -- Line: 182; types: a2: table
    if #a2 == 0 then
        a1._sourceSpans = nil
        return
    end

    a1._sourceSpans = table.clone(a2)
end

function u9.addSourceSpan(a1, a2) -- Line: 190
    if a1._sourceSpans == nil then
        a1._sourceSpans = {}
    end

    table.insert(a1._sourceSpans, a2)
end

function u9.toString(a1) -- Line: 197
    return (("%*{%*}"):format(a1.kind, (a1:toStringAttributes())))
end

u9.toStringAttributesByKind = {}

function u9:toStringAttributes() -- Line: 205; upvalues: u9 (val)
    local v1 = u9.toStringAttributesByKind[self.kind]

    if v1 ~= nil then
        return (v1(self))
    end

    return ""
end

return u9