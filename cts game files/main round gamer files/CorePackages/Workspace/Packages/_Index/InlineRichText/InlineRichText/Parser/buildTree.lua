-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.InlineRichText.InlineRichText.Parser.buildTree
-- Decompile time: 4.67 ms

local InlineRichText = script:FindFirstAncestor("InlineRichText")
local Parent = InlineRichText.Parent

require(InlineRichText.Types)

local u16 = (require(InlineRichText.Logger)):new(script.Name)
local Cryo = require(Parent.Cryo)
local NodeConfig = require(InlineRichText.NodeConfig)
local NodeStack = require(InlineRichText.Parser.NodeStack)
local NodeType = require(InlineRichText.Enums.NodeType)
local TokenName = require(InlineRichText.Enums.TokenName)
local u35 = {}

u35[TokenName.Text] = function(a1, a2, a3) -- Line: 16; upvalues: NodeType (val), u16 (val)
    local v1, v2
    local v3 = a1:peek()

    if v3 and v3.type == NodeType.Plaintext then
        v1 = a1:peek()
        v1.text = ("%*%*"):format(v1.text, a2.text)

        return
    end

    _, v2 = a1:pushDefault(NodeType.Plaintext)

    if not v2 then
        u16:error("Failed to push default plaintext node to add text to")
        return nil
    end

    v1 = a1:peek()
    v1.text = ("%*%*"):format(v1.text, a2.text)
end

u35[TokenName.Break] = function(a1, a2, a3)
    -- Line: 30
    -- upvalues: NodeType (val), u16 (val), Cryo (val), NodeConfig (val)
    local v1
    local v2, v3 = a1:push({
        name = "BREAK",
        text = "",
        type = NodeType.InlineCustom,
        children = {},
        attributes = {},
    })
    _, v1 = a1:findAndClose("BREAK")

    if v3 and v1 then
        local v4, v5, v6
        local v7 = a1

        for i, j in Cryo.List.reverse(v2) do
            v4 = v7:peek()
            v5 = v4 and NodeConfig.getByNode(v4)

            if not v5 then
                break
            end

            if v5.children[j.type] then
                _, v6 = v7:push(j)

                if not v6 then
                    u16:error((("Failed to re-open node %* after break"):format(j.name)))
                    return nil
                end
            end
        end

        return
    end

    u16:error("Failed to push break node")

    return nil
end

u35[TokenName.Open] = function(a1, a2, a3) -- Line: 64; upvalues: u16 (val)
    local v1
    local text = a3.TagAliases[a2.text] or a2.text
    local v2 = a3.TagConfigurations[text]

    if not v2 then
        u16:error((("No configuration open tag name %*"):format(text)))
        return nil
    end

    local v3 = v2.OverrideName or text
    _, v1 = a1:push({
        text = "",
        type = v2.NodeType,
        name = v3,
        children = {},
        attributes = a2.attributes,
    })

    if v1 then
        return
    end

    u16:error((("Failed to push open tag %*"):format(v3)))

    return nil
end

u35[TokenName.Close] = function(a1, a2, a3) -- Line: 87; upvalues: u16 (val)
    local v1
    local text = a3.TagAliases[a2.text] or a2.text
    local v2 = a3.TagConfigurations[text]

    if not v2 then
        u16:error((("No configuration close tag name %*"):format(text)))
        return nil
    end

    local v3 = v2.OverrideName or text
    _, v1 = a1:findAndClose(v3)

    if v1 then
        return
    end

    u16:error((("Failed to find and close tag %*"):format(v3)))

    return nil
end

return function(a1, a2) -- Line: 106; upvalues: NodeStack (val), u35 (val), u16 (val); types: a1: table
    local v1
    local v2 = NodeStack.new()

    for i, j in a1 do
        v1 = u35[j.name]

        if v1 then
            v1(v2, j, a2)
        else
            u16:error((("No processor for token name %*"):format(j.name)))
        end
    end

    return v2:buildRoot()
end