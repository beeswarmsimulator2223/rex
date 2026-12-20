-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.MomentSearch.useMomentsSearchSession
-- Decompile time: 1.41 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local MomentSearchProvider = require(Moments.Components.MomentSearch.MomentSearchProvider)

return function() -- Line: 21; upvalues: React (val), MomentSearchProvider (val)
    local v1 = React.useContext(MomentSearchProvider)
    local v2, u8 = React.useState(false)
    local v3 = React.useCallback(
        function() -- Line: 24; upvalues: u8 (val)
            u8(true)
        end,
        {}
    )
    local v4 = React.useCallback(
        function() -- Line: 27; upvalues: u8 (val)
            u8(false)
        end,
        {}
    )

    return {isOpen = v2, onSearch = if v1 == nil then nil else v3, onClose = v4, provider = v1}
end