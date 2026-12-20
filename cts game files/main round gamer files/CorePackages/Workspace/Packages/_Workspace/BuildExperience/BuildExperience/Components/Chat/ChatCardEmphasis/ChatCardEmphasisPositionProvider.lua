-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardEmphasisPositionProvider
-- Decompile time: 1.86 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local ChatCardEmphasisPositionContext = require(script.Parent.ChatCardEmphasisPositionContext)

return function(a1) -- Line: 14; upvalues: React (val), ChatCardEmphasisPositionContext (val); types: a1: table
    local u4 = React.useContext(ChatCardEmphasisPositionContext)
    return React.createElement(
        ChatCardEmphasisPositionContext.Provider,
        {
            value = React.useMemo(
                function() -- Line: 16; upvalues: a1 (val), u4 (val)
                    local v1 = {}
                    local messageOrder = a1.messageOrder or (if not u4 then 0 else u4.messageOrder)
                    v1.messageOrder = messageOrder
                    local segmentOrder = a1.segmentOrder or (if not u4 then 0 else u4.segmentOrder)
                    v1.segmentOrder = segmentOrder
                    v1.childOrder = a1.childOrder or 0

                    return v1
                end,
                {u4, a1.messageOrder, a1.segmentOrder, a1.childOrder}
            ),
        },
        a1.children
    )
end