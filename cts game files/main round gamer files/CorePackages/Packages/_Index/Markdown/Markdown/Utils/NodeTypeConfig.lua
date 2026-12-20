-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Utils.NodeTypeConfig
-- Decompile time: 2.76 ms

local Parent = script:FindFirstAncestor("Utils").Parent
local Parent_2 = Parent.Parent
local NodeType = require(Parent.Enums.NodeType)
local Dash = require(Parent_2.Dash)
local ReactIs = require(Parent_2.ReactIs)
local v1 = {}
v1[NodeType.Root] = {
    children = {[NodeType.Block] = true, [NodeType.TextBlock] = true},
    validateRenderResult = function(a1) -- Line: 20; upvalues: ReactIs (val)
        local v1 = false

        if a1 ~= nil then
            v1 = ReactIs.isElement(a1)
        end

        return v1
    end,
}
v1[NodeType.Block] = {
    children = {[NodeType.Block] = true, [NodeType.TextBlock] = true},
    validateRenderResult = function(a1) -- Line: 29; upvalues: ReactIs (val), Dash (val)
        local v1 = true

        if a1 ~= nil then
            v1 = ReactIs.isElement(a1) or Dash.all(a1, ReactIs.isElement)
        end

        return v1
    end,
}
v1[NodeType.TextBlock] = {
    children = {[NodeType.InlineSpan] = true, [NodeType.InlineLeaf] = true},
    validateRenderResult = function(a1) -- Line: 38; upvalues: ReactIs (val), Dash (val)
        local v1 = true

        if a1 ~= nil then
            v1 = ReactIs.isElement(a1) or Dash.all(a1, ReactIs.isElement)
        end

        return v1
    end,
}
v1[NodeType.InlineSpan] = {
    children = {[NodeType.InlineSpan] = true, [NodeType.InlineLeaf] = true},
    validateRenderResult = function(a1, a2) -- Line: 47; upvalues: Dash (val); types: a2: function
        local v1 = true

        if a1 ~= nil then
            v1 = a2(a1) or Dash.all(a1, a2)
        end

        return v1
    end,
}
v1[NodeType.InlineLeaf] = {
    children = {},
    validateRenderResult = function(a1, a2) -- Line: 53; types: a2: function
        local v1 = true

        if a1 ~= nil then
            v1 = a2(a1)
        end

        return v1
    end,
}

return v1