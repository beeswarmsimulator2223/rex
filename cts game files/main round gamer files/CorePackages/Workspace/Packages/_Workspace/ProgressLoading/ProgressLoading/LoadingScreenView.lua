-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.LoadingScreenView
-- Decompile time: 107.53 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local ContextActionService = game:GetService("ContextActionService")
local CoreGui = game:GetService("CoreGui")
local GuiService = game:GetService("GuiService")
local LocalizationService = game:GetService("LocalizationService")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)
local Roact = require(Parent.Roact)
local ExternalEventConnection = require(Parent.RoactUtils).ExternalEventConnection
local MockableProxyServices = require(Parent.MockableProxyServices)
local VerifiedBadges = require(Parent.VerifiedBadges)
local withStyle = require(Parent.UIBlox).Style.withStyle
local Responsive = require(Parent.Responsive)
local Foundation = require(Parent.Foundation)
local IconSize = Foundation.Enums.IconSize
local Loading = Foundation.Loading
local FoundationProvider = Foundation.FoundationProvider
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Localization = (require(Parent.InExperienceLocales)).Localization
local LocalizationProvider = require(Parent.Localization).LocalizationProvider
local AutoTranslateBadge = require(ProgressLoading.Components.AutoTranslateBadge)
local LoadingScreenTelemetry = require(ProgressLoading.LoadingScreenTelemetry)
local PolicyContainer = require(ProgressLoading.Components.PolicyContainer)
local ServerStatus = require(ProgressLoading.Components.ServerStatus)
local ServerStatusWithCountdown = require(ProgressLoading.Components.ServerStatusWithCountdown)
local RatingBadgeSlot = require(ProgressLoading.RatingDisplay.RatingBadgeSlot)
local Constants = require(ProgressLoading.Constants)
local u105 = Localization.new(LocalizationService.RobloxLocaleId)
local QueueExperimentation = require(Parent.SocialExperiments).QueueExperimentation
local SharedFlags = require(Parent.SharedFlags)
local FFlagLoadingScreenControlMilestones = SharedFlags.FFlagLoadingScreenControlMilestones
local FFlagLoadingScreenRatingBadge = SharedFlags.FFlagLoadingScreenRatingBadge
local Constants_2 = require(ProgressLoading.LoadingScreenMilestones.Constants)
local LOADING_SCREEN_DISPLAY_ORDER = Constants.LOADING_SCREEN_DISPLAY_ORDER
local u123 = Vector2.new(768, 432)
local u128 = Color3.fromRGB(101, 102, 104)
local u129 = {
    MOBILE_PORTRAIT = {TOP = 44, BOTTOM = 44, LEFT = 24, RIGHT = 24},
    MOBILE_LANDSCAPE = {TOP = 24, BOTTOM = 24, LEFT = 44, RIGHT = 44},
    DESKTOP = {TOP = 24, BOTTOM = 24, LEFT = 24, RIGHT = 24},
    CONSOLE = {TOP = 64, BOTTOM = 64, LEFT = 64, RIGHT = 64},
}
local u138 = require(Parent.AppCommonLib).isTenFootInterface()
local Platform = UserInputService:GetPlatform()
local u146 = true

if Platform ~= Enum.Platform.IOS then
    u146 = Platform == Enum.Platform.Android
end

local u147 = {150, 256}
local u150 = nil
local u151 = 0
local u152 = (1 / 0)

local function getPadding(a1) -- Line: 101; upvalues: u146 (val), u129 (val), u138 (val)
    if u146 then
        return a1 and u129.MOBILE_PORTRAIT or u129.MOBILE_LANDSCAPE
    end

    if u138 then
        return u129.CONSOLE
    end

    return u129.DESKTOP
end

local function lerp(a1, a2) -- Line: 111
    if type(a1) == "table" and #a1 >= 2 then
        local v1 = math.clamp(a2, 0, 1)
        return a1[1] * (1 - v1) + a1[2] * v1
    end

    return 0
end

local u158 = {}

function u158.FadeIn(a1, a2, a3, a4) -- Line: 120
    local v1, v2
    local v3 = {1, 1}
    local v4 = {1, 0}
    local v5 = {1, 0.2}

    if not (a1 <= 0.6) then
        a3.iconTransparency(if type(v4) ~= "table" or not (#v4 >= 2) then 0 else v4[1] * 0 + v4[2] * 1)
        a3.iconSize(if type(v3) ~= "table" or not (#v3 >= 2) then 0 else v3[1] * 0 + v3[2] * 1)
        a3.infoFrameTransparency(if type(v5) ~= "table" or not (#v5 >= 2) then 0 else v5[1] * 0 + v5[2] * 1)
        a3.thumbnailTransparency(if type(v4) ~= "table" or not (#v4 >= 2) then 0 else v4[1] * 0 + v4[2] * 1)
        a3.placeTextTransparency(if type(v4) ~= "table" or not (#v4 >= 2) then 0 else v4[1] * 0 + v4[2] * 1)
        a3.placeTextSize(if type(v3) ~= "table" or not (#v3 >= 2) then 0 else v3[1] * 0 + v3[2] * 1)
        a3.creatorTextTransparency(if type(v4) ~= "table" or not (#v4 >= 2) then 0 else v4[1] * 0 + v4[2] * 1)
        a3.creatorTextSize(if type(v3) ~= "table" or not (#v3 >= 2) then 0 else v3[1] * 0 + v3[2] * 1)
        a4()

        return
    end

    local v6 = a1 / 0.6
    local iconTransparency = a3.iconTransparency

    if type(v4) ~= "table" or not (#v4 >= 2) then
        v2 = 0
    else
        v1 = math.clamp(v6, 0, 1)
        v2 = v4[1] * (1 - v1) + v4[2] * v1
    end

    iconTransparency(v2)

    local iconSize = a3.iconSize

    if type(v3) ~= "table" or not (#v3 >= 2) then
        v2 = 0
    else
        v1 = math.clamp(v6, 0, 1)
        v2 = v3[1] * (1 - v1) + v3[2] * v1
    end

    iconSize(v2)

    local infoFrameTransparency = a3.infoFrameTransparency

    if type(v5) ~= "table" or not (#v5 >= 2) then
        v2 = 0
    else
        v1 = math.clamp(v6, 0, 1)
        v2 = v5[1] * (1 - v1) + v5[2] * v1
    end

    infoFrameTransparency(v2)

    local thumbnailTransparency = a3.thumbnailTransparency

    if type(v4) ~= "table" or not (#v4 >= 2) then
        v2 = 0
    else
        v1 = math.clamp(v6, 0, 1)
        v2 = v4[1] * (1 - v1) + v4[2] * v1
    end

    thumbnailTransparency(v2)

    local placeTextTransparency = a3.placeTextTransparency

    if type(v4) ~= "table" or not (#v4 >= 2) then
        v2 = 0
    else
        v1 = math.clamp(v6, 0, 1)
        v2 = v4[1] * (1 - v1) + v4[2] * v1
    end

    placeTextTransparency(v2)

    local placeTextSize = a3.placeTextSize

    if type(v3) ~= "table" or not (#v3 >= 2) then
        v2 = 0
    else
        v1 = math.clamp(v6, 0, 1)
        v2 = v3[1] * (1 - v1) + v3[2] * v1
    end

    placeTextSize(v2)

    local creatorTextTransparency = a3.creatorTextTransparency

    if type(v4) ~= "table" or not (#v4 >= 2) then
        v2 = 0
    else
        v1 = math.clamp(v6, 0, 1)
        v2 = v4[1] * (1 - v1) + v4[2] * v1
    end

    creatorTextTransparency(v2)

    local creatorTextSize = a3.creatorTextSize

    if type(v3) ~= "table" or not (#v3 >= 2) then
        v2 = 0
    else
        v1 = math.clamp(v6, 0, 1)
        v2 = v3[1] * (1 - v1) + v3[2] * v1
    end

    creatorTextSize(v2)
end

function u158.FadeOut(a1, a2, a3, a4) -- Line: 149; upvalues: Constants (val), RunService (val)
    local v1, v2
    local LOADING_SCREEN_FADE_OUT_SECONDS = Constants.LOADING_SCREEN_FADE_OUT_SECONDS
    local v3 = {1, 0.6}
    local v4 = {0, 1}
    local v5 = {0.2, 1}

    if not (a1 <= LOADING_SCREEN_FADE_OUT_SECONDS) then
        RunService:SetRobloxGuiFocused(false)
        a3.iconTransparency(if type(v4) ~= "table" or not (#v4 >= 2) then 0 else v4[1] * 0 + v4[2] * 1)
        a3.iconSize(if type(v3) ~= "table" or not (#v3 >= 2) then 0 else v3[1] * 0 + v3[2] * 1)
        a3.infoFrameTransparency(if type(v5) ~= "table" or not (#v5 >= 2) then 0 else v5[1] * 0 + v5[2] * 1)
        a3.thumbnailTransparency(if type(v4) ~= "table" or not (#v4 >= 2) then 0 else v4[1] * 0 + v4[2] * 1)
        a3.placeTextTransparency(if type(v4) ~= "table" or not (#v4 >= 2) then 0 else v4[1] * 0 + v4[2] * 1)
        a3.placeTextSize(if type(v3) ~= "table" or not (#v3 >= 2) then 0 else v3[1] * 0 + v3[2] * 1)
        a3.creatorTextTransparency(if type(v4) ~= "table" or not (#v4 >= 2) then 0 else v4[1] * 0 + v4[2] * 1)
        a3.creatorTextSize(if type(v3) ~= "table" or not (#v3 >= 2) then 0 else v3[1] * 0 + v3[2] * 1)
        a4()

        return
    end

    local v6 = a1 / LOADING_SCREEN_FADE_OUT_SECONDS
    local iconTransparency = a3.iconTransparency

    if type(v4) ~= "table" or not (#v4 >= 2) then
        v1 = 0
    else
        v2 = math.clamp(v6, 0, 1)
        v1 = v4[1] * (1 - v2) + v4[2] * v2
    end

    iconTransparency(v1)

    local iconSize = a3.iconSize

    if type(v3) ~= "table" or not (#v3 >= 2) then
        v1 = 0
    else
        v2 = math.clamp(v6, 0, 1)
        v1 = v3[1] * (1 - v2) + v3[2] * v2
    end

    iconSize(v1)

    local infoFrameTransparency = a3.infoFrameTransparency

    if type(v5) ~= "table" or not (#v5 >= 2) then
        v1 = 0
    else
        v2 = math.clamp(v6, 0, 1)
        v1 = v5[1] * (1 - v2) + v5[2] * v2
    end

    infoFrameTransparency(v1)

    local thumbnailTransparency = a3.thumbnailTransparency

    if type(v4) ~= "table" or not (#v4 >= 2) then
        v1 = 0
    else
        v2 = math.clamp(v6, 0, 1)
        v1 = v4[1] * (1 - v2) + v4[2] * v2
    end

    thumbnailTransparency(v1)

    local placeTextTransparency = a3.placeTextTransparency

    if type(v4) ~= "table" or not (#v4 >= 2) then
        v1 = 0
    else
        v2 = math.clamp(v6, 0, 1)
        v1 = v4[1] * (1 - v2) + v4[2] * v2
    end

    placeTextTransparency(v1)

    local placeTextSize = a3.placeTextSize

    if type(v3) ~= "table" or not (#v3 >= 2) then
        v1 = 0
    else
        v2 = math.clamp(v6, 0, 1)
        v1 = v3[1] * (1 - v2) + v3[2] * v2
    end

    placeTextSize(v1)

    local creatorTextTransparency = a3.creatorTextTransparency

    if type(v4) ~= "table" or not (#v4 >= 2) then
        v1 = 0
    else
        v2 = math.clamp(v6, 0, 1)
        v1 = v4[1] * (1 - v2) + v4[2] * v2
    end

    creatorTextTransparency(v1)

    local creatorTextSize = a3.creatorTextSize

    if type(v3) ~= "table" or not (#v3 >= 2) then
        v1 = 0
    else
        v2 = math.clamp(v6, 0, 1)
        v1 = v3[1] * (1 - v2) + v3[2] * v2
    end

    creatorTextSize(v1)
end

local function disconnectAndCloseHealthStat() -- Line: 182; upvalues: u150 (ref), GuiService (val)
    if u150 then
        u150:disconnect()

        u150 = nil
        GuiService:CloseStatsBasedOnInputString("ConnectionHealth")
    end
end

local v1 = Roact.Component:extend("LoadingScreenView")

function v1:playAnimation(a2, a3, a4) -- Line: 193; upvalues: MockableProxyServices (val)
    self.animationStartTime = tick()
    self.animationFunction = a2

    if not self.renderSteppedConnection then
        self.renderSteppedConnection = MockableProxyServices.RunService.RenderStepped:Connect(function()
            -- Line: 198
            -- upvalues: self (val), a3 (val), a4 (val)
            self.animationFunction(
                tick() - self.animationStartTime,
                a3,
                self.updateBindings,
                function() -- Line: 199; upvalues: self (upval), a4 (upval)
                    self:stopAnimation()

                    if a4 then
                        a4()
                    end
                end
            )
        end)
    end
end

function v1:stopAnimation() -- Line: 209
    if self.renderSteppedConnection then
        self.renderSteppedConnection:Disconnect()

        self.renderSteppedConnection = nil
    end
end

function v1:renderBackground(a2)
    -- Line: 216
    -- upvalues: Roact (val), LOADING_SCREEN_DISPLAY_ORDER (val), ExternalEventConnection (val), RunService (val)
    local thumbnailScaledWidth = self.state.thumbnailScaledWidth
    local thumbnailScaledHeight = self.state.thumbnailScaledHeight
    local thumbnailPositionX = self.state.thumbnailPositionX
    local v1 = ""

    if self.props.placeId and 0 < self.props.placeId then
        v1 = ("rbxthumb://type=GameThumbnail&id=%d&w=768&h=432"):format(self.props.placeId)
    end

    local ReducedMotion = a2.Settings.ReducedMotion
    local createElement = Roact.createElement
    local v2 = {IgnoreGuiInset = true}
    local displayOrder = self.props.displayOrder or LOADING_SCREEN_DISPLAY_ORDER
    v2.DisplayOrder = displayOrder
    v2.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {Name = "BackgroundFrame"}
    v4[Roact.Change.AbsoluteSize] = self.onAbsoluteSizeChange
    v4.BackgroundColor3 = a2.Theme.BackgroundUIDefault.Color
    v4.BackgroundTransparency = 0
    v4.BorderSizePixel = 0
    v4.Size = UDim2.fromScale(1, 1)
    v4.Position = UDim2.fromScale(0.5, 0.5)
    v4.AnchorPoint = Vector2.new(0.5, 0.5)
    v4.Active = true
    v3[1] = createElement_2(
        "Frame",
        v4,
        {
            ThumbnailImage = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    Image = v1,
                    AnchorPoint = Vector2.new(0.5, 0.5),
                    Position = UDim2.fromScale(thumbnailPositionX, 0.5),
                    Size = UDim2.fromOffset(thumbnailScaledWidth, thumbnailScaledHeight),
                    ImageTransparency = self.bindings.thumbnailTransparency,
                }
            ),
            renderStepped = not ReducedMotion
                and Roact.createElement(
                    ExternalEventConnection,
                    {
                        event = RunService.RenderStepped,
                        callback = self.renderBackgroundSteppedCallback,
                    }
                ),
        }
    )

    return createElement("ScreenGui", v2, v3)
end

function v1.showConnnectionHealthDebugMenu(a1, a2)
    -- Line: 258
    -- upvalues: u151 (ref), u152 (ref), u146 (val), GuiService (val)
    if u151 == 0 then
        u151 = 1
        u152 = tick()

        return
    end

    if u146 and tick() - u152 <= 0.5 then
        GuiService:ShowStatsBasedOnInputString("ConnectionHealth")
    end

    u151 = 0
    u152 = (1 / 0)
end

function v1:renderPlaceIcon(a2)
    -- Line: 275
    -- upvalues: Roact (val), u128 (val), ExternalEventConnection (val), RunService (val)
    local shimPos = self.state.shimPos
    local v1 = self.bindings.iconTransparency:getValue()
    local v2 = ""

    if self.props.universeId and 0 < self.props.universeId then
        v2 = ("rbxthumb://type=GameIcon&id=%d&w=256&h=256"):format(self.props.universeId)
    end

    local ReducedMotion = a2.Settings.ReducedMotion
    local createElement = Roact.createElement
    local v3 = {
        Name = "IconFrame",
        BorderSizePixel = 0,
        Active = true,
        BackgroundTransparency = self.bindings.iconTransparency,
        BackgroundColor3 = u128,
        Size = self.bindings.iconSize,
        Position = UDim2.fromScale(0.5, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
    }
    local v4 = {}
    local v5 = not ReducedMotion

    if v5 then
        local v6, v7, v8
        local createElement_2 = Roact.createElement
        local v9 = {
            BackgroundTransparency = 0,
            ZIndex = 2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            BackgroundColor3 = Color3.new(1, 1, 1),
        }
        local v10 = {Corner = Roact.createElement("UICorner")}
        local createElement_3 = Roact.createElement
        local v11 = {
            Rotation = 25,
            Color = ColorSequence.new({
                ColorSequenceKeypoint.new(0, Color3.new(0.5, 0.5, 0.5)),
                ColorSequenceKeypoint.new(0.5, Color3.new(1, 1, 1)),
                (ColorSequenceKeypoint.new(1, Color3.new(0.5, 0.5, 0.5))),
            }),
        }
        local new_2 = NumberSequence.new
        local v12 = {}
        local new_3 = NumberSequenceKeypoint.new
        local v13 = {0.7, 1}

        if type(v13) ~= "table" or not (#v13 >= 2) then
            v6 = 0
        else
            v7 = math.clamp(v1, 0, 1)
            v6 = v13[1] * (1 - v7) + v13[2] * v7
        end

        local v14 = new_3(0, v6)
        local new_4 = NumberSequenceKeypoint.new
        v7 = {0.3, 1}

        if type(v7) ~= "table" or not (#v7 >= 2) then
            v13 = 0
        else
            v8 = math.clamp(v1, 0, 1)
            v13 = v7[1] * (1 - v8) + v7[2] * v8
        end

        local v15 = new_4(0.5, v13)
        local new_5 = NumberSequenceKeypoint.new
        v8 = {0.7, 1}

        if type(v8) ~= "table" or not (#v8 >= 2) then
            v7 = 0
        else
            local v16 = math.clamp(v1, 0, 1)
            v7 = v8[1] * (1 - v16) + v8[2] * v16
        end

        v12[1] = v14
        v12[2] = v15
        v12[3] = new_5(1, v7)
        v11.Transparency = new_2(v12)
        v11.Offset = Vector2.new(shimPos, 0)
        v10.Gradient = createElement_3("UIGradient", v11)
        v10.renderStepped = Roact.createElement(
            ExternalEventConnection,
            {event = RunService.RenderStepped, callback = self.renderShimmerCallback}
        )
        v5 = createElement_2("Frame", v9, v10)
    end

    v4.LoadingOverlay = v5
    v4.GameIconImage = Roact.createElement(
        "ImageLabel",
        {
            BackgroundTransparency = 1,
            Image = v2,
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Size = UDim2.fromScale(1, 1),
            ImageTransparency = self.bindings.iconTransparency,
        },
        {Corner = Roact.createElement("UICorner")}
    )
    v4.Corner = Roact.createElement("UICorner")

    return createElement("Frame", v3, v4)
end

function v1:renderInfoFrame(a2)
    -- Line: 336
    -- upvalues: VerifiedBadges (val), u147 (val), Roact (val), normalizeFontFace (val), u146 (val)
    local productInfo = self.props.productInfo
    local Name = productInfo and productInfo.Name or ""
    local Name_2 = productInfo and productInfo.Creator.Name or ""

    if productInfo and productInfo.Creator.HasVerifiedBadge then
        Name_2 = VerifiedBadges.appendVerifiedBadge(Name_2)
    end

    local v1 = math.clamp(math.max(self.state.absoluteSize.X, self.state.absoluteSize.Y) / 1024 * u147[1], u147[1], u147[2])
    local createElement = Roact.createElement
    local v2 = {
        Name = "InfoFrame",
        BackgroundColor3 = a2.Theme.BackgroundMuted.Color,
        BackgroundTransparency = self.bindings.infoFrameTransparency,
        BorderSizePixel = 0,
        AnchorPoint = Vector2.new(0.5, 0.5),
        AutomaticSize = Enum.AutomaticSize.Y,
        Position = UDim2.fromScale(0.5, 0.5),
    }
    local v3 = self.isPortrait and UDim2.fromScale(1, 0) or UDim2.fromScale(0.6, 0)
    v2.Size = v3
    v2.Active = true

    v2[Roact.Change.AbsoluteSize] = function(a1) -- Line: 359; upvalues: self (val)
        self.updateBindings.updateInfoFrameAbsoluteSize(a1.AbsoluteSize)
    end

    return createElement(
        "Frame",
        v2,
        {
            PlaceIcon = self:renderPlaceIcon(a2),
            TextLayoutFrame = Roact.createElement(
                "Frame",
                {
                    Name = "TextLayout",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = true,
                    BackgroundColor3 = a2.Theme.BackgroundMuted.Color,
                    AnchorPoint = Vector2.new(0.5, 0),
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Position = UDim2.new(0.5, 0, 0, v1 / 2),
                    Size = UDim2.fromScale(1, 0),
                },
                {
                    PlaceLabel = Roact.createElement(
                        "TextLabel",
                        {
                            Name = "PlaceLabel",
                            BackgroundTransparency = 1,
                            TextScaled = false,
                            TextWrapped = true,
                            TextStrokeTransparency = 1,
                            ZIndex = 2,
                            LayoutOrder = 1,
                            RichText = false,
                            TextTransparency = self.bindings.placeTextTransparency,
                            Size = UDim2.fromScale(0.8, 0),
                            AnchorPoint = Vector2.new(0.5, 0),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            FontFace = normalizeFontFace(a2.Tokens.Typography.HeadingLarge.Font),
                            TextSize = self.bindings.placeTextSize,
                            TextColor3 = a2.Theme.TextEmphasis.Color,
                            Text = Name,
                            TextXAlignment = Enum.TextXAlignment.Center,
                            TextYAlignment = Enum.TextYAlignment.Center,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                        }
                    ),
                    CreatorLabel = Roact.createElement(
                        "TextLabel",
                        {
                            Name = "CreatorLabel",
                            BackgroundTransparency = 1,
                            TextWrapped = true,
                            TextScaled = false,
                            TextStrokeTransparency = 1,
                            ZIndex = 2,
                            LayoutOrder = 2,
                            RichText = false,
                            TextTransparency = self.bindings.creatorTextTransparency,
                            Size = UDim2.fromScale(0.6, 0),
                            AnchorPoint = Vector2.new(0.5, 1),
                            AutomaticSize = Enum.AutomaticSize.Y,
                            FontFace = normalizeFontFace(a2.Tokens.Typography.BodySmall.Font),
                            TextSize = self.bindings.creatorTextSize,
                            TextColor3 = a2.Theme.TextDefault.Color,
                            Text = Name_2,
                            TextXAlignment = Enum.TextXAlignment.Center,
                            TextYAlignment = Enum.TextYAlignment.Center,
                            TextTruncate = Enum.TextTruncate.AtEnd,
                        }
                    ),
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Center,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            Padding = UDim.new(0, if not u146 then 36 else 12),
                        }
                    ),
                    Padding = Roact.createElement(
                        "UIPadding",
                        {
                            PaddingTop = UDim.new(0, if not u146 then 36 else 12),
                            PaddingBottom = UDim.new(0, if not u146 then 36 else 12),
                        }
                    ),
                }
            ),
            Corner = Roact.createElement("UICorner"),
        }
    )
end

function v1:renderMain(a2)
    -- Line: 432
    -- upvalues: u146 (val), u129 (val), u138 (val), Roact (val), LOADING_SCREEN_DISPLAY_ORDER (val), Loading (val)
    -- upvalues: IconSize (val), FFlagLoadingScreenRatingBadge (val)
    local isPortrait = self.isPortrait
    local MOBILE_PORTRAIT = if not u146 then
        if not u138 then u129.DESKTOP else u129.CONSOLE
    else
        isPortrait and u129.MOBILE_PORTRAIT or u129.MOBILE_LANDSCAPE
    local ReducedMotion = a2.Settings.ReducedMotion
    local createElement = Roact.createElement
    local v1 = {IgnoreGuiInset = true, OnTopOfCoreBlur = true}
    local displayOrder = self.props.displayOrder or LOADING_SCREEN_DISPLAY_ORDER
    v1.DisplayOrder = displayOrder + 1
    v1.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {
        BackgroundTransparency = 0,
        BorderSizePixel = 0,
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.fromScale(0.5, 0.5),
        AnchorPoint = Vector2.new(0.5, 0.5),
    }
    local v4 = {
        Gradient = Roact.createElement(
            "UIGradient",
            {
                Rotation = 90,
                Color = ColorSequence.new({
                    ColorSequenceKeypoint.new(0, Color3.new(0, 0, 0)),
                    ColorSequenceKeypoint.new(0.5, Color3.new(0, 0, 0)),
                    (ColorSequenceKeypoint.new(1, Color3.new(0, 0, 0))),
                }),
                Transparency = NumberSequence.new({
                    NumberSequenceKeypoint.new(0, 1),
                    NumberSequenceKeypoint.new(0.5, 1),
                    (NumberSequenceKeypoint.new(1, 0.5)),
                }),
            }
        ),
    }
    v4.Spinner = ReducedMotion
        and Roact.createElement(
            "Frame",
            {
                BackgroundTransparency = 1,
                ZIndex = 20,
                Size = UDim2.fromScale(1, 1),
                BackgroundColor3 = Color3.new(1, 1, 1),
            },
            {
                Roact.createElement(
                    Loading,
                    {
                        size = IconSize.Medium,
                        Position = UDim2.new(1, 0, 1, 0),
                        AnchorPoint = Vector2.new(1, 1),
                    }
                ),
            }
        )
    v4.infoFrame = self:renderInfoFrame(a2)
    v4.AutoTranslate = self:renderAutoTranslate()
    v4.serverFrame = if self.isQueueTreatmentEnabled then nil else self:renderServerFrame(a2)
    v4.policyContainer = if not self.isQueueTreatmentEnabled then nil else self:renderPolicyContainer()
    v4.serverStatusContainer = if not self.isQueueTreatmentEnabled then nil else self:renderServerStatus()
    v4.ratingBadge = if not FFlagLoadingScreenRatingBadge then
        nil
    else
        if not self.isQueueTreatmentEnabled then nil else self:renderRatingBadge()
    v4.closeBtn = self:renderCloseBtn(a2)
    v4.gamepadCancelBtn = self:renderGamepadCancelBtn(a2)
    v4.Padding = Roact.createElement(
        "UIPadding",
        {
            PaddingLeft = UDim.new(0, MOBILE_PORTRAIT.LEFT),
            PaddingRight = UDim.new(0, MOBILE_PORTRAIT.RIGHT),
            PaddingTop = UDim.new(0, MOBILE_PORTRAIT.TOP),
            PaddingBottom = UDim.new(0, MOBILE_PORTRAIT.BOTTOM),
        }
    )
    v2.DarkGradient = createElement_2("Frame", v3, v4)

    return createElement("ScreenGui", v1, v2)
end

function v1:renderCloseBtn(a2) -- Line: 494; upvalues: Responsive (val), Roact (val)
    if self.props.preferredInputRef.current ~= Responsive.Input.Directional
        and not self.state.showCloseBtn
        and 5 < tick() - self.startTime then
        self:setState({showCloseBtn = true})
    end

    local showCloseBtn = self.state.showCloseBtn

    if showCloseBtn then
        local createElement = Roact.createElement
        local v1 = {
            Name = "CloseButton",
            Image = "rbxasset://textures/loading/cancelButton.png",
            ImageTransparency = 0,
            BackgroundTransparency = 1,
            Position = UDim2.fromOffset(0, 0),
            Size = UDim2.fromOffset(if not self.isQueueTreatmentEnabled then 32 else 32, if not self.isQueueTreatmentEnabled then 32 else 32),
            Active = false,
            ZIndex = 10,
        }

        v1[Roact.Event.MouseButton1Click] = function() -- Line: 517; upvalues: self (val)
            if self.props.onCloseButtonActivated then
                self.props.onCloseButtonActivated()
            end
        end

        showCloseBtn = createElement("ImageButton", v1)
    end

    return showCloseBtn
end

function v1:renderServerFrame(a2)
    -- Line: 525
    -- upvalues: u138 (val), Roact (val), FFlagLoadingScreenRatingBadge (val), normalizeFontFace (val), u105 (val)
    -- upvalues: CoreGui (val)
    local v1, v2
    local serverStatusText = self.state.serverStatusText
    local isSubjectToChinaPolicies = self.props.isSubjectToChinaPolicies
    local v3 = if not u138 then 12 else 16
    local v4 = if not u138 then 12 else 16
    local createElement = Roact.createElement
    local v5 = {
        Name = "ServerFrame",
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Active = true,
        AnchorPoint = Vector2.new(0.5, 1),
        Position = UDim2.fromScale(0.5, 1),
        Size = UDim2.new(1, -48, 0.2, 0),
    }
    local v6 = {
        Layout = if not FFlagLoadingScreenRatingBadge then
            nil
        else
            Roact.createElement(
                "UIListLayout",
                {
                    HorizontalAlignment = Enum.HorizontalAlignment.Center,
                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 8),
                }
            ),
        ratingBadge = if not FFlagLoadingScreenRatingBadge then nil else self:renderRatingBadge(),
    }
    local v7 = isSubjectToChinaPolicies

    if v7 then
        local createElement_3 = Roact.createElement
        v1 = {
            Name = "PolicyLabel",
            BackgroundTransparency = 1,
            TextWrapped = true,
            TextScaled = false,
            TextStrokeTransparency = 1,
            ZIndex = 2,
        }
        v2 = if not FFlagLoadingScreenRatingBadge then
            UDim2.new(1, 0, 0, 2 * v4)
        else
            UDim2.fromScale(1, 0)
        v1.Size = v2
        v1.AutomaticSize = if not FFlagLoadingScreenRatingBadge then nil else Enum.AutomaticSize.Y
        v1.LayoutOrder = if not FFlagLoadingScreenRatingBadge then nil else 1
        v1.Position = UDim2.new(0, 0, 1, -4 * v3 - 2 * v4)
        v1.FontFace = normalizeFontFace(a2.Tokens.Typography.CaptionSmall.Font)
        v1.TextSize = v4
        v1.TextColor3 = a2.Theme.TextDefault.Color
        v1.Text = u105:Format("Authentication.Login.WeChat.AntiAddictionText")
        v1.TextXAlignment = Enum.TextXAlignment.Center
        v1.TextYAlignment = Enum.TextYAlignment.Center
        v7 = createElement_3("TextLabel", v1)
    end

    v6.PolicyLabel = v7
    local createElement_4 = Roact.createElement
    v1 = {}
    v1.Name = "JoinText"
    v1.BackgroundTransparency = 1
    v2 = if not FFlagLoadingScreenRatingBadge then
        UDim2.new(1, 0, 0, 4 * v3)
    else
        UDim2.fromScale(1, 0)
    v1.Size = v2
    v1.AutomaticSize = if not FFlagLoadingScreenRatingBadge then nil else Enum.AutomaticSize.Y
    v1.LayoutOrder = if not FFlagLoadingScreenRatingBadge then nil else 3
    v1.Position = UDim2.new(0, 0, 1, -2 * v3)
    v1.FontFace = normalizeFontFace(a2.Tokens.Typography.CaptionSmall.Font)
    v1.TextSize = v3
    v1.TextWrapped = true
    v1.TextScaled = false
    v1.TextColor3 = a2.Theme.TextDefault.Color
    v1.TextStrokeTransparency = 1
    v1.Text = serverStatusText
    v1.TextXAlignment = Enum.TextXAlignment.Center
    v1.TextYAlignment = Enum.TextYAlignment.Center
    v1.ZIndex = 2
    v1.RootLocalizationTable = CoreGui:FindFirstChild("CoreScriptLocalization")
    local InputBegan = Roact.Event.InputBegan
    v1[InputBegan] = not self.props.isSubjectToChinaPolicies
        and self.showConnnectionHealthDebugMenu
        or nil
    v6.JoinServerLabel = createElement_4("TextLabel", v1)

    return createElement("Frame", v5, v6)
end

function v1:renderGamepadCancelBtn(a2)
    -- Line: 595
    -- upvalues: Responsive (val), Roact (val), normalizeFontFace (val), u105 (val)
    local v1 = false

    if self.props.preferredInputRef.current == Responsive.Input.Directional then
        v1 = not self.state.gamepadCancelPressed
            and Roact.createElement(
                "Frame",
                {
                    Name = "GamepadCancelFrame",
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Active = true,
                    AnchorPoint = Vector2.new(0, 1),
                    Position = UDim2.fromScale(0, 1),
                    Size = UDim2.fromOffset(150, 48),
                },
                {
                    CancelIcon = Roact.createElement(
                        "ImageLabel",
                        {
                            Name = "GamepadCancel",
                            Image = "rbxasset://textures/ui/Controls/DesignSystem/ButtonB@2x.png",
                            BackgroundTransparency = 1,
                            Active = false,
                            ZIndex = 10,
                            LayoutOrder = 0,
                            Size = UDim2.fromOffset(24, 24),
                        }
                    ),
                    CancelLabel = Roact.createElement(
                        "TextLabel",
                        {
                            Name = "CancelText",
                            BackgroundTransparency = 1,
                            TextSize = 24,
                            TextWrapped = true,
                            TextStrokeTransparency = 1,
                            ZIndex = 2,
                            LayoutOrder = 1,
                            Size = UDim2.fromScale(1, 1),
                            FontFace = normalizeFontFace(a2.Tokens.Typography.TitleLarge.Font),
                            TextColor3 = a2.Theme.TextEmphasis.Color,
                            Text = u105:Format("CoreScripts.TopBar.Back"),
                            TextXAlignment = Enum.TextXAlignment.Left,
                            TextYAlignment = Enum.TextYAlignment.Center,
                        }
                    ),
                    UIListLayout = Roact.createElement(
                        "UIListLayout",
                        {
                            SortOrder = Enum.SortOrder.LayoutOrder,
                            HorizontalAlignment = Enum.HorizontalAlignment.Left,
                            VerticalAlignment = Enum.VerticalAlignment.Center,
                            FillDirection = Enum.FillDirection.Horizontal,
                            Padding = UDim.new(0, 5),
                        }
                    ),
                }
            )
    end

    return v1
end

function v1.init(a1)
    -- Line: 641
    -- upvalues: u123 (val), u138 (val), QueueExperimentation (val), Roact (val), u147 (val), u146 (val)
    -- upvalues: GuiService (val), ContextActionService (val)
    a1.thumbnailMoveSpd = 0.05
    a1.fadeinComplete = false
    a1.isPortrait = false
    a1.startTime = tick()
    a1.fadeOutTriggered = false
    a1.numberOfTaps = 0
    a1.lastTapTime = (1 / 0)

    a1:setState({
        visible = true,
        thumbnailPositionX = 0.5,
        shimPos = 0,
        serverStatusText = "",
        showCloseBtn = false,
        gamepadCancelPressed = false,
        absoluteSize = Vector2.new(0, 0),
        thumbnailScaledWidth = u123.x,
        thumbnailScaledHeight = u123.y,
        showTenFootCancelBtn = u138,
    })

    a1.isQueueTreatmentEnabled = if QueueExperimentation.getIsJoinNewServerButtonEnabled() then
        0 < a1.props.placeId
    else
        QueueExperimentation.getIsAutoJoinNewServerEnabled() and 0 < a1.props.placeId

    function a1.onAbsoluteSizeChange(a1_2) -- Line: 671; upvalues: a1 (val)
        a1:setState({absoluteSize = a1_2.AbsoluteSize})

        a1.isPortrait = a1_2.AbsoluteSize.X < a1_2.AbsoluteSize.Y
        a1.updateBindings.iconSize(1)
    end

    local v1, v2 = Roact.createBinding(1)
    local v3, v4 = Roact.createBinding(1)
    local v5, v6 = Roact.createBinding(0)
    local v7, v8 = Roact.createBinding(1)
    local v9, v10 = Roact.createBinding(0)
    local v11, v12 = Roact.createBinding(1)
    local v13, v14 = Roact.createBinding(0)
    local v15, v16 = Roact.createBinding(1)
    local v17, v18 = Roact.createBinding(Vector2.new(0, 0))
    a1.bindings = {
        thumbnailTransparency = v1,
        iconTransparency = v3,
        iconSize = v5:map(function(a1_2) -- Line: 693; upvalues: a1 (val), u147 (upval)
            local v1 = math.clamp(math.max(a1.state.absoluteSize.X, a1.state.absoluteSize.Y) / 1024 * u147[1], u147[1], u147[2])
            return UDim2.fromOffset(v1 * a1_2, v1 * a1_2)
        end),
        placeTextTransparency = v7,
        placeTextSize = v9:map(function(a1) -- Line: 699; upvalues: u146 (upval)
            return (if not u146 then 36 else 20) * a1
        end),
        creatorTextTransparency = v11,
        creatorTextSize = v13:map(function(a1) -- Line: 703
            return 20 * a1
        end),
        infoFrameTransparency = v15,
        infoFrameAbsoluteSize = v17,
    }
    a1.updateBindings = {
        thumbnailTransparency = v2,
        iconTransparency = v4,
        iconSize = v6,
        placeTextTransparency = v8,
        placeTextSize = v10,
        creatorTextTransparency = v12,
        creatorTextSize = v14,
        infoFrameTransparency = v16,
        updateInfoFrameAbsoluteSize = v18,
    }

    function a1.renderBackgroundSteppedCallback(a1_2) -- Line: 723; upvalues: a1 (val), u123 (upval)
        local absoluteSize = a1.state.absoluteSize
        local v1 = absoluteSize.x * 1.5
        local y = v1 / u123.x * u123.y

        if y < absoluteSize.y then
            v1 = absoluteSize.y / u123.y * u123.x
            y = absoluteSize.y
        end

        local v2 = v1 / absoluteSize.x / 2
        local v3 = math.max(v2, 1 - v2)
        local v4 = math.min(v2, 1 - v2)
        local v5 = a1.state.thumbnailPositionX + a1.thumbnailMoveSpd * a1_2

        if v3 <= v5 or v5 <= v4 then
            a1.thumbnailMoveSpd = -a1.thumbnailMoveSpd
            v5 = math.clamp(v5, v4, v3)
        end

        a1:setState({thumbnailPositionX = v5, thumbnailScaledHeight = y, thumbnailScaledWidth = v1})
    end

    function a1.renderShimmerCallback(a1_2) -- Line: 750; upvalues: a1 (val)
        local v1 = a1.state.shimPos + a1_2 * 1

        if v1 > 1 then
            v1 = -1
        end

        a1:setState({shimPos = v1})
    end

    if GuiService:GetUiMessage() ~= "" then
        a1:setState({serverStatusText = GuiService:GetUiMessage()})
    end

    GuiService.UiMessageChanged:Connect(function(a1_2, a2) -- Line: 767; upvalues: a1 (val)
        if a1_2 == Enum.UiMessageType.UiMessageInfo then
            a1:setState({serverStatusText = a2})
        end
    end)

    local u120 = false
    local v19 = ContextActionService
    local ButtonB = Enum.KeyCode.ButtonB

    v19:BindCoreAction(
        "CancelGameLoad",
        function(a1_2, a2, a3) -- Line: 775; upvalues: u120 (ref), a1 (val), ContextActionService (upval)
            if a2 == Enum.UserInputState.Begin then
                u120 = true
                return
            end

            if a2 == Enum.UserInputState.End and u120 then
                a1:setState({showTenFootCancelBtn = false})
                a1:setState({gamepadCancelPressed = true})
                ContextActionService:UnbindCoreAction("CancelGameLoad")

                if a1.props.onGamepadCancel then
                    a1.props.onGamepadCancel()
                end
            end
        end,
        false,
        ButtonB
    )
end

function v1:renderAutoTranslate()
    -- Line: 794
    -- upvalues: LoadingScreenTelemetry (val), Roact (val), AutoTranslateBadge (val)
    if not (self.props.universeId <= 0) then
        return Roact.createElement(
            AutoTranslateBadge,
            {
                universeId = self.props.universeId,
                positionBinding = self.bindings.infoFrameAbsoluteSize,
                transparencyBinding = self.bindings.infoFrameTransparency,
            }
        )
    end

    LoadingScreenTelemetry.countAutoTranslateZeroUniverseId()

    return nil
end

function v1:renderRatingBadge() -- Line: 806; upvalues: React (val), RatingBadgeSlot (val)
    if not self.props.ratingDisplay then
        return nil
    end

    return React.createElement(
        RatingBadgeSlot,
        {
            variant = "Card",
            ratingDisplay = self.props.ratingDisplay,
            AnchorPoint = if not self.isQueueTreatmentEnabled then nil else Vector2.new(0.5, 1),
            Position = if not self.isQueueTreatmentEnabled then nil else UDim2.fromScale(0.5, 0.8),
            LayoutOrder = if not self.isQueueTreatmentEnabled then 2 else nil,
        }
    )
end

function v1:renderPolicyContainer() -- Line: 819; upvalues: React (val), PolicyContainer (val)
    if not self.props.isSubjectToChinaPolicies then
        return nil
    end

    return React.createElement(
        PolicyContainer,
        {position = UDim2.new(0, 0, 0, 32)}
    )
end

function v1:renderServerStatus()
    -- Line: 828
    -- upvalues: QueueExperimentation (val), Roact (val), ServerStatusWithCountdown (val), ServerStatus (val)
    if QueueExperimentation.getIsAutoJoinNewServerEnabled() then
        return Roact.createElement(
            ServerStatusWithCountdown,
            {
                anchorPoint = Vector2.new(0.5, 1),
                isSubjectToChinaPolicies = self.props.isSubjectToChinaPolicies,
                placeId = self.props.placeId,
                position = UDim2.fromScale(0.5, 1),
                size = UDim2.fromScale(1, 0.2),
                universeId = self.props.universeId,
            }
        )
    end

    if QueueExperimentation.getIsJoinNewServerButtonEnabled() then
        return Roact.createElement(
            ServerStatus,
            {
                anchorPoint = Vector2.new(0.5, 1),
                isSubjectToChinaPolicies = self.props.isSubjectToChinaPolicies,
                placeId = self.props.placeId,
                position = UDim2.fromScale(0.5, 1),
                size = UDim2.fromScale(1, 0.2),
                universeId = self.props.universeId,
            }
        )
    end

    return nil
end

function v1:renderMainWithProviders(a2)
    -- Line: 852
    -- upvalues: Roact (val), FoundationProvider (val), Foundation (val), LocalizationProvider (val), u105 (val)
    return Roact.createElement(
        FoundationProvider,
        {theme = Foundation.Enums.Theme.Dark},
        {
            Roact.createElement(
                LocalizationProvider,
                {localization = u105},
                self:renderMain(a2)
            ),
        }
    )
end

function v1.render(a1) -- Line: 862; upvalues: withStyle (val), Roact (val)
    return withStyle(function(a1_2) -- Line: 865; upvalues: a1 (val), Roact (upval)
        return a1.state.visible
            and Roact.createElement(
                "Folder",
                {},
                {
                    BackgroundScreen = a1:renderBackground(a1_2),
                    MainScreen = a1:renderMainWithProviders(a1_2),
                }
            )
    end)
end

function v1.willUpdate(a1, a2, a3) -- Line: 874
end

function v1:maybeStartFadeOut()
    -- Line: 877
    -- upvalues: u138 (val), ContextActionService (val), u158 (val), FFlagLoadingScreenControlMilestones (val)
    -- upvalues: Constants_2 (val)
    if self.props.shouldStartFadeOut and not self.fadeOutTriggered then
        self.fadeOutTriggered = true

        if u138 then
            ContextActionService:UnbindCoreAction("CancelGameLoad")
        end

        task.spawn(function()
            -- Line: 883
            -- upvalues: self (val), u158 (upval), FFlagLoadingScreenControlMilestones (upval), Constants_2 (upval)
            while not self.fadeinComplete do
                wait()
            end

            self:stopAnimation()

            self:playAnimation(
                u158.FadeOut,
                {},
                function()
                    -- Line: 888
                    -- upvalues: FFlagLoadingScreenControlMilestones (upval), self (upval), Constants_2 (upval)
                    if FFlagLoadingScreenControlMilestones and self.props.milestones then
                        self.props.milestones.record(Constants_2.Milestone.ScreenHidden)
                    end

                    self:setState({visible = false})
                end
            )
        end)
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 900
    a1:maybeStartFadeOut()
end

function v1.didMount(a1)
    -- Line: 904
    -- upvalues: FFlagLoadingScreenControlMilestones (val), Constants_2 (val), RunService (val), u158 (val)
    if FFlagLoadingScreenControlMilestones and a1.props.milestones then
        a1.props.milestones.record(Constants_2.Milestone.ScreenVisible)
    end

    if a1.props.manageRobloxGuiFocus then
        RunService:SetRobloxGuiFocused(true)
    end

    a1:playAnimation(
        u158.FadeIn,
        {},
        function() -- Line: 912; upvalues: a1 (val)
            a1.fadeinComplete = true
        end
    )

    a1:maybeStartFadeOut()
end

function v1.willUnmount(a1)
    -- Line: 919
    -- upvalues: FFlagLoadingScreenControlMilestones (val), Constants_2 (val), ContextActionService (val)
    -- upvalues: RunService (val), u150 (ref), UserInputService (val), GuiService (val)
    if FFlagLoadingScreenControlMilestones and a1.props.milestones then
        a1.props.milestones.abort(Constants_2.AbortReason.Unmounted)
    end

    ContextActionService:UnbindCoreAction("CancelGameLoad")

    if a1.props.manageRobloxGuiFocus then
        RunService:SetRobloxGuiFocused(false)
    end

    if not u150 then
        u150 = UserInputService.InputBegan:Connect(function() -- Line: 928; upvalues: u150 (upval), GuiService (upval)
            if u150 then
                u150:disconnect()

                u150 = nil
                GuiService:CloseStatsBasedOnInputString("ConnectionHealth")
            end
        end)
    end
end

return v1