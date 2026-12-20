-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.BlankBubble.BlankBubble
-- Decompile time: 12.23 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Dictionary = require(Parent.llama).Dictionary
local Roact = require(Parent.Roact)
local Otter = require(Parent.Otter)
local Config = require(ExpChat.Config)
local BubbleChat = script:FindFirstAncestor("BubbleChat")
local getSpringFromSettings = require(BubbleChat.Helpers.getSpringFromSettings)
local ClientSettingsUtility = require(ExpChat.ClientSettings.ClientSettingsUtility)
local v1 = Roact.PureComponent:extend("BlankBubble")

function v1.init(a1, a2) -- Line: 23; upvalues: Roact (val), Otter (val)
    a1.state = {}
    local v1, v2 = Roact.createBinding(0)
    a1.width = v1
    a1.updateWidth = v2
    a1.widthMotor = Otter.createSingleMotor(0)

    a1.widthMotor:onStep(function(a1_2) -- Line: 27; upvalues: a1 (val)
        a1.updateWidth((math.round(a1_2)))
    end)

    a1.frameSize = a1.width:map(function(a1_2) -- Line: 31; upvalues: a1 (val)
        if a1.props.insertSize then
            return UDim2.fromOffset(a1_2, a1.props.insertSize.Y + a1.props.chatSettings.Padding * 2)
        end

        return UDim2.fromOffset(a1_2, 0)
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

    if a2.fadingOut then
        a1:fadeOut()
    end
end

function v1.getDerivedStateFromProps(a1, a2) -- Line: 54
    local v1 = 0

    if a1.insertSize then
        v1 = a1.insertSize.X + a1.chatSettings.Padding * 2
    end

    if v1 ~= a2.fullWidth then
        return {fullWidth = v1}
    end

    return nil
end

function v1.render(a1) -- Line: 69; upvalues: Config (val), Roact (val), Dictionary (val)
    local v1, v2
    local chatSettings = a1.props.chatSettings
    local ImageLabel = chatSettings.ImageLabel
    local UIGradient = chatSettings.UIGradient
    local UICorner = chatSettings.UICorner
    local CornerRadius = Config.DefaultBubbleChatChildrenCustomizationProperties.UICorner.CornerRadius
    local v3 = 0

    if a1.props.insertSize then
        v3 = a1.props.insertSize.Y + a1.props.chatSettings.Padding * 2
    end

    local createElement = Roact.createElement
    local v4 = {
        Transparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromOffset(a1.state.fullWidth, v3),
        Position = UDim2.new(0.5, 0, 1, -8),
    }
    local v5 = {}
    local createElement_2 = Roact.createElement
    local v6 = {Scale = if not a1.props.isDistant then 1 else 0.75}
    v5.Scale = createElement_2("UIScale", v6)
    local TailVisible = a1.props.chatSettings.TailVisible

    if TailVisible then
        local createElement_3 = Roact.createElement
        v6 = {
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/InGameChat/Caret.png",
            AnchorPoint = Vector2.new(0.5, 0),
            Position = UDim2.new(0.5, 0, 1, -1),
            Size = UDim2.fromOffset(12, 8),
            ImageColor3 = chatSettings.BackgroundColor3,
            ImageTransparency = a1.backgroundTransparency,
        }
        v1 = {}
        v2 = false

        if UIGradient ~= nil then
            v2 = Roact.createElement("UIGradient", UIGradient)
        end

        v1.Gradient = v2
        TailVisible = createElement_3("ImageLabel", v6, v1)
    end

    v5.Caret = TailVisible
    local createElement_4 = Roact.createElement
    local join = Dictionary.join
    v2 = {BorderSizePixel = 0, ClipsDescendants = true}
    v2.Size = a1.frameSize
    v2.BackgroundColor3 = chatSettings.BackgroundColor3
    v2.BackgroundTransparency = if not ImageLabel then
        a1.backgroundTransparency or a1.transparency
    else
        if ImageLabel.Image == "" then a1.backgroundTransparency or a1.transparency else 1
    v2.AnchorPoint = Vector2.new(0.5, 0)
    v2.Position = UDim2.new(0.5, 0, 0, 0)
    local backgroundTransparency_2 = a1.backgroundTransparency or a1.transparency
    v2.ImageTransparency = backgroundTransparency_2
    v2.Image = ImageLabel and ImageLabel.Image or ""
    v6 = join(ImageLabel, v2)
    v1 = {}
    v2 = UICorner and Roact.createElement(
        "UICorner",
        {CornerRadius = UICorner.CornerRadius}
    )
        or Roact.createElement(
            "UICorner",
            {CornerRadius = CornerRadius}
        )
    v1.UICorner = v2
    local createElement_7 = Roact.createElement
    local v7 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v8 = {
        Padding = Roact.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, a1.props.chatSettings.Padding),
                PaddingRight = UDim.new(0, a1.props.chatSettings.Padding),
                PaddingBottom = UDim.new(0, a1.props.chatSettings.Padding),
                PaddingLeft = UDim.new(0, a1.props.chatSettings.Padding),
            }
        ),
    }
    local renderInsert = a1.props.renderInsert and a1.props.renderInsert()
    v8.Insert = renderInsert
    v1.Contents = createElement_7("Frame", v7, v8)
    v2 = false

    if UIGradient ~= nil then
        v2 = Roact.createElement("UIGradient", UIGradient)
    end

    v1.Gradient = v2
    v5.RoundedFrame = createElement_4("ImageLabel", v6, v1)

    return createElement("Frame", v4, v5)
end

function v1:fadeIn() -- Line: 143; upvalues: getSpringFromSettings (val), ClientSettingsUtility (val)
    local v1 = getSpringFromSettings(self.props.chatSettings, "transparency")
    self.transparencyMotor:setGoal((v1(self.props.chatSettings.Transparency)))
    self.backgroundTransparencyMotor:setGoal((v1((ClientSettingsUtility.getBackgroundTransparency(self.props.chatSettings, self.props.clientSettings)))))
    self.widthMotor:setGoal((getSpringFromSettings(self.props.chatSettings, "size")(self.state.fullWidth)))
end

function v1:fadeOut() -- Line: 157; upvalues: getSpringFromSettings (val)
    self.transparencyMotor:onComplete(function() -- Line: 158; upvalues: self (val)
        if self.props.onFadeOut then
            self.props.onFadeOut()
        end
    end)

    local v1 = getSpringFromSettings(self.props.chatSettings, "transparency")
    self.transparencyMotor:setGoal((v1(1)))
    self.backgroundTransparencyMotor:setGoal((v1(1)))
end

function v1.didUpdate(a1, a2, a3) -- Line: 169; upvalues: getSpringFromSettings (val)
    if a2.fadingOut ~= a1.props.fadingOut then
        if not a1.props.fadingOut then
            a1:fadeIn()
        else
            a1:fadeOut()
        end
    end

    if a1.state.fullWidth ~= a3.fullWidth then
        a1.widthMotor:setGoal((getSpringFromSettings(a1.props.chatSettings, "size")(a1.state.fullWidth)))
    end
end

function v1.didMount(a1) -- Line: 183; upvalues: getSpringFromSettings (val), ClientSettingsUtility (val)
    if not a1.props.fadingOut then
        local v1 = getSpringFromSettings(a1.props.chatSettings, "size")
        local v2 = getSpringFromSettings(a1.props.chatSettings, "transparency")

        a1.transparencyMotor:setGoal((v2(a1.props.chatSettings.Transparency)))
        a1.backgroundTransparencyMotor:setGoal((v2((ClientSettingsUtility.getBackgroundTransparency(a1.props.chatSettings, a1.props.clientSettings)))))
        a1.widthMotor:setGoal((v1(a1.state.fullWidth)))
    end
end

function v1.willUnmount(a1) -- Line: 199
    a1.transparencyMotor:destroy()
    a1.backgroundTransparencyMotor:destroy()
    a1.widthMotor:destroy()
end

return v1