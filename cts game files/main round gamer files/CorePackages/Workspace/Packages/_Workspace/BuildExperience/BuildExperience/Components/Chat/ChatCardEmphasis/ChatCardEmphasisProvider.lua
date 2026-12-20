-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.ChatCardEmphasis.ChatCardEmphasisProvider
-- Decompile time: 1.22 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)
local ChatCardEmphasisContext = require(script.Parent.ChatCardEmphasisContext)
local createChatCardEmphasisStore = require(script.Parent.createChatCardEmphasisStore)

return function(a1)
    -- Line: 13
    -- upvalues: React (val), createChatCardEmphasisStore (val), ChatCardEmphasisContext (val)
    -- types: a1: table
    return React.createElement(
        ChatCardEmphasisContext.Provider,
        {
            value = React.useMemo(
                createChatCardEmphasisStore,
                {}
            ),
        },
        a1.children
    )
end