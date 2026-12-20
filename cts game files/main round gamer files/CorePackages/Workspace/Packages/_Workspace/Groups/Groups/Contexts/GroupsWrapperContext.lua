-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Contexts.GroupsWrapperContext
-- Decompile time: 0.94 ms

local Parent = script:FindFirstAncestor("Groups").Parent
local React = require(Parent.React)

require(Parent.Signals)

return React.createContext({
    userId = "",
    navigateTo = {
        webView = function() -- Line: 42
        end,
        groupDetails = function() -- Line: 43
        end,
        seeAllGroups = function() -- Line: 44
        end,
        createGroup = function() -- Line: 45
        end,
    },
})