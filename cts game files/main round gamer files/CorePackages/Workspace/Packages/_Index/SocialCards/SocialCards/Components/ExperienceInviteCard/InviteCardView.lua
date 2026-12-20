-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialCards.SocialCards.Components.ExperienceInviteCard.InviteCardView
-- Decompile time: 6.25 ms

local Parent = script:FindFirstAncestor("SocialCards").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local InviteTypes = require(script.Parent.InviteTypes)
local View = Foundation.View
local Text = Foundation.Text
local Image = Foundation.Image
local Icon = Foundation.Icon
local Button = Foundation.Button
local Skeleton = Foundation.Skeleton
local ButtonVariant = Foundation.Enums.ButtonVariant
local IconName = Foundation.Enums.IconName
local IconSize = Foundation.Enums.IconSize
local InputSize = Foundation.Enums.InputSize
local Radius = Foundation.Enums.Radius
local useTokens = Foundation.Hooks.useTokens
local useScaledValue = Foundation.Hooks.useScaledValue
local InviteCardStatus = InviteTypes.InviteCardStatus

local function SkeletonRow(a1)
    -- Line: 35
    -- upvalues: React (val), View (val), Skeleton (val), Radius (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = ("row align-y-center %*"):format(a1.heightTag),
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Skeleton = React.createElement(
                Skeleton,
                {
                    Size = UDim2.fromScale(a1.width, 1),
                    radius = Radius.Small,
                    testId = a1.testId,
                }
            ),
        }
    )
end

local function Media(a1)
    -- Line: 48
    -- upvalues: React (val), View (val), InviteCardStatus (val), Image (val), Icon (val), IconName (val)
    -- upvalues: IconSize (val)
    -- types: a1: table
    local v1 = {bottomLeft = 0, bottomRight = 0, topLeft = a1.radius, topRight = a1.radius}
    return React.createElement(
        View,
        {
            tag = "bg-shift-200",
            testId = "InviteCardThumbnail",
            LayoutOrder = 1,
            Size = UDim2.fromOffset(a1.width, a1.width),
            cornerRadius = v1,
        },
        {
            Image = if a1.status ~= InviteCardStatus.Ready then
                nil
            else
                React.createElement(
                    Image,
                    {
                        tag = "size-full",
                        testId = "InviteCardThumbnailImage",
                        Image = a1.thumbnail,
                        ScaleType = Enum.ScaleType.Crop,
                        cornerRadius = v1,
                    }
                ),
            Placeholder = if a1.status ~= InviteCardStatus.Unavailable then
                nil
            else
                React.createElement(
                    Icon,
                    {
                        tag = "position-center-center anchor-center-center",
                        testId = "InviteCardThumbnailPlaceholder",
                        name = IconName.Controller,
                        size = IconSize.XLarge,
                    }
                ),
        }
    )
end

local function Title(a1) -- Line: 78; upvalues: React (val), SkeletonRow (val), Text (val); types: a1: table
    if a1.isLoading then
        return React.createElement(
            SkeletonRow,
            {
                heightTag = "size-full-500",
                width = 0.6,
                testId = "InviteCardTitleSkeleton",
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    return React.createElement(
        Text,
        {
            tag = "size-full-0 auto-y text-title-medium text-no-wrap text-align-x-left text-truncate-end content-emphasis",
            testId = "InviteCardTitle",
            Text = a1.text,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end

local function Description(a1) -- Line: 95; upvalues: React (val), SkeletonRow (val), Text (val); types: a1: table
    local useMemo = React.useMemo
    local v1 = {a1.text}
    local v2 = useMemo(
        function() -- Line: 98; upvalues: a1 (val)
            return a1.text:map(function(a1) -- Line: 99
                return a1 ~= ""
            end)
        end,
        v1
    )

    if a1.isLoading then
        return React.createElement(
            SkeletonRow,
            {
                heightTag = "size-full-500",
                width = 0.8,
                testId = "InviteCardDescriptionSkeleton",
                LayoutOrder = a1.LayoutOrder,
            }
        )
    end

    return React.createElement(
        Text,
        {
            tag = "size-full-0 auto-y text-body-medium text-no-wrap text-align-x-left text-truncate-end content-default",
            testId = "InviteCardDescription",
            Text = a1.text,
            Visible = v2,
            LayoutOrder = a1.LayoutOrder,
        }
    )
end

return React.memo(function(a1)
    -- Line: 121
    -- upvalues: useTokens (val), useScaledValue (val), InviteCardStatus (val), React (val), View (val), Media (val)
    -- upvalues: Title (val), Description (val), Button (val), ButtonVariant (val), InputSize (val)
    local v1 = useTokens()
    local v2 = useScaledValue(250)
    local Medium = v1.Radius.Medium
    local v3 = a1.status == InviteCardStatus.Loading
    local onJoin = if a1.status ~= InviteCardStatus.Ready then nil else a1.onJoin

    return React.createElement(
        View,
        {
            tag = "col auto-y bg-shift-200",
            testId = "InviteCardView",
            Size = UDim2.fromOffset(v2, 0),
            cornerRadius = UDim.new(0, Medium),
            LayoutOrder = a1.LayoutOrder,
        },
        {
            Media = React.createElement(
                Media,
                {
                    status = a1.status,
                    thumbnail = a1.thumbnail,
                    width = v2,
                    radius = Medium,
                }
            ),
            Content = React.createElement(
                View,
                {
                    tag = "row align-y-center gap-small size-full-0 auto-y padding-medium",
                    LayoutOrder = 2,
                },
                {
                    Text = React.createElement(
                        View,
                        {tag = "col fill gap-xsmall auto-y", LayoutOrder = 1},
                        {
                            Title = React.createElement(
                                Title,
                                {LayoutOrder = 1, text = a1.title, isLoading = v3}
                            ),
                            Description = React.createElement(
                                Description,
                                {LayoutOrder = 2, text = a1.description, isLoading = v3}
                            ),
                        }
                    ),
                    Join = if not onJoin then
                        nil
                    else
                        React.createElement(
                            Button,
                            {
                                testId = "InviteCardJoin",
                                LayoutOrder = 2,
                                text = a1.joinText,
                                variant = ButtonVariant.Emphasis,
                                size = InputSize.Small,
                                onActivated = onJoin,
                            }
                        ),
                }
            ),
        }
    )
end)