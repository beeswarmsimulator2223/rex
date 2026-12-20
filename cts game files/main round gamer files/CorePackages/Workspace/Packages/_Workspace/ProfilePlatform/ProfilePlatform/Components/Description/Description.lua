-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Description.Description
-- Decompile time: 17.64 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local FFlagProfilePlatformNewProfileHeader = (require(Parent.SharedFlags)).FFlagProfilePlatformNewProfileHeader
local useProfileWrapperContext = require(ProfilePlatform.Contexts.useProfileWrapperContext)
local useDynamicSizeMargin = require(ProfilePlatform.Hooks.useDynamicSizeMargin)
local useAboutSectionHeight = require(ProfilePlatform.Hooks.useAboutSectionHeight)
local TextKeys = require(ProfilePlatform.Common.TextKeys)
local Enums = require(ProfilePlatform.Common.Enums)
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local Foundation = require(Parent.Foundation)
local GetTextSize = require(Parent.Style).GetTextSize
local Localization = require(Parent.Localization)
local RobloxAppHooks = require(Parent.RobloxAppHooks)
local Responsive = require(Parent.Responsive)
local useScreenSize = RobloxAppHooks.useScreenSize
local useIsSpatial = Responsive.useIsSpatial
local usePreferredInput = Responsive.usePreferredInput
local useLocalization = Localization.Hooks.useLocalization
local HorizontalPageMargin = UIBlox.App.Container.HorizontalPageMargin
local ExpandableTextArea = UIBlox.App.Text.ExpandableTextArea
local useTokens = Foundation.Hooks.useTokens
local Text = Foundation.Text
local View = Foundation.View

return function(a1)
    -- Line: 38
    -- upvalues: useTokens (val), useScreenSize (val), useDynamicSizeMargin (val), useProfileWrapperContext (val)
    -- upvalues: React (val), useLocalization (val), TextKeys (val), useIsSpatial (val), usePreferredInput (val)
    -- upvalues: Responsive (val), useAboutSectionHeight (val), FFlagProfilePlatformNewProfileHeader (val)
    -- upvalues: GetTextSize (val), Enums (val), View (val), Text (val), HorizontalPageMargin (val)
    -- upvalues: ExpandableTextArea (val)
    -- types: a1: table
    local createElement_3, u58, v1, v2
    local v3 = useTokens()
    local v4 = useScreenSize()
    local u6, u7 = useDynamicSizeMargin()
    local v5 = useProfileWrapperContext()
    local BodyMedium = v3.Typography.BodyMedium
    local u15, u16 = React.useState(v4.X)
    local profileType = v5.profileType
    local v6 = useLocalization({moreText = TextKeys.More, noBioYet = TextKeys.NoBioYet})
    local description = a1.description
    local v7 = useIsSpatial()
    local v8 = usePreferredInput() == Responsive.Input.Directional
    local u37 = v7 or v8
    local v9, v10 = useAboutSectionHeight(description, u15, u6)

    if not FFlagProfilePlatformNewProfileHeader then
        local useMemo = React.useMemo
        v1 = {description, BodyMedium.FontSize, BodyMedium.Font, u37}
        u58 = useMemo(
            function() -- Line: 58; upvalues: description (ref), GetTextSize (upval), BodyMedium (val), u37 (val)
                local v1 = string.gsub(description or "", "[\r\n]+", " ")
                local Y = GetTextSize(
                    v1,
                    BodyMedium.FontSize,
                    BodyMedium.Font,
                    Vector2.new((1 / 0), (1 / 0)),
                    {addTemporaryPadding = false}
                ).Y

                return Y * (if not u37 then 2 else 2.6)
            end,
            v1
        )
    else
        u58 = v10
    end

    local v11 = if not FFlagProfilePlatformNewProfileHeader then nil else v10 < v9
    local v12 = {u58, u15, u6}
    v1 = React.useMemo(
        function() -- Line: 75; upvalues: u15 (val), u6 (val), React (upval), u58 (val)
            return (React.createElement(
                "UISizeConstraint",
                {MaxSize = Vector2.new(u15 - u6 * 2, u58)}
            ))
        end,
        v12
    )

    if description ~= nil and description ~= "" then
        if profileType ~= Enums.ProfileTypes.User
            and profileType ~= Enums.ProfileTypes.Contact then
            return (React.createElement(
                HorizontalPageMargin,
                {
                    backgroundTransparency = 1,
                    useAutomaticSizing = true,
                    layoutOrder = a1.layoutOrder,
                    size = UDim2.new(1, 0, 0, 0),
                },
                {
                    Description = React.createElement(
                        ExpandableTextArea,
                        {
                            compactNumberOfLines = 3,
                            Text = a1.description,
                            padding = Vector2.new(0, 0),
                        }
                    ),
                }
            ))
        end

        createElement_3 = React.createElement
        v2 = {
            LayoutOrder = a1.layoutOrder,
            Size = UDim2.new(1, 0, 0, 0),
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
        }

        v2[React.Change.AbsoluteSize] = function(a1) -- Line: 96; upvalues: u7 (val), u16 (val)
            u7(a1)
            u16(a1.AbsoluteSize.X)
        end

        return (createElement_3(
            "Frame",
            v2,
            {
                UIPadding = React.createElement(
                    "UIPadding",
                    {
                        PaddingLeft = UDim.new(0, u6),
                        PaddingRight = UDim.new(0, u6),
                    }
                ),
                DescriptionContainer = React.createElement(
                    View,
                    {tag = "size-full col gap-xsmall"},
                    {
                        Description = React.createElement(
                            Text,
                            {
                                LayoutOrder = 1,
                                tag = "auto-xy text-wrap text-align-x-left text-align-y-top text-truncate-split",
                                Text = description,
                                fontStyle = BodyMedium,
                            },
                            {UISizeConstraint = v1}
                        ),
                        MoreButton = if not FFlagProfilePlatformNewProfileHeader then
                            React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    RichText = true,
                                    tag = "auto-xy text-wrap text-align-x-left text-align-y-top text-truncate-split",
                                    Text = ("<u>%*</u>"):format(v6.moreText),
                                    fontStyle = v3.Typography.TitleMedium,
                                    onActivated = a1.onActivateMoreButton,
                                }
                            )
                        else
                            if not v11 then
                                nil
                            else
                                React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 2,
                                        RichText = true,
                                        tag = "auto-xy text-wrap text-align-x-left text-align-y-top text-truncate-split",
                                        Text = ("<u>%*</u>"):format(v6.moreText),
                                        fontStyle = v3.Typography.TitleMedium,
                                        onActivated = a1.onActivateMoreButton,
                                    }
                                ),
                    }
                ),
            }
        ))
    end

    if FFlagProfilePlatformNewProfileHeader then
        return nil
    end

    description = v6.noBioYet

    if profileType ~= Enums.ProfileTypes.User
        and profileType ~= Enums.ProfileTypes.Contact then
        return (React.createElement(
            HorizontalPageMargin,
            {
                backgroundTransparency = 1,
                useAutomaticSizing = true,
                layoutOrder = a1.layoutOrder,
                size = UDim2.new(1, 0, 0, 0),
            },
            {
                Description = React.createElement(
                    ExpandableTextArea,
                    {
                        compactNumberOfLines = 3,
                        Text = a1.description,
                        padding = Vector2.new(0, 0),
                    }
                ),
            }
        ))
    end

    createElement_3 = React.createElement
    v2 = {
        LayoutOrder = a1.layoutOrder,
        Size = UDim2.new(1, 0, 0, 0),
        BackgroundTransparency = 1,
        AutomaticSize = Enum.AutomaticSize.Y,
    }

    v2[React.Change.AbsoluteSize] = function(a1) -- Line: 96; upvalues: u7 (val), u16 (val)
        u7(a1)
        u16(a1.AbsoluteSize.X)
    end

    return (createElement_3(
        "Frame",
        v2,
        {
            UIPadding = React.createElement(
                "UIPadding",
                {PaddingLeft = UDim.new(0, u6), PaddingRight = UDim.new(0, u6)}
            ),
            DescriptionContainer = React.createElement(
                View,
                {tag = "size-full col gap-xsmall"},
                {
                    Description = React.createElement(
                        Text,
                        {
                            LayoutOrder = 1,
                            tag = "auto-xy text-wrap text-align-x-left text-align-y-top text-truncate-split",
                            Text = description,
                            fontStyle = BodyMedium,
                        },
                        {UISizeConstraint = v1}
                    ),
                    MoreButton = if not FFlagProfilePlatformNewProfileHeader then
                        React.createElement(
                            Text,
                            {
                                LayoutOrder = 2,
                                RichText = true,
                                tag = "auto-xy text-wrap text-align-x-left text-align-y-top text-truncate-split",
                                Text = ("<u>%*</u>"):format(v6.moreText),
                                fontStyle = v3.Typography.TitleMedium,
                                onActivated = a1.onActivateMoreButton,
                            }
                        )
                    else
                        if not v11 then
                            nil
                        else
                            React.createElement(
                                Text,
                                {
                                    LayoutOrder = 2,
                                    RichText = true,
                                    tag = "auto-xy text-wrap text-align-x-left text-align-y-top text-truncate-split",
                                    Text = ("<u>%*</u>"):format(v6.moreText),
                                    fontStyle = v3.Typography.TitleMedium,
                                    onActivated = a1.onActivateMoreButton,
                                }
                            ),
                }
            ),
        }
    ))
end