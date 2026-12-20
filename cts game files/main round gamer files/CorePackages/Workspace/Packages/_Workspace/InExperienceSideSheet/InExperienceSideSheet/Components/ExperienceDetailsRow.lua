-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceSideSheet.InExperienceSideSheet.Components.ExperienceDetailsRow
-- Decompile time: 6.32 ms

local InExperienceSideSheet = script:FindFirstAncestor("InExperienceSideSheet")
local Parent = InExperienceSideSheet.Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local VerifiedBadge = require(Parent.VerifiedBadges.VerifiedBadge)
local Image = Foundation.Image
local Skeleton = Foundation.Skeleton
local Text = Foundation.Text
local View = Foundation.View
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local UnibarList = require(InExperienceSideSheet.Components.UnibarList)
local useExperienceDetails = require(InExperienceSideSheet.Hooks.useExperienceDetails)
local useExperienceIcon = require(InExperienceSideSheet.Hooks.useExperienceIcon)

return React.memo(function(a1)
    -- Line: 24
    -- upvalues: useTokens (val), useExperienceDetails (val), useExperienceIcon (val), React (val), View (val)
    -- upvalues: Skeleton (val), Radius (val), Text (val), VerifiedBadge (val), Image (val), UnibarList (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3, v4, v5 = useExperienceDetails()
    local v6 = useExperienceIcon()
    local v7 = v2.Padding.XXSmall * 2
    local v8 = v2.Typography.TitleMedium.LineHeight
        * v2.Typography.TitleMedium.FontSize
        - v7
    local v9 = v2.Typography.BodyMedium.LineHeight
        * v2.Typography.BodyMedium.FontSize
        - v7
    local v10 = if v3 or not v5 then
        nil
    else
        React.createElement(
            View,
            {LayoutOrder = 1, tag = "size-full-0 auto-y padding-y-xxsmall"},
            {
                Skeleton = React.createElement(
                    Skeleton,
                    {
                        testId = "experience-name-placeholder",
                        Size = UDim2.new(1, 0, 0, v8),
                        radius = Radius.Small,
                    }
                ),
            }
        )
    local name = if not v4 then nil else v4.name
    local v11 = if not v4 then false else v4.hasVerifiedBadge == true

    if name == nil then
        v1 = if not v5 then
            nil
        else
            React.createElement(
                View,
                {LayoutOrder = 2, tag = "size-full-0 auto-y padding-y-xxsmall"},
                {
                    Skeleton = React.createElement(
                        Skeleton,
                        {
                            testId = "experience-publisher-placeholder",
                            Size = UDim2.new(1, 0, 0, v9),
                            radius = Radius.Small,
                        }
                    ),
                }
            )
    elseif name ~= "" then
        v1 = React.createElement(
            View,
            {LayoutOrder = 2, tag = "row align-y-center gap-xsmall size-full-0 auto-y"},
            {
                CreatorName = React.createElement(
                    Text,
                    {
                        LayoutOrder = 1,
                        tag = "shrink auto-xy text-body-medium text-align-x-left text-truncate-end content-default",
                        Text = name,
                    }
                ),
                VerifiedBadge = if not v11 then
                    nil
                else
                    React.createElement(
                        VerifiedBadge,
                        {LayoutOrder = 2, testId = "experience-creator-verified-badge"}
                    ),
            }
        )
    else
        v1 = if not v5 then
            nil
        else
            React.createElement(
                View,
                {LayoutOrder = 2, tag = "size-full-0 auto-y padding-y-xxsmall"},
                {
                    Skeleton = React.createElement(
                        Skeleton,
                        {
                            testId = "experience-publisher-placeholder",
                            Size = UDim2.new(1, 0, 0, v9),
                            radius = Radius.Small,
                        }
                    ),
                }
            )
    end

    return React.createElement(
        View,
        {
            tag = "row align-y-center gap-small size-full-0 auto-y padding-y-large",
            LayoutOrder = a1.layoutOrder,
        },
        {
            Leading = React.createElement(
                View,
                {tag = "row align-y-center fill gap-medium auto-y", LayoutOrder = 1},
                {
                    ExperienceIconContainer = React.createElement(
                        View,
                        {tag = "size-1000", LayoutOrder = 1},
                        {
                            ExperienceIcon = v6
                                and React.createElement(
                                    Image,
                                    {tag = "size-full radius-small", Image = v6}
                                ),
                            ExperienceIconSkeleton = not v6
                                and React.createElement(
                                    Skeleton,
                                    {
                                        Size = UDim2.fromScale(1, 1),
                                        radius = Radius.Small,
                                    }
                                ),
                        }
                    ),
                    ExperienceNameContainer = React.createElement(
                        View,
                        {tag = "col fill gap-none auto-y", LayoutOrder = 2},
                        {
                            ExperienceName = v3
                                and React.createElement(
                                    Text,
                                    {
                                        LayoutOrder = 1,
                                        tag = "size-full-0 auto-y text-title-medium text-align-x-left text-truncate-split content-emphasis",
                                        Text = v3,
                                    }
                                ),
                            ExperienceNameSkeleton = v10,
                            CreatorRow = v1,
                        }
                    ),
                }
            ),
            UnibarList = React.createElement(
                UnibarList,
                {layoutOrder = 3}
            ),
        }
    )
end)