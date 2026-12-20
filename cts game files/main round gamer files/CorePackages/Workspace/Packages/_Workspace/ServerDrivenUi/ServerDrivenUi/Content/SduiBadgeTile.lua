-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ServerDrivenUi.ServerDrivenUi.Content.SduiBadgeTile
-- Decompile time: 1.54 ms

local ServerDrivenUi = script:FindFirstAncestor("ServerDrivenUi")
local Parent = ServerDrivenUi.Parent
local React = require(Parent.React)
local useTokens = require(Parent.Foundation).Hooks.useTokens
local Cryo = require(Parent.Cryo)
local SduiTile = require(ServerDrivenUi.Content.SduiTile)

return React.memo(function(a1) -- Line: 16; upvalues: useTokens (val), Cryo (val), React (val), SduiTile (val)
    return React.createElement(
        SduiTile,
        (Cryo.Dictionary.join(
            a1,
            {
                testId = "--sdui-badge-tile",
                imagePadding = a1.imagePadding or (useTokens()).Padding.Medium,
                imageCornerRadius = a1.imageCornerRadius or 1000,
                isContained = if a1.isContained == nil then true else a1.isContained,
            }
        ))
    )
end)