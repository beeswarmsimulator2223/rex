-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.parser.beta.LinkResult
-- Decompile time: 2.12 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.node.Node)
require(CommonMark.parser.beta.Position)

local u14 = {}
u14.__index = u14
u14.Type = table.freeze({WRAP = "WRAP", REPLACE = "REPLACE"})

local function new(a1, a2, a3) -- Line: 42; upvalues: u14 (val); types: a1: string
    return (setmetatable(
        {_includeMarker = false, _type = a1, _node = a2, _position = a3},
        u14
    ))
end

function u14.none() -- Line: 52
    return nil
end

function u14.wrapTextIn(a1, a2) -- Line: 65; upvalues: u14 (val)
    return (setmetatable(
        {_includeMarker = false, _type = u14.Type.WRAP, _node = a1, _position = a2},
        u14
    ))
end

function u14.replaceWith(a1, a2) -- Line: 77; upvalues: u14 (val)
    return (setmetatable(
        {_includeMarker = false, _type = u14.Type.REPLACE, _node = a1, _position = a2},
        u14
    ))
end

function u14.includeMarker(a1) -- Line: 83
    a1._includeMarker = true
    return a1
end

function u14.getType(a1) -- Line: 88
    return a1._type
end

function u14.getNode(a1) -- Line: 92
    return a1._node
end

function u14.getPosition(a1) -- Line: 96
    return a1._position
end

function u14.isIncludeMarker(a1) -- Line: 100
    return a1._includeMarker
end

return u14