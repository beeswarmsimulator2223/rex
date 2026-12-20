-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.TokenMappers.MenuNavigationPromptTokenMapper
-- Decompile time: 0.67 ms

local CorePackages = game:GetService("CorePackages")
require(CorePackages.Workspace.Packages.Style)

return function(a1, a2) -- Line: 48
    return {
        Color = {
            backgroundUiColor = a2.Color.Surface.Surface_300,
            separatorColor = a2.Color.Stroke.Emphasis,
            textColor = a2.Color.Content.Emphasis,
            buttonColor = a2.Color.Content.Emphasis,
            buttonTextColor = a2.Color.Surface.Surface_300,
        },
        Size = {
            displayWidth = 1920,
            promptWidth = 1080,
            imageWidth = 566,
            imageHeight = 324,
            buttonHeight = a2.Size.Size_1200,
            iconSize = a2.Size.Size_400,
        },
        Space = {
            titlePadding = a2.Size.Size_300,
            bodyPadding = a2.Size.Size_600,
            iconPadding = a2.Size.Size_100,
        },
        Radius = {cornerRadius = a2.Radius.Medium, buttonRadius = a2.Radius.Small},
        Typography = {
            label = a2.Typography.TitleLarge,
            header = a2.Typography.HeadingSmall,
            caption = a2.Typography.BodyLarge,
        },
    }
end