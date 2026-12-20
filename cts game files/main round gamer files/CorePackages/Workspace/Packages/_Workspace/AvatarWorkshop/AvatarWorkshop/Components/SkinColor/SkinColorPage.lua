-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.SkinColor.SkinColorPage
-- Decompile time: 2.89 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local React = require(Parent.React)
local SkinColorContentContainer = require(AvatarWorkshop.Components.SkinColor.SkinColorContent.SkinColorContentContainer)
local useNavigation = require(AvatarWorkshop.Hooks.useNavigation)

return function() -- Line: 14; upvalues: useNavigation (val), React (val), SkinColorContentContainer (val)
    local bodyParts = useNavigation().getParam("bodyParts")
    local v1 = false

    if bodyParts ~= nil then
        v1 = #bodyParts > 0
    end

    assert(v1, "SkinColorPage: route must specify at least one bodyPart")

    return React.createElement(
        SkinColorContentContainer,
        {bodyParts = bodyParts}
    )
end