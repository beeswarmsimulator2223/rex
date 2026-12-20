-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Common.useCompactTileHeight
-- Decompile time: 3.28 ms

local Parent = script:FindFirstAncestor("UserList").Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens

return function() -- Line: 21; upvalues: useTokens (val), React (val)
    local u1 = useTokens()
    return (React.useMemo(
        function() -- Line: 24; upvalues: u1 (val)
            local Size_1400 = u1.Size.Size_1400
            local Medium = u1.Padding.Medium
            local Small = u1.Gap.Small
            local FontSize = u1.Typography.TitleSmall.FontSize
            local FontSize_2 = u1.Typography.LabelSmall.FontSize
            local FontSize_3 = u1.Typography.BodySmall.FontSize
            local Size_800 = u1.Size.Size_800
            local v1 = FontSize + FontSize_2 + FontSize_3

            return Medium + Size_1400 + Small + v1 + Small + Size_800 + Medium
        end,
        {u1}
    ))
end