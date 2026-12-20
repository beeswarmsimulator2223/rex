-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Hooks.useIsHovered
-- Decompile time: 1.58 ms

local SocialCommon = script:FindFirstAncestor("SocialCommon")
local Parent = SocialCommon.Parent
local React = require(Parent.React)
local InputUtilities = require(SocialCommon.Utils.InputUtilities)

return function() -- Line: 8; upvalues: React (val), InputUtilities (val)
    local v1, u4 = React.useState(false)
    local v2 = {u4}
    local v3 = {u4}

    return v1,
        (React.useCallback(
            function(a1, a2) -- Line: 11; upvalues: InputUtilities (upval), u4 (val); types: a2: userdata
                if InputUtilities.isPointerInput(a2) then
                    u4(true)
                end
            end,
            v2
        )),
        (React.useCallback(
            function(a1, a2) -- Line: 17; upvalues: InputUtilities (upval), u4 (val); types: a2: userdata
                if InputUtilities.isPointerInput(a2) then
                    u4(false)
                end
            end,
            v3
        ))
end