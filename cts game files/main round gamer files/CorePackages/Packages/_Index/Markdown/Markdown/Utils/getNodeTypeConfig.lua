-- Script path: game:GetService("CorePackages").Packages._Index.Markdown.Markdown.Utils.getNodeTypeConfig
-- Decompile time: 0.76 ms

local Parent = (script:FindFirstAncestor("Utils")).Parent
require(Parent.Types)

local NodeTypeConfig = require(script.Parent.NodeTypeConfig)

return function(a1) -- Line: 7; upvalues: NodeTypeConfig (val)
    local v1 = NodeTypeConfig[a1.type]

    if v1 then
        return v1
    end

    warn((("No node type config found for node: %* %* of type: %*"):format(a1.name, a1.text, a1.type)))

    return nil
end