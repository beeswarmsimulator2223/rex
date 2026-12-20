-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualEvents.VirtualEvents.Components.EventActionBar
-- Decompile time: 13.99 ms

local VirtualEvents = script:FindFirstAncestor("VirtualEvents")
local React = require(VirtualEvents.Parent.React)
local Foundation = require(VirtualEvents.Parent.Foundation)
local UIBlox = require(VirtualEvents.Parent.UIBlox)
local GamePlayButton = require(VirtualEvents.Parent.GamePlayButton)
local RoactNetworking = require(VirtualEvents.Parent.RoactServiceTags).RoactNetworking
local useRoactService = require(VirtualEvents.Parent.RobloxAppHooks).useRoactService

require(VirtualEvents.Parent.VirtualEventsState)

local useExperienceSubtitle = require(VirtualEvents.Hooks.useExperienceSubtitle)
local View = Foundation.View
local Button = Foundation.Button
local ButtonSize = Foundation.Enums.ButtonSize
local ButtonVariant = Foundation.Enums.ButtonVariant
local FillBehavior = Foundation.Enums.FillBehavior
local Text = Foundation.Text
local useTokens = Foundation.Hooks.useTokens
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local usePlayButtonState = GamePlayButton.usePlayButtonState
local PlayButtonStates = GamePlayButton.PlayButtonStates

return function(a1)
    -- Line: 43
    -- upvalues: useTokens (val), useExperienceSubtitle (val), useRoactService (val), RoactNetworking (val)
    -- upvalues: usePlayButtonState (val), PlayButtonStates (val), React (val), Text (val), View (val), Button (val)
    -- upvalues: ButtonVariant (val), FillBehavior (val), ButtonSize (val), ImageSetLabel (val), Images (val)
    -- types: a1: table
    local v1
    local v2 = useTokens()
    local v3 = if not a1.universeId then nil else useExperienceSubtitle(a1.universeId)
    local v4 = usePlayButtonState(useRoactService(RoactNetworking), a1.universeId or "")
    local v5 = true

    if v4.playButtonState ~= PlayButtonStates.Playable then
        v5 = v4.playButtonState == PlayButtonStates.PlayableWithParty
    end

    local createElement = React.createElement
    local v6 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
    }
    local v7 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 16),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v8 = {BackgroundTransparency = 1, LayoutOrder = 1, Size = UDim2.new(1, 0, 0, 40)}
    local v9 = {
        Layout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
                Padding = UDim.new(0, 12),
            }
        ),
    }
    local createElement_5 = React.createElement
    local v10 = {
        Active = true,
        Size = UDim2.fromOffset(40, 40),
        BorderSizePixel = 0,
        Image = ("rbxthumb://type=GameIcon&id=%s&w=150&h=150"):format(a1.universeId),
    }
    v10[React.Event.Activated] = a1.onExperienceTileActivated
    v9.ExperienceThumbnail = createElement_5(
        "ImageButton",
        v10,
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 8)}
            ),
        }
    )
    v9.EventInfo = React.createElement(
        "Frame",
        {BackgroundTransparency = 1, LayoutOrder = 2, Size = UDim2.new(1, -52, 1, 0)},
        {
            Layout = React.createElement(
                "UIListLayout",
                {
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    FillDirection = Enum.FillDirection.Vertical,
                }
            ),
            ExperienceName = React.createElement(
                Text,
                {
                    LayoutOrder = 1,
                    TextWrapped = false,
                    Size = UDim2.fromScale(1, if not v3 then 1 else 0.5),
                    Text = a1.experienceName,
                    textStyle = v2.Color.Content.Emphasis,
                    fontStyle = v2.Typography.TitleLarge,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextTruncate = Enum.TextTruncate.SplitWord,
                }
            ),
            ExperienceSubtitle = if not v3 then
                nil
            else
                React.createElement(
                    Text,
                    {
                        LayoutOrder = 2,
                        TextWrapped = false,
                        Size = UDim2.fromScale(1, 0.5),
                        Text = v3,
                        textStyle = v2.Color.Content.Default,
                        fontStyle = v2.Typography.BodyLarge,
                        TextXAlignment = Enum.TextXAlignment.Left,
                        TextTruncate = Enum.TextTruncate.None,
                    }
                ),
        }
    )
    v7.UpperContainer = createElement_3("Frame", v8, v9)

    if not a1.ctaProps.button then
        v1 = nil
    else
        local createElement_11 = React.createElement
        v8 = {LayoutOrder = 2, size = UDim2.new(1, 0, 0, 40)}
        v8.tag = {["row gap-small wrap auto-y size-full-0"] = true, ["fill-x"] = true}
        v9 = {
            CTAButton = React.createElement(
                Button,
                {
                    text = a1.ctaProps.button.text,
                    variant = ButtonVariant[a1.ctaProps.button.variant],
                    onActivated = if not v5 then
                        function() -- Line: 132
                        end
                    else
                        a1.ctaProps.button.onActivated,
                    fillBehavior = FillBehavior.Fill,
                    size = ButtonSize.Medium,
                    isDisabled = not v5,
                }
            ),
        }
        v9.ShareButtonWrapper = if not a1.ctaProps.icon then
            nil
        else
            React.createElement(
                "Frame",
                {BackgroundTransparency = 1, Size = UDim2.fromOffset(40, 40)},
                {
                    ShareButton = React.createElement(
                        Button,
                        {
                            variant = ButtonVariant.Standard,
                            onActivated = if not v5 then
                                function() -- Line: 144
                                end
                            else
                                a1.ctaProps.icon.onActivated,
                            fillBehavior = FillBehavior.Fill,
                            size = ButtonSize.Medium,
                            isDisabled = not v5,
                        }
                    ),
                    ShareIcon = React.createElement(
                        ImageSetLabel,
                        {
                            ZIndex = 2,
                            BackgroundTransparency = 1,
                            Size = UDim2.fromOffset(32, 32),
                            Image = Images[a1.ctaProps.icon.icon],
                            Position = UDim2.fromOffset(4, 4),
                        }
                    ),
                }
            )
        v1 = createElement_11(View, v8, v9)
    end

    v7.LowerContianer = v1

    return createElement("Frame", v6, v7)
end