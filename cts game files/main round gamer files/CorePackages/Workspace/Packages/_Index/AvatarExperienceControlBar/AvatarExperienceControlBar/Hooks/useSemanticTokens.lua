-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceControlBar.AvatarExperienceControlBar.Hooks.useSemanticTokens
-- Decompile time: 0.64 ms

local Parent = (script:FindFirstAncestor("AvatarExperienceControlBar")).Parent
local Foundation = require(Parent.Foundation)

return function() -- Line: 6; upvalues: Foundation (val)
    local v1 = Foundation.Hooks.useTokens()
    return {
        borderStrokeTransparency = 0.5,
        contentDisabledTransparency = 0.68,
        defaultIconContainerSize = v1.Size.Size_900,
        defaultIconSize = v1.Size.Size_900,
        defaultLegacyIconSize = v1.Size.Size_600,
        closeIconSize = v1.Size.Size_600,
        activeIconBackgroundStyle = v1.Color.Shift.Shift_400,
        hoverIconBackgroundStyle = v1.Color.Shift.Shift_200,
        thumbnailBackgroundStyle = v1.Color.Surface.Surface_200,
        tooltipBackgroundStyle = v1.Color.Surface.Surface_300,
        hoverThumbnailBackgroundStyle = v1.Color.Shift.Shift_400,
        imageBorderFocusStyle = v1.Color.ActionEmphasis.Background.Color3,
        borderStrokeThickness = v1.Stroke.Standard,
        defaultIconTextButtonRadius = v1.Size.Size_200,
        iconTextButtonIconContainerSize = v1.Size.Size_900,
        textButtonPaddingLeft = v1.Size.Size_200,
        textButtonPaddingRight = v1.Size.Size_400,
        textButtonPaddingY = v1.Size.Size_150,
        contentForegroundStyle = v1.Color.Content.Emphasis,
        menuBackgroundStyle = v1.Color.OverMedia.OverMedia_0,
        defaultIconTextMenuRadius = v1.Size.Size_200,
        iconOnlyMenuItemGap = v1.Size.Size_150,
    }
end