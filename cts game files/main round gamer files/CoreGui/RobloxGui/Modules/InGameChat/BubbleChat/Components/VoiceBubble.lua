-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Components.VoiceBubble
-- Decompile time: 4.68 ms

local CorePackages = game:GetService("CorePackages")
local Otter = require(CorePackages.Packages.Otter)
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local Types = require(Parent.Types)
local getSizeSpringFromSettings = require(Parent.Helpers.getSizeSpringFromSettings)
local getTransparencySpringFromSettings = require(Parent.Helpers.getTransparencySpringFromSettings)

;(game:GetService("CoreGui")):WaitForChild("RobloxGui")

local v1 = Roact.PureComponent:extend("VoiceBubble")
v1.validateProps = t.strictInterface({
    fadingOut = t.optional(t.boolean),
    onFadeOut = t.optional(t.callback),
    chatSettings = Types.IChatSettings,
    renderInsert = t.optional(t.callback),
    insertSize = t.optional(t.Vector2),
    isDistant = t.optional(t.boolean),
})

function v1.init(a1, a2) -- Line: 33; upvalues: Roact (val), Otter (val)
    local v1, v2 = Roact.createBinding(0)
    a1.width = v1
    a1.updateWidth = v2
    a1.widthMotor = Otter.createSingleMotor(0)

    a1.widthMotor:onStep(function(a1_2) -- Line: 36; upvalues: a1 (val)
        a1.updateWidth((math.round(a1_2)))
    end)

    a1.frameSize = a1.width:map(function(a1_2) -- Line: 40; upvalues: a1 (val)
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

    if a2.fadingOut then
        a1:fadeOut()
    end
end

function v1.getDerivedStateFromProps(a1, a2) -- Line: 59
    local v1 = 0

    if a1.insertSize then
        v1 = a1.insertSize.X + a1.chatSettings.Padding * 2
    end

    if v1 ~= a2.fullWidth then
        return {fullWidth = v1}
    end

    return nil
end

function v1.render(a1) -- Line: 76; upvalues: Roact (val), Cryo (val)
    local chatSettings = a1.props.chatSettings
    local BackgroundImage = chatSettings.BackgroundImage
    local BackgroundGradient = chatSettings.BackgroundGradient
    local v1 = 0

    if a1.props.insertSize then
        v1 = a1.props.insertSize.Y + chatSettings.Padding * 2
    end

    local createElement = Roact.createElement
    local v2 = {
        Transparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromOffset(a1.state.fullWidth, v1),
        Position = UDim2.new(0.5, 0, 1, -8),
    }
    local v3 = {
        Scale = Roact.createElement(
            "UIScale",
            {Scale = if not a1.props.isDistant then 1 else 0.75}
        ),
    }
    local TailVisible = chatSettings.TailVisible
        and Roact.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                Image = "rbxasset://textures/ui/InGameChat/Caret.png",
                AnchorPoint = Vector2.new(0.5, 0),
                Position = UDim2.new(0.5, 0, 1, -1),
                Size = UDim2.fromOffset(12, 8),
                ImageColor3 = chatSettings.BackgroundColor3,
                ImageTransparency = a1.transparency,
            }
        )
    v3.Carat = TailVisible
    local createElement_4 = Roact.createElement
    local join = Cryo.Dictionary.join
    local v4 = {
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = a1.frameSize,
        BackgroundColor3 = chatSettings.BackgroundColor3,
    }
    v4.BackgroundTransparency = not (BackgroundImage.Image ~= "") and a1.transparency or 1
    v4.AnchorPoint = Vector2.new(0.5, 0)
    v4.Position = UDim2.new(0.5, 0, 0, 0)
    v4.ImageTransparency = a1.transparency
    local v5 = join(BackgroundImage, v4)
    local v6 = {}
    local CornerEnabled = chatSettings.CornerEnabled
        and Roact.createElement(
            "UICorner",
            {CornerRadius = chatSettings.CornerRadius}
        )
    v6.UICorner = CornerEnabled
    local createElement_6 = Roact.createElement
    local v7 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v8 = {
        Padding = Roact.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, chatSettings.Padding),
                PaddingRight = UDim.new(0, chatSettings.Padding),
                PaddingBottom = UDim.new(0, chatSettings.Padding),
                PaddingLeft = UDim.new(0, chatSettings.Padding),
            }
        ),
    }
    local renderInsert = a1.props.renderInsert and a1.props.renderInsert()
    v8.Insert = renderInsert
    v6.Contents = createElement_6("Frame", v7, v8)
    local Enabled = BackgroundGradient.Enabled
        and Roact.createElement("UIGradient", BackgroundGradient)
    v6.Gradient = Enabled
    v3.RoundedFrame = createElement_4("ImageLabel", v5, v6)

    return createElement("Frame", v2, v3)
end

function v1:fadeOut() -- Line: 142; upvalues: getTransparencySpringFromSettings (val)
    if not self.isFadingOut then
        self.isFadingOut = true
        self.transparencyMotor:onComplete(function() -- Line: 146; upvalues: self (val)
            if self.props.onFadeOut then
                self.props.onFadeOut()
            end
        end)

        self.transparencyMotor:setGoal((getTransparencySpringFromSettings(self.props.chatSettings)(1)))
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 157; upvalues: getSizeSpringFromSettings (val)
    if a1.props.fadingOut then
        a1:fadeOut()
        return
    end

    if a1.state.fullWidth ~= a3.fullWidth then
        a1.widthMotor:setGoal((getSizeSpringFromSettings(a1.props.chatSettings)(a1.state.fullWidth)))
    end
end

function v1.didMount(a1)
    -- Line: 167
    -- upvalues: getSizeSpringFromSettings (val), getTransparencySpringFromSettings (val)
    if not a1.props.fadingOut then
        local chatSettings = a1.props.chatSettings
        local v1 = getSizeSpringFromSettings(chatSettings)

        a1.transparencyMotor:setGoal((getTransparencySpringFromSettings(chatSettings)(a1.props.chatSettings.Transparency)))
        a1.widthMotor:setGoal((v1(a1.state.fullWidth)))
    end
end

function v1.willUnmount(a1) -- Line: 178
    a1.transparencyMotor:destroy()
    a1.widthMotor:destroy()
end

return v1