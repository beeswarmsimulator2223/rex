-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.QRCodeView.QRCodeLoadingView
-- Decompile time: 0.60 ms

local Parent = script:FindFirstAncestor("ProfileQRCode").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local Radius = Foundation.Enums.Radius
local Skeleton = Foundation.Skeleton

return function() -- Line: 10; upvalues: React (val), Skeleton (val), Radius (val)
    return React.createElement(
        Skeleton,
        {Size = UDim2.new(1, 0, 1, 0), radius = Radius.None}
    )
end