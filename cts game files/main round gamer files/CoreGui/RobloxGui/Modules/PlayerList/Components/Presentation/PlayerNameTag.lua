-- Script path: game:GetService("CoreGui").RobloxGui.Modules.PlayerList.Components.Presentation.PlayerNameTag
-- Decompile time: 10.43 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local React = require(CorePackages.Packages.React)
local t = require(CorePackages.Packages.t)
local VerifiedBadges = require(CorePackages.Workspace.Packages.VerifiedBadges)
local UserLib = require(CorePackages.Workspace.Packages.UserLib)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent.Parent
local Connection = Parent.Components.Connection
local WithLayoutValues = (require(Connection.LayoutValues)).WithLayoutValues
local usePlayerCombinedName = require(Parent.Hooks.usePlayerCombinedName)
local createShallowEqualAndTables = require(Parent.createShallowEqualAndTables)
local FFlagPlayerListReduceRerenders = require(Parent.Flags.FFlagPlayerListReduceRerenders)
local useVerifiedBadge = require(CorePackages.Workspace.Packages.UserProfiles).Hooks.useVerifiedBadge
local FFlagEnableVerifiedBadgeStore = require(CorePackages.Workspace.Packages.SharedFlags).FFlagEnableVerifiedBadgeStore
local playerInterface = require(RobloxGui.Modules.Interfaces.playerInterface)
local u79 = React.PureComponent:extend("PlayerNameTag")
u79.validateProps = t.strictInterface({
    player = playerInterface,
    isTitleEntry = t.boolean,
    isHovered = t.boolean,
    layoutOrder = t.integer,
    name = t.union(t.string, t.table),
    hasVerifiedBadge = t.optional(t.boolean),
    textStyle = t.strictInterface({
        Color = t.Color3,
        Transparency = t.number,
        StrokeColor = t.optional(t.Color3),
        StrokeTransparency = t.optional(t.number),
    }),
    textFont = t.strictInterface({
        Size = t.number,
        MinSize = t.number,
        Font = t.enum(Enum.Font),
        FontFace = t.optional(t.typeof("Font")),
    }),
})

function u79.render(a1)
    -- Line: 66
    -- upvalues: WithLayoutValues (val), FFlagEnableVerifiedBadgeStore (val), UserLib (val), React (val)
    -- upvalues: VerifiedBadges (val)
    return WithLayoutValues(function(a1_2)
        -- Line: 67
        -- upvalues: a1 (val), FFlagEnableVerifiedBadgeStore (upval), UserLib (upval), React (upval)
        -- upvalues: VerifiedBadges (upval)
        local IconUnSelectedColor = a1_2.IconUnSelectedColor

        if a1.props.isHovered then
            IconUnSelectedColor = a1_2.IconSelectedColor
        end

        local FontFace = a1.props.textFont.FontFace
        local Size = a1.props.textFont.Size
        local v1 = {}
        local PlatformName = a1.props.player.PlatformName
        local hasVerifiedBadge = if not FFlagEnableVerifiedBadgeStore then
            UserLib.Utils.isPlayerVerified(a1.props.player)
        else
            a1.props.hasVerifiedBadge

        if not a1_2.IsTenFoot or PlatformName == "" then
            v1.PlayerNameContainer = React.createElement(
                VerifiedBadges.EmojiWrapper,
                {
                    mockIsEnrolled = true,
                    emoji = if not hasVerifiedBadge then "" else VerifiedBadges.emoji.verified,
                    anchorPoint = Vector2.new(0, 0.5),
                    position = UDim2.fromScale(0, 0.5),
                    verticalAlignment = Enum.VerticalAlignment.Center,
                    automaticSize = Enum.AutomaticSize.X,
                    size = UDim2.new(0, 0, 0, Size),
                },
                {
                    PlayerName = React.createElement(
                        "TextLabel",
                        {
                            TextScaled = false,
                            BackgroundTransparency = 1,
                            AutomaticSize = Enum.AutomaticSize.X,
                            Size = UDim2.fromScale(0, 1),
                            FontFace = FontFace,
                            Text = a1.props.name,
                            TextSize = Size,
                            TextColor3 = a1.props.textStyle.Color,
                            TextTransparency = a1.props.textStyle.Transparency,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                            TextStrokeColor3 = a1.props.textStyle.StrokeColor,
                            TextStrokeTransparency = a1.props.textStyle.StrokeTransparency,
                            TextXAlignment = Enum.TextXAlignment.Left,
                        }
                    ),
                }
            )
        else
            v1.VerticalLayout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    Padding = UDim.new(0, 10),
                }
            )
            v1.PlayerPlatformName = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    LayoutOrder = 2,
                    Position = UDim2.new(0, 0, 0, 0),
                    Size = UDim2.new(1, 0, 0.35, 0),
                    TextXAlignment = Enum.TextXAlignment.Left,
                    Font = Enum.Font.SourceSans,
                    TextSize = Size,
                    TextColor3 = a1.props.textStyle.Color,
                    TextTransparency = a1.props.textStyle.Transparency,
                    TextStrokeColor3 = a1.props.textStyle.StrokeColor,
                    TextStrokeTransparency = a1.props.textStyle.StrokeTransparency,
                    Text = PlatformName,
                }
            )
            v1.RobloxNameFrame = React.createElement(
                "Frame",
                {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, 0, 0.45, 0)},
                {
                    Layout = React.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            FillDirection = Enum.FillDirection.Horizontal,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, 6),
                        }
                    ),
                    RobloxIcon = React.createElement(
                        "ImageButton",
                        {
                            BackgroundTransparency = 1,
                            Selectable = false,
                            LayoutOrder = 1,
                            Size = UDim2.new(0, 24, 0, 24),
                            Image = a1_2.RobloxIconImage,
                            ImageColor3 = IconUnSelectedColor,
                        }
                    ),
                    PlayerNameContainer = React.createElement(
                        VerifiedBadges.EmojiWrapper,
                        {
                            layoutOrder = 2,
                            mockIsEnrolled = true,
                            emoji = if not hasVerifiedBadge then "" else VerifiedBadges.emoji.verified,
                            size = UDim2.new(1, -30, 0, 0),
                            automaticSize = Enum.AutomaticSize.Y,
                            verticalAlignment = Enum.VerticalAlignment.Center,
                        },
                        {
                            PlayerName = React.createElement(
                                "TextLabel",
                                {
                                    ClipsDescendants = false,
                                    BackgroundTransparency = 1,
                                    AutomaticSize = Enum.AutomaticSize.X,
                                    Size = UDim2.fromScale(0, 1),
                                    FontFace = FontFace,
                                    Text = a1.props.name,
                                    TextSize = Size,
                                    TextColor3 = a1.props.textStyle.Color,
                                    TextTransparency = a1.props.textStyle.Transparency,
                                    TextStrokeColor3 = a1.props.textStyle.StrokeColor,
                                    TextStrokeTransparency = a1.props.textStyle.StrokeTransparency,
                                    TextTruncate = Enum.TextTruncate.AtEnd,
                                    TextXAlignment = Enum.TextXAlignment.Left,
                                }
                            ),
                        }
                    ),
                }
            )
        end

        return React.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = a1.props.layoutOrder,
                Size = a1_2.PlayerNameSize,
            },
            v1
        )
    end)
end

local function PlayerNameTagContainer(a1)
    -- Line: 185
    -- upvalues: usePlayerCombinedName (val), FFlagEnableVerifiedBadgeStore (val), useVerifiedBadge (val), React (val)
    -- upvalues: u79 (val), Cryo (val)
    -- types: a1: table
    return React.createElement(
        u79,
        Cryo.Dictionary.join(
            a1,
            {
                name = usePlayerCombinedName(tostring(a1.player.UserId), a1.player.DisplayName),
                hasVerifiedBadge = if not FFlagEnableVerifiedBadgeStore then
                    nil
                else
                    if not FFlagEnableVerifiedBadgeStore then nil else useVerifiedBadge(a1.player),
            }
        )
    )
end

if FFlagPlayerListReduceRerenders then
    return (React.memo(
        PlayerNameTagContainer,
        createShallowEqualAndTables({"textFont"})
    ))
end

return PlayerNameTagContainer