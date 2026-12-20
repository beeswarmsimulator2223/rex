-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Contexts.useSocialTabsContext
-- Decompile time: 0.68 ms

local Parent = (script:FindFirstAncestor("SocialTabsPage")).Parent
local React = require(Parent.React)
local SocialTabsContext = require(script.Parent.SocialTabsContext)

return function() -- Line: 7; upvalues: React (val), SocialTabsContext (val)
    local v1 = React.useContext(SocialTabsContext)
    assert(v1 ~= nil, "useSocialTabsContext must be used within a SocialTabsContext.Provider")

    return v1
end