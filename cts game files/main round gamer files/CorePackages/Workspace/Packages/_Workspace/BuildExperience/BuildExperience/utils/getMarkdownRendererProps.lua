-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.getMarkdownRendererProps
-- Decompile time: 3.22 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
require(Parent.Foundation)

local u12 = Font.new("rbxasset://fonts/families/BuilderMono.json", Enum.FontWeight.Regular)

local function colorToHex(a1) -- Line: 44
    return (("#%*"):format((a1.Color3:ToHex())))
end

local function typographyToTextStyles(a1, a2) -- Line: 49
    local Font_2 = a1.Font
    local v1 = {
        textSize = a1.FontSize,
        color = ("#%*"):format((a2.Color3:ToHex())),
        transparency = a2.Transparency,
    }

    if typeof(Font_2) == "EnumItem" then
        v1.font = Font_2
        return v1
    end

    if typeof(Font_2) == "Font" then
        v1.fontFace = Font_2
        return v1
    end

    if typeof(Font_2) == "table" then
        v1.fontFace = Font.new(Font_2.Family, Font_2.Weight, Font_2.Style)
    end

    return v1
end

local function getTextSize(a1) -- Line: 68
    return a1.FontSize
end

local function getLineHeight(a1) -- Line: 72
    return a1.LineHeight
end

local function getColor3(a1) -- Line: 76
    return a1.Color3
end

local function getTransparency(a1) -- Line: 80
    return a1.Transparency
end

local function getSize(a1) -- Line: 84; types: a1: number
    return a1
end

return function(a1, a2) -- Line: 88; upvalues: typographyToTextStyles (val), u12 (val)
    local Typography = a1.Typography
    local Content = a1.Color.Content
    local Surface = a1.DarkMode.Surface

    return {
        textStyles = typographyToTextStyles(Typography.BodyMedium, a2),
        headerStyles = {
            typographyToTextStyles(Typography.HeadingLarge, Content.Emphasis),
            typographyToTextStyles(Typography.HeadingMedium, Content.Emphasis),
            typographyToTextStyles(Typography.HeadingSmall, Content.Emphasis),
            typographyToTextStyles(Typography.TitleLarge, Content.Emphasis),
            typographyToTextStyles(Typography.TitleMedium, Content.Emphasis),
            (typographyToTextStyles(Typography.TitleMedium, Content.Emphasis)),
        },
        codeStyles = {
            fontFace = u12,
            textSize = Typography.BodyMedium.FontSize,
            lineHeight = Typography.BodyMedium.LineHeight,
            color = ("#%*"):format((Content.Emphasis.Color3:ToHex())),
            transparency = Content.Emphasis.Transparency,
        },
        codeBackgroundStyles = {
            backgroundColor3 = Surface.Surface_300.Color3,
            backgroundTransparency = Surface.Surface_300.Transparency,
        },
        linkStyles = {linkColor = ("#%*"):format((Content.Link.Color3:ToHex()))},
        imageStyles = {size = UDim2.fromOffset(a1.Size.Size_400, a1.Size.Size_400)},
    }
end