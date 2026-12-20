-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.AvatarCircle.AvatarThumbnail
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local React = require(Parent.React)
local LoadableImage = (require(Parent.UIBlox)).App.Loading.LoadableImage

return function(a1) -- Line: 13; upvalues: React (val), LoadableImage (val); types: a1: table
    return React.createElement(
        LoadableImage,
        {
            useShimmerAnimationWhileLoading = true,
            showFailedStateWhenLoadingFailed = true,
            Size = UDim2.fromScale(1, 1),
            Image = a1.thumbnail,
            cornerRadius = a1.cornerRadius,
        }
    )
end