-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppBlox.AppBlox.MediaGallery.Constants
-- Decompile time: 0.87 ms

local Parent = (script:FindFirstAncestor("AppBlox")).Parent
require(Parent.UIBlox)

return {
    getDefaultStyleProps = function(a1) -- Line: 19
        return {
            borderRadius = UDim.new(0, a1.Tokens.Radius.Medium),
            contentGap = a1.Tokens.Size.Size_300,
            gutter = a1.Tokens.Size.Size_600,
            titleFont = a1.Font.Header1,
            titleTextColor = {
                Color = a1.Tokens.Color.Content.Emphasis.Color3,
                Transparency = a1.Tokens.Color.Content.Emphasis.Transparency,
            },
        }
    end,
}