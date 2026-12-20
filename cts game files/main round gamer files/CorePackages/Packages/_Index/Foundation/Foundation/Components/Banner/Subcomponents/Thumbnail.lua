-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Components.Banner.Subcomponents.Thumbnail
-- Decompile time: 3.71 ms

local Foundation = script:FindFirstAncestor("Foundation")
local Parent = Foundation.Parent

require(Parent.BuilderIcons)

local React = require(Parent.React)
local Avatar = require(Foundation.Components.Avatar)
local Icon = require(Foundation.Components.Icon)
local Image = require(Foundation.Components.Image)

require(Foundation.Components.Types)

local View = require(Foundation.Components.View)
local useTokens = require(Foundation.Providers.Style.useTokens)
local AvatarSize = require(Foundation.Enums.AvatarSize)
local CardDensity = require(Foundation.Enums.CardDensity)
local IconSize = require(Foundation.Enums.IconSize)

require(Foundation.Enums.UserPresence)

return function(a1)
    -- Line: 50
    -- upvalues: useTokens (val), CardDensity (val), React (val), Avatar (val), AvatarSize (val), Image (val)
    -- upvalues: Icon (val), IconSize (val), View (val)
    -- types: a1: table
    local v1, v2
    local v3 = useTokens()
    local Size_1200 = if a1.density ~= CardDensity.Compact then
        v3.Size.Size_1600
    else
        v3.Size.Size_1200
    local thumbnail = a1.thumbnail

    if thumbnail.type == "Avatar" then
        local createElement = React.createElement
        v2 = {userId = thumbnail.userId}
        local Large = if a1.density ~= CardDensity.Compact then
            AvatarSize.XLarge
        else
            AvatarSize.Large
        v2.size = Large
        v2.userPresence = thumbnail.userPresence
        v2.testId = ("%*--thumbnail-avatar"):format(a1.testId)
        v1 = createElement(Avatar, v2)
    elseif thumbnail.type == "Image" then
        v1 = React.createElement(
            Image,
            {
                tag = "size-full radius-medium",
                Image = thumbnail.image,
                ScaleType = Enum.ScaleType.Crop,
                testId = ("%*--thumbnail-image"):format(a1.testId),
            }
        )
    elseif thumbnail.type ~= "Icon" then
        v1 = React.createElement(
            View,
            {
                tag = "align-x-center align-y-center size-full clip",
                testId = ("%*--thumbnail-slot"):format(a1.testId),
            },
            thumbnail.children
        )
    else
        local createElement_3 = React.createElement
        v2 = {}
        local name = if typeof(thumbnail.icon) ~= "table" then
            thumbnail.icon
        else
            thumbnail.icon.name
        v2.name = name
        v2.variant = if typeof(thumbnail.icon) ~= "table" then nil else thumbnail.icon.variant
        v2.size = IconSize.Large
        v2.testId = ("%*--thumbnail-icon"):format(a1.testId)
        v1 = createElement_3(Icon, v2)
    end

    return React.createElement(
        View,
        {
            tag = "align-x-center align-y-center",
            Size = UDim2.fromOffset(Size_1200, Size_1200),
            LayoutOrder = a1.LayoutOrder,
            testId = ("%*--thumbnail"):format(a1.testId),
        },
        {Content = v1}
    )
end