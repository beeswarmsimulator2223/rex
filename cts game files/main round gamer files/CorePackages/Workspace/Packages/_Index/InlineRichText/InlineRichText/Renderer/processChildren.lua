-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Renderer.processChildren
-- Decompile time: 3.16 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent
local u13 = (require(InlineRichText.Logger)):new(script.Name)
local Cryo = require(Parent.Cryo)

require(InlineRichText.Types)

local NodeType = require(InlineRichText.Enums.NodeType)
local NodeRenderers = script.Parent.NodeRenderers
local PlaintextRenderer = require(NodeRenderers.PlaintextRenderer)
local EngineTagRenderer = require(NodeRenderers.EngineTagRenderer)
local InlineCustomRenderer = require(NodeRenderers.InlineCustomRenderer)
local NodeConfig = require(InlineRichText.NodeConfig)
local u39 = {
    [NodeType.Plaintext] = PlaintextRenderer,
    [NodeType.EngineTag] = EngineTagRenderer,
    [NodeType.InlineCustom] = InlineCustomRenderer,
}

return function(a1, a2) -- Line: 20; upvalues: NodeConfig (val), u13 (val), Cryo (val), u39 (val)
    local v1 = {}
    local u6 = NodeConfig.getByNode(a1)

    if not u6 then
        u13:warning((("Node %*: No config found for node type %*"):format(a1.name, a1.type)))
        return v1
    end

    local v2 = Cryo.List.map(
        a1.children,
        function(a1_2)
            -- Line: 28
            -- upvalues: NodeConfig (upval), u13 (upval), u6 (val), a1 (val), u39 (upval), a2 (val), Cryo (upval)
            local u4 = NodeConfig.getByNode(a1_2)

            if not u4 then
                u13:warning((("Node %*: No config found for node %* type %*"):format(a1_2.name, a1_2.name, a1_2.type)))
                return {}
            end

            if not u6.children[a1_2.type] then
                u13:warning((("Node %*: Node type %* is not a valid child of node %* type %*"):format(a1_2.name, a1_2.type, a1.name, a1.type)))
                return {}
            end

            local v1 = u39[a1_2.type]

            if not v1 then
                u13:warning((("Node %*: No renderer found for type %*"):format(a1_2.name, a1_2.type)))
                return {}
            end

            local v2 = v1(a1_2, a2)

            if typeof(v2) ~= "table" then
                v2 = {v2}
            end

            if Cryo.List.foldLeft(
                v2,
                function(a1, a2) -- Line: 49; upvalues: u4 (val)
                    local v1 = a1

                    if v1 then
                        v1 = u4.validateRenderResult(a2)
                    end

                    return v1
                end,
                true
            ) then
                return v2
            end

            u13:warning((("Node %*: Rendered result is not valid for type %*"):format(a1_2.name, a1_2.type)))

            return {}
        end
    )
    local v3 = nil
    local v4 = nil

    for i, j in v2, v3, v4 do
        for k, n in j do
            table.insert(v1, n)
        end
    end

    return v1
end