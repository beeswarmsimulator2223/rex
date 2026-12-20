-- Script path: game:GetService("CorePackages").Packages._Index.CommonMark.CommonMark.internal.renderer.NodeRendererMap
-- Decompile time: 2.26 ms

local CommonMark = script:FindFirstAncestor("CommonMark")
require(CommonMark.node.Node)
require(CommonMark.renderer.NodeRenderer)

local u13 = {}
u13.__index = u13

function u13.new() -- Line: 27; upvalues: u13 (val)
    return (setmetatable(
        {_nodeRenderers = {}, _renderers = {}},
        u13
    ))
end

function u13.add(a1, a2) -- Line: 33
    table.insert(a1._nodeRenderers, a2)

    for i, v in ipairs(a2:getNodeTypes()) do
        if a1._renderers[v] == nil then
            a1._renderers[v] = a2
        end
    end
end

function u13:render(a2) -- Line: 43
    local v1 = self._renderers[a2.kind]

    if v1 ~= nil then
        v1:render(a2)
    end
end

function u13.beforeRoot(a1, a2) -- Line: 50
    local beforeRoot

    for i, v in ipairs(a1._nodeRenderers) do
        beforeRoot = v.beforeRoot

        if beforeRoot ~= nil then
            beforeRoot(v, a2)
        end
    end
end

function u13.afterRoot(a1, a2) -- Line: 59
    local afterRoot

    for i, v in ipairs(a1._nodeRenderers) do
        afterRoot = v.afterRoot

        if afterRoot ~= nil then
            afterRoot(v, a2)
        end
    end
end

return u13