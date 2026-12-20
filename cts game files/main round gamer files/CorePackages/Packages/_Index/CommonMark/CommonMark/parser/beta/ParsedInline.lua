-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.parser.beta.ParsedInline
-- Decompile time: 0.85 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.node.Node)
require(CommonMark.parser.beta.Position)

local u14 = {}
u14.__index = u14

function u14.none() -- Line: 31
    return nil
end

function u14.of(a1, a2) -- Line: 35; upvalues: u14 (val)
    return (setmetatable(
        {_node = a1, _position = a2},
        u14
    ))
end

function u14.getNode(a1) -- Line: 42
    return a1._node
end

function u14.getPosition(a1) -- Line: 46
    return a1._position
end

return u14