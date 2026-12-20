-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.InspectAvatar.SpinnableAvatarViewport.AnimatedCallout
-- Decompile time: 10.27 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local AvatarExperienceUIKit = require(Parent.AvatarExperienceUIKit)
local View = Foundation.View
local Text = Foundation.Text
local Button = Foundation.Button
local ButtonVariant = Foundation.Enums.ButtonVariant
local InputSize = Foundation.Enums.InputSize
local ItemCardPriceLine = AvatarExperienceUIKit.ItemCardComponents.ItemCardPriceLine

require(script.Parent.Parent.AvatarSpin.PinSeparation)
require(script.Parent.Parent.AvatarSpin.CalloutItemInfo)

local u41 = UDim2.fromOffset(-1000, -1000)

local function renderLeader(a1) -- Line: 57; upvalues: React (val), View (val), u41 (val); types: a1: table
    local callout = a1.callout
    local u2 = nil
    local u3 = nil
    local u4 = nil
    local v1 = (React.joinBindings({a1.pinStates, a1.reveal})):map(function(a1)
        -- Line: 62
        -- upvalues: callout (val), u2 (ref), u3 (ref), u4 (ref)
        local v1 = a1[1][callout.id]
        local v2 = a1[2][callout.id] or 0

        if v1 == u2 and v2 == u3 then
            return u4
        end

        u2 = v1
        u3 = v2

        if v1 and not (v1.opacity <= 0) then
            local v3 = (callout.attachPoint - v1.position) * v2
            u4 = {
                midpoint = v1.position + v3 / 2,
                length = v3.Magnitude,
                rotation = math.deg((math.atan2(v3.Y, v3.X))),
                transparency = 1 - 0.8 * v2 * v1.opacity,
            }

            return u4
        end

        u4 = nil

        return nil
    end)

    return (React.createElement(
        View,
        {
            tag = "anchor-center-center",
            testId = ("InspectAvatarCalloutLeader_%*"):format(callout.id),
            backgroundStyle = v1:map(function(a1_2) -- Line: 85; upvalues: a1 (val); types: a1_2: table?
                return {
                    Color3 = a1.leaderColor,
                    Transparency = if not a1_2 then 1 else a1_2.transparency,
                }
            end),
            Position = v1:map(function(a1) -- Line: 88; upvalues: u41 (upval); types: a1: table?
                if a1 then
                    return (UDim2.fromOffset(a1.midpoint.X, a1.midpoint.Y))
                end

                return u41
            end),
            Size = v1:map(function(a1) -- Line: 91; types: a1: table?
                return UDim2.fromOffset(if not a1 then 0 else a1.length, 1)
            end),
            Rotation = v1:map(function(a1) -- Line: 94; types: a1: table?
                if a1 then
                    return a1.rotation
                end

                return 0
            end),
        }
    ))
end

local function renderCardContent(a1)
    -- Line: 100
    -- upvalues: React (val), View (val), Text (val), ItemCardPriceLine (val), Button (val), InputSize (val)
    -- upvalues: ButtonVariant (val)
    -- types: a1: table
    return React.createElement(
        View,
        {
            tag = {
                ["col gap-xxsmall padding-small radius-medium bg-over-media-0"] = true,
                ["stroke-thick stroke-action-emphasis"] = a1.isFocused,
                ["stroke-standard stroke-muted"] = not a1.isFocused,
            },
            Position = UDim2.fromOffset(3, 3),
            Size = UDim2.new(1, -6, 1, -6),
            onActivated = a1.onActivated,
            testId = ("InspectAvatarCallout_%*"):format(a1.id),
        },
        {
            Name = React.createElement(
                Text,
                {
                    tag = "size-full-0 auto-y text-label-small text-align-x-left text-truncate-end content-emphasis",
                    LayoutOrder = 1,
                    Text = a1.name,
                }
            ),
            Footer = React.createElement(
                View,
                {tag = "row align-x-right align-y-center size-full-0 auto-y", LayoutOrder = 2},
                {
                    Price = if not a1.priceLineContent then
                        nil
                    else
                        React.createElement(
                            View,
                            {tag = "fill auto-y", LayoutOrder = 1},
                            {
                                PriceLine = React.createElement(
                                    ItemCardPriceLine,
                                    {content = a1.priceLineContent}
                                ),
                            }
                        ),
                    Buy = if not a1.buyText then
                        nil
                    else
                        React.createElement(
                            Button,
                            {
                                LayoutOrder = 2,
                                testId = ("InspectAvatarCalloutBuy_%*"):format(a1.id),
                                text = a1.buyText,
                                size = InputSize.XSmall,
                                variant = ButtonVariant.Emphasis,
                                onActivated = a1.onBuy,
                            }
                        ),
                }
            ),
        }
    )
end

local function renderCard(a1)
    -- Line: 146
    -- upvalues: React (val), View (val), renderCardContent (val)
    -- types: a1: table
    local callout = a1.callout
    local v1 = callout.position + callout.size / 2
    local v2 = if a1.settledReveal ~= nil then
        nil
    else
        a1.reveal:map(function(a1) -- Line: 151; upvalues: callout (val); types: a1: table
            return a1[callout.id] or 0
        end)

    return React.createElement(
        View,
        {
            tag = "anchor-center-center",
            Position = UDim2.fromOffset(v1.X, v1.Y),
            Size = UDim2.fromOffset(callout.size.X + 6, callout.size.Y + 6),
            GroupTransparency = if not v2 then
                nil
            else
                v2:map(function(a1) -- Line: 160; types: a1: number
                    return 1 - a1
                end),
            scale = if not v2 then
                nil
            else
                v2:map(function(a1) -- Line: 165; types: a1: number
                    return a1 * 0.09999999999999998 + 0.9
                end),
            Visible = if not v2 then
                nil
            else
                v2:map(function(a1) -- Line: 170; types: a1: number
                    return a1 > 0.01
                end),
        },
        {Card = renderCardContent(callout)}
    )
end

return function(a1) -- Line: 179; upvalues: renderLeader (val), renderCard (val); types: a1: table
    if a1.settledReveal == 0 then
        return nil
    end

    if a1.layer == "leader" then
        return renderLeader(a1)
    end

    return renderCard(a1)
end