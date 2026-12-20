-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.StudioPanels.usePanelsContext
-- Decompile time: 1.06 ms

local Parent = (script:FindFirstAncestor("Foundation")).Parent
local React = require(Parent.React)
local PanelsContext = require(script.Parent.PanelsContext)

require(script.Parent.Types)

return function() -- Line: 11; upvalues: React (val), PanelsContext (val)
    local v1 = React.useContext(PanelsContext)

    if v1 == nil then
        error("usePanelsContext must be used within a PanelsContext")
    end

    return v1
end