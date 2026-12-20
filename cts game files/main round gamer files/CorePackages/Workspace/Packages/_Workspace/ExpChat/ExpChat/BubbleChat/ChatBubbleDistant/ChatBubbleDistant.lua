-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.ChatBubbleDistant.ChatBubbleDistant
-- Decompile time: 17.83 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Roact = require(Parent.Roact)
local Otter = require(Parent.Otter)
local Dictionary = require(Parent.llama).Dictionary
local Config = require(ExpChat.Config)
local Helpers = ExpChat.BubbleChat.Helpers
local getSpringFromSettings = require(Helpers.getSpringFromSettings)
local getAbsolutePaddingbyDimension = require(Helpers.getAbsolutePaddingbyDimension)
local ClientSettingsUtility = require(ExpChat.ClientSettings.ClientSettingsUtility)
local v1 = Roact.Component:extend("ChatBubbleDistant")
v1.defaultProps = {width = 32, height = 16}

local function getFullHeight(a1) -- Line: 21; upvalues: getAbsolutePaddingbyDimension (val)
    local height = a1.height

    if a1.renderInsert then
        height = math.max(height, a1.insertSize.Y)
    end

    if not a1.chatSettings.UIPadding then
        if a1.renderInsert then
            height = math.max(height, a1.insertSize.Y)
        end

        return height + a1.chatSettings.Padding * 2
    end

    local UIPadding = a1.chatSettings.UIPadding
    local v1 = getAbsolutePaddingbyDimension(UIPadding.PaddingTop, height)
    local v2 = getAbsolutePaddingbyDimension(UIPadding.PaddingBottom, height)

    if a1.renderInsert then
        height = math.max(height, a1.insertSize.Y)
    end

    return height + (v1 + v2)
end

function v1.init(a1) -- Line: 49; upvalues: Roact (val), Otter (val), getFullHeight (val)
    a1.state = {}
    local v1, v2 = Roact.createBinding(0)
    a1.width = v1
    a1.updateWidth = v2
    a1.widthMotor = Otter.createSingleMotor(0)

    a1.widthMotor:onStep(function(a1_2) -- Line: 54; upvalues: a1 (val)
        a1.updateWidth((math.round(a1_2)))
    end)

    v1, v2 = Roact.createBinding((getFullHeight(a1.props)))
    a1.height = v1
    a1.updateHeight = v2
    a1.frameSize = Roact.joinBindings({a1.width, a1.height}):map(function(a1) -- Line: 60
        return UDim2.fromOffset(a1[1], a1[2])
    end)
    v1, v2 = Roact.createBinding(1)
    a1.transparency = v1
    a1.updateTransparency = v2
    a1.transparencyMotor = Otter.createSingleMotor(1)

    a1.transparencyMotor:onStep(a1.updateTransparency)

    v1, v2 = Roact.createBinding(1)
    a1.backgroundTransparency = v1
    a1.updateBackgroundTransparency = v2
    a1.backgroundTransparencyMotor = Otter.createSingleMotor(1)

    a1.backgroundTransparencyMotor:onStep(a1.updateBackgroundTransparency)

    if a1.props.fadingOut then
        a1:fadeOut()
    end
end

function v1.getDerivedStateFromProps(a1, a2)
    -- Line: 79
    -- upvalues: getAbsolutePaddingbyDimension (val), getFullHeight (val)
    local v1

    if a1.chatSettings.UIPadding then
        local width = a1.width

        if a1.renderInsert then
            width = width + a1.insertSize.X
        end

        local UIPadding = a1.chatSettings.UIPadding
        v1 = width
            + ((getAbsolutePaddingbyDimension(UIPadding.PaddingLeft, width))
                + getAbsolutePaddingbyDimension(UIPadding.PaddingRight, width))
    else
        v1 = if not a1.renderInsert then
            a1.width + a1.chatSettings.Padding * 2
        else
            a1.width + a1.insertSize.X + a1.chatSettings.Padding * 2
    end

    local v2 = getFullHeight(a1)

    if v1 == a2.fullWidth and v2 == a2.fullHeight then
        return nil
    end

    return {fullWidth = v1, fullHeight = v2}
end

function v1.render(a1) -- Line: 112; upvalues: Config (val), Roact (val), Dictionary (val)
    local ImageLabel, UIGradient, UIPadding, v1, v2, v3
    local chatSettings = a1.props.chatSettings
    local UICorner = nil

    if not a1.props.isTextChatServiceOn then
        ImageLabel = chatSettings.BackgroundImage
        UIGradient = chatSettings.BackgroundGradient

        if chatSettings.CornerEnabled then
            UICorner = {CornerRadius = chatSettings.CornerRadius}
        elseif chatSettings.CornerEnabled == false then
            UICorner = {CornerRadius = UDim.new(0, 0)}
        end

        UIPadding = chatSettings.Padding
            and {
                PaddingTop = UDim.new(0, chatSettings.Padding),
                PaddingRight = UDim.new(0, chatSettings.Padding),
                PaddingBottom = UDim.new(0, chatSettings.Padding),
                PaddingLeft = UDim.new(0, chatSettings.Padding),
            }
            or nil
    else
        ImageLabel = chatSettings.ImageLabel
        UIGradient = chatSettings.UIGradient
        UICorner = chatSettings.UICorner
        UIPadding = chatSettings.UIPadding
    end

    local CornerRadius = Config.DefaultBubbleChatChildrenCustomizationProperties.UICorner.CornerRadius
    local UIPadding_2 = Config.DefaultBubbleChatChildrenCustomizationProperties.UIPadding
    local X = a1.props.renderInsert and a1.props.insertSize.X or 0
    local TailVisible = a1.props.chatSettings.TailVisible and a1.props.showCaret
    local createElement = Roact.createElement
    local v4 = {
        Transparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromOffset(a1.state.fullWidth, a1.state.fullHeight),
        Position = UDim2.new(0.5, 0, 1, -8),
    }
    local v5 = {
        Scale = Roact.createElement(
            "UIScale",
            {Scale = 0.75}
        ),
    }
    local TailVisible_2 = a1.props.chatSettings.TailVisible

    if TailVisible_2 then
        TailVisible_2 = TailVisible

        if TailVisible_2 then
            local createElement_2 = Roact.createElement
            v1 = {
                BackgroundTransparency = 1,
                Image = "rbxasset://textures/ui/InGameChat/Caret.png",
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 1, -1),
                Size = UDim2.fromOffset(12, 8),
                ImageColor3 = chatSettings.BackgroundColor3,
                ImageTransparency = a1.backgroundTransparency,
            }
            v2 = {}
            v3 = false

            if UIGradient ~= nil then
                v3 = Roact.createElement("UIGradient", UIGradient)
            end

            v2.Gradient = v3
            TailVisible_2 = createElement_2("ImageLabel", v1, v2)
        end
    end

    v5.Carat = TailVisible_2
    local createElement_3 = Roact.createElement
    local join = Dictionary.join
    v3 = {BorderSizePixel = 0, ClipsDescendants = true}
    v3.Size = a1.frameSize
    v3.BackgroundColor3 = chatSettings.BackgroundColor3
    v3.BackgroundTransparency = if not ImageLabel then
        a1.backgroundTransparency or a1.transparency
    else
        if ImageLabel.Image == "" then a1.backgroundTransparency or a1.transparency else 1
    v3.AnchorPoint = Vector2.new(0.5, 0)
    v3.Position = UDim2.new(0.5, 0, 0, 0)
    local backgroundTransparency_2 = a1.backgroundTransparency or a1.transparency
    v3.ImageTransparency = backgroundTransparency_2
    v3.Image = ImageLabel and ImageLabel.Image or ""
    v1 = join(ImageLabel, v3)
    v2 = {}
    v3 = UICorner and Roact.createElement(
        "UICorner",
        {CornerRadius = UICorner.CornerRadius}
    )
        or Roact.createElement(
            "UICorner",
            {CornerRadius = CornerRadius}
        )
    v2.UICorner = v3
    local createElement_6 = Roact.createElement
    local v6 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v7 = {}
    local v8 = UIPadding and Roact.createElement("UIPadding", UIPadding)
        or Roact.createElement("UIPadding", UIPadding_2)
    v7.Padding = v8
    v7.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
        }
    )
    local renderInsert = a1.props.renderInsert and a1.props.renderInsert()
    v7.Insert = renderInsert
    v7.Ellipsis = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = "…",
            TextScaled = false,
            LayoutOrder = 2,
            TextColor3 = chatSettings.TextColor3,
            TextTransparency = a1.transparency,
            Font = Enum.Font.BuilderSansExtraBold,
            TextSize = chatSettings.TextSize,
            Size = UDim2.new(1, -X, 1, 0),
        }
    )
    v2.Contents = createElement_6("Frame", v6, v7)
    v3 = false

    if UIGradient ~= nil then
        v3 = Roact.createElement("UIGradient", UIGradient)
    end

    v2.Gradient = v3
    v5.RoundedFrame = createElement_3("ImageLabel", v1, v2)

    return createElement("Frame", v4, v5)
end

function v1:fadeIn() -- Line: 229; upvalues: getSpringFromSettings (val), ClientSettingsUtility (val)
    local v1 = getSpringFromSettings(self.props.chatSettings, "transparency")
    self.transparencyMotor:setGoal((v1(self.props.chatSettings.Transparency)))
    self.backgroundTransparencyMotor:setGoal((v1((ClientSettingsUtility.getBackgroundTransparency(self.props.chatSettings, self.props.clientSettings)))))
    self.widthMotor:setGoal((getSpringFromSettings(self.props.chatSettings, "size")(self.state.fullWidth)))
end

function v1:fadeOut() -- Line: 243; upvalues: getSpringFromSettings (val)
    self.transparencyMotor:onComplete(function() -- Line: 244; upvalues: self (val)
        if self.props.onFadeOut then
            self.props.onFadeOut()
        end
    end)

    local v1 = getSpringFromSettings(self.props.chatSettings, "transparency")
    self.transparencyMotor:setGoal((v1(1)))
    self.backgroundTransparencyMotor:setGoal((v1(1)))
end

function v1.didUpdate(a1, a2, a3) -- Line: 255; upvalues: getSpringFromSettings (val)
    if a2.fadingOut ~= a1.props.fadingOut then
        if a1.props.fadingOut then
            a1:fadeOut()
            return
        end

        a1:fadeIn()

        return
    end

    if a1.state.fullHeight ~= a3.fullHeight then
        a1.updateHeight(a1.state.fullHeight)
    end

    if a1.state.fullWidth ~= a3.fullWidth then
        a1.widthMotor:setGoal((getSpringFromSettings(a1.props.chatSettings, "size")(a1.state.fullWidth)))
    end
end

function v1.didMount(a1) -- Line: 273; upvalues: getSpringFromSettings (val), ClientSettingsUtility (val)
    if not a1.props.fadingOut then
        local v1 = getSpringFromSettings(a1.props.chatSettings, "size")
        local v2 = getSpringFromSettings(a1.props.chatSettings, "transparency")

        a1.transparencyMotor:setGoal((v2(a1.props.chatSettings.Transparency)))
        a1.backgroundTransparencyMotor:setGoal((v2((ClientSettingsUtility.getBackgroundTransparency(a1.props.chatSettings, a1.props.clientSettings)))))
        a1.widthMotor:setGoal((v1(a1.state.fullWidth)))
    end
end

function v1.willUnmount(a1) -- Line: 289
    a1.transparencyMotor:destroy()
    a1.backgroundTransparencyMotor:destroy()
    a1.widthMotor:destroy()
end

return v1