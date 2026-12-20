-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarWorkshop.AvatarWorkshop.Components.InGameAvatarPreview.InGameAvatarPreviewView
-- Decompile time: 3.33 ms

local AvatarWorkshop = script:FindFirstAncestor("AvatarWorkshop")
local Parent = AvatarWorkshop.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local Loading = Foundation.Loading
local View = Foundation.View
local CompatibilityHelperTextContainer = require(AvatarWorkshop.Components.AvatarCompatibility.CompatibilityHelperText.CompatibilityHelperTextContainer)
local AvatarPreviewContainer = require(AvatarWorkshop.Components.AvatarPreview.AvatarPreviewContainer)

require(script.Parent.useInGameAvatarPreviewViewModel)

return function(a1)
    -- Line: 20
    -- upvalues: React (val), View (val), AvatarPreviewContainer (val), CompatibilityHelperTextContainer (val)
    -- upvalues: Loading (val)
    if a1.previewProps then
        return React.createElement(
            View,
            {tag = "col size-full", LayoutOrder = a1.LayoutOrder},
            {
                Preview = React.createElement(
                    View,
                    {tag = "fill size-full-0", LayoutOrder = 1},
                    {
                        AvatarPreview = React.createElement(AvatarPreviewContainer, a1.previewProps),
                    }
                ),
                CompatibilityHelperText = React.createElement(
                    CompatibilityHelperTextContainer,
                    {LayoutOrder = 2, currentRigType = a1.currentRigType}
                ),
            }
        )
    end

    return React.createElement(
        View,
        {tag = "row align-x-center align-y-center size-full", LayoutOrder = a1.LayoutOrder},
        {Loading = React.createElement(Loading)}
    )
end