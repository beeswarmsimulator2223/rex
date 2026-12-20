-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.NodeConfig
-- Decompile time: 5.52 ms

local _error, type, v1, v2
local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local RunService = game:GetService("RunService")

require(InlineRichText.Types)

local NodeType = require(InlineRichText.Enums.NodeType)
local u25 = (require(InlineRichText.Logger)):new(script.Name)
local Cryo = require(Parent.Cryo)
local isDescendant = require(InlineRichText.Utils.isDescendant)
local ReactIs = require(Parent.ReactIs)
local isInlineElement = require(Parent.InlineLayout).Utils.isInlineElement
local v3 = RunService:IsStudio()
local v4 = {
    getDefault = function() -- Line: 50; upvalues: NodeType (val)
        return {
            name = "ROOT",
            text = "",
            type = NodeType.Root,
            children = {},
            attributes = {},
        }
    end,
    children = {[NodeType.InlineCustom] = true},
    validateRenderResult = function(a1) -- Line: 60; upvalues: ReactIs (val)
        return ReactIs.isElement(a1)
    end,
}
local v5 = {}
v5[NodeType.InlineCustom] = {
    defaultParent = NodeType.Root,
    getDefault = function() -- Line: 67; upvalues: NodeType (val)
        return {
            name = "TEXT_SPAN",
            text = "",
            type = NodeType.InlineCustom,
            children = {},
            attributes = {},
        }
    end,
    children = {[NodeType.EngineTag] = true, [NodeType.Plaintext] = true},
    validateRenderResult = function(a1) -- Line: 80; upvalues: isInlineElement (val)
        return isInlineElement(a1)
    end,
}
v5[NodeType.EngineTag] = {
    defaultParent = NodeType.InlineCustom,
    children = {[NodeType.EngineTag] = true, [NodeType.Plaintext] = true},
    validateRenderResult = function(a1) -- Line: 91
        return true
    end,
}
v5[NodeType.Plaintext] = {
    defaultParent = NodeType.InlineCustom,
    getDefault = function() -- Line: 97; upvalues: NodeType (val)
        return {
            name = "TEXT",
            text = "",
            type = NodeType.Plaintext,
            children = {},
            attributes = {},
        }
    end,
    children = {},
    validateRenderResult = function(a1) -- Line: 107
        return true
    end,
}
local u170 = Cryo.Dictionary.union(
    v5,
    {[NodeType.Root] = v4}
)

local function getByType(a1) -- Line: 115; upvalues: u170 (val), u25 (val)
    local v1 = u170[a1]

    if v1 then
        return v1
    end

    u25:error((("getByType: No config found for node type %*"):format(a1)))

    return nil
end

local function getByNode(a1) -- Line: 124; upvalues: u25 (val), u170 (val)
    if not a1 then
        u25:error("getByNode: No node provided")
        return nil
    end

    local type = a1.type
    local v1 = u170[type]

    if v1 then
        return v1
    end

    u25:error((("getByType: No config found for node type %*"):format(type)))

    return nil
end

local function v6(a1, a2) -- Line: 133; upvalues: isDescendant (val), u170 (val)
    return isDescendant(u170, "InlineRichTextNodeConfigGraph", a1.type, a2.type)
end

if _G.__DEV__ then
    v1 = nil
    v2 = nil

    for i, j in v5, v1, v2 do
        if not isDescendant(u170, "InlineRichTextNodeConfigGraph", NodeType.Root, i) then
            error((("NodeConfigNonRoot: Node type %* does not descend from the root node"):format(i)))
        end

        if isDescendant(u170, "InlineRichTextNodeConfigGraph", i, NodeType.Root) then
            error((("NodeConfigNonRoot: Node type %* descends from the root node"):format(i)))
        end

        if j.getDefault and j.getDefault().type ~= i then
            _error = error
            type = (j.getDefault()).type

            _error((("NodeConfigNonRoot: Node type %* getDefault function returns a node with type %* instead of %*"):format(i, type, i)))
        end

        if not j.defaultParent then
            error((("NodeConfigNonRoot: Node type %* has no defaultParent"):format(i)))
        end

        if not u170[j.defaultParent].getDefault then
            error((("NodeConfigNonRoot: Node type %* has no getDefault function, but %* has it as its defaultParent"):format(j.defaultParent, i)))
        end
    end
elseif v3 then
    v1 = nil
    v2 = nil

    for k, n in v5, v1, v2 do
        if not isDescendant(u170, "InlineRichTextNodeConfigGraph", NodeType.Root, k) then
            error((("NodeConfigNonRoot: Node type %* does not descend from the root node"):format(k)))
        end

        if isDescendant(u170, "InlineRichTextNodeConfigGraph", k, NodeType.Root) then
            error((("NodeConfigNonRoot: Node type %* descends from the root node"):format(k)))
        end

        if n.getDefault and n.getDefault().type ~= k then
            _error = error
            type = (n.getDefault()).type

            _error((("NodeConfigNonRoot: Node type %* getDefault function returns a node with type %* instead of %*"):format(k, type, k)))
        end

        if not n.defaultParent then
            error((("NodeConfigNonRoot: Node type %* has no defaultParent"):format(k)))
        end

        if not u170[n.defaultParent].getDefault then
            error((("NodeConfigNonRoot: Node type %* has no getDefault function, but %* has it as its defaultParent"):format(n.defaultParent, k)))
        end
    end
end

return {getByType = getByType, getByNode = getByNode, isDescendant = v6}