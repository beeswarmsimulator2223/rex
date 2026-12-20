-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Components.ChatBubbleDistant
-- Decompile time: 9.14 ms

local CorePackages = game:GetService("CorePackages")
local Otter = require(CorePackages.Packages.Otter)
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local Types = require(Parent.Types)
local getSizeSpringFromSettings = require(Parent.Helpers.getSizeSpringFromSettings)
local getTransparencySpringFromSettings = require(Parent.Helpers.getTransparencySpringFromSettings)
local AppFonts = require(CorePackages.Workspace.Packages.Style).AppFonts

;(game:GetService("CoreGui")):WaitForChild("RobloxGui")

local v1 = Roact.PureComponent:extend("ChatBubbleDistant")
v1.validateProps = t.strictInterface({
    width = t.optional(t.number),
    height = t.optional(t.number),
    fadingOut = t.optional(t.boolean),
    onFadeOut = t.optional(t.callback),
    chatSettings = Types.IChatSettings,
    renderInsert = t.optional(t.callback),
    insertSize = t.optional(t.Vector2),
})
v1.defaultProps = {width = 32, height = 16}

local function getFullHeight(a1) -- Line: 41
    local height = a1.height

    if a1.renderInsert then
        height = math.max(height, a1.insertSize.Y)
    end

    return height + a1.chatSettings.Padding * 2
end

function v1.init(a1, a2) -- Line: 50; upvalues: Roact (val), Otter (val)
    local v1, v2 = Roact.createBinding(0)
    a1.width = v1
    a1.updateWidth = v2
    a1.widthMotor = Otter.createSingleMotor(0)

    a1.widthMotor:onStep(function(a1_2) -- Line: 53; upvalues: a1 (val)
        a1.updateWidth((math.round(a1_2)))
    end)

    local createBinding = Roact.createBinding
    local height = a2.height

    if a2.renderInsert then
        height = math.max(height, a2.insertSize.Y)
    end

    v1, v2 = createBinding(height + a2.chatSettings.Padding * 2)
    a1.height = v1
    a1.updateHeight = v2
    a1.frameSize = Roact.joinBindings({a1.width, a1.height}):map(function(a1) -- Line: 59
        return UDim2.fromOffset(a1[1], a1[2])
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

function v1.getDerivedStateFromProps(a1, a2) -- Line: 74
    local chatSettings = a1.chatSettings
    local v1 = if not a1.renderInsert then
        a1.width + chatSettings.Padding * 2
    else
        a1.width + a1.insertSize.X + chatSettings.Padding * 2
    local height = a1.height

    if a1.renderInsert then
        height = math.max(height, a1.insertSize.Y)
    end

    local v2 = height + a1.chatSettings.Padding * 2

    if v1 == a2.fullWidth and v2 == a2.fullHeight then
        return nil
    end

    return {fullWidth = v1, fullHeight = v2}
end

function v1.render(a1) -- Line: 96; upvalues: Roact (val), Cryo (val), AppFonts (val)
    local chatSettings = a1.props.chatSettings
    local BackgroundImage = chatSettings.BackgroundImage
    local BackgroundGradient = chatSettings.BackgroundGradient
    local X = a1.props.renderInsert and a1.props.insertSize.X or 0
    local createElement = Roact.createElement
    local v1 = {
        Transparency = 1,
        AnchorPoint = Vector2.new(0.5, 1),
        Size = UDim2.fromOffset(a1.state.fullWidth, a1.state.fullHeight),
        Position = UDim2.new(0.5, 0, 1, -8),
    }
    local v2 = {
        Scale = Roact.createElement(
            "UIScale",
            {Scale = 0.75}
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
    v2.Carat = TailVisible
    local createElement_3 = Roact.createElement
    local join = Cryo.Dictionary.join
    local v3 = {
        BorderSizePixel = 0,
        ClipsDescendants = true,
        Size = a1.frameSize,
        BackgroundColor3 = chatSettings.BackgroundColor3,
    }
    v3.BackgroundTransparency = not (BackgroundImage.Image ~= "") and a1.transparency or 1
    v3.AnchorPoint = Vector2.new(0.5, 0)
    v3.Position = UDim2.new(0.5, 0, 0, 0)
    v3.ImageTransparency = a1.transparency
    local v4 = join(BackgroundImage, v3)
    local v5 = {}
    local CornerEnabled = chatSettings.CornerEnabled
        and Roact.createElement(
            "UICorner",
            {CornerRadius = chatSettings.CornerRadius}
        )
    v5.UICorner = CornerEnabled
    local createElement_5 = Roact.createElement
    local v6 = {BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1)}
    local v7 = {
        Padding = Roact.createElement(
            "UIPadding",
            {
                PaddingTop = UDim.new(0, chatSettings.Padding),
                PaddingRight = UDim.new(0, chatSettings.Padding),
                PaddingBottom = UDim.new(0, chatSettings.Padding),
                PaddingLeft = UDim.new(0, chatSettings.Padding),
            }
        ),
        UIListLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Horizontal,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local renderInsert = a1.props.renderInsert and a1.props.renderInsert()
    v7.Insert = renderInsert
    v7.Ellipsis = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            Text = "…",
            TextScaled = true,
            LayoutOrder = 2,
            TextColor3 = chatSettings.TextColor3,
            TextTransparency = a1.transparency,
            Font = AppFonts.default:getBlack(),
            Size = UDim2.new(1, -X, 1, 0),
        }
    )
    v5.Contents = createElement_5("Frame", v6, v7)
    local Enabled = BackgroundGradient.Enabled
        and Roact.createElement("UIGradient", BackgroundGradient)
    v5.Gradient = Enabled
    v2.RoundedFrame = createElement_3("ImageLabel", v4, v5)

    return createElement("Frame", v1, v2)
end

function v1:fadeOut() -- Line: 175; upvalues: getTransparencySpringFromSettings (val)
    if not self.isFadingOut then
        self.isFadingOut = true
        self.transparencyMotor:onComplete(function() -- Line: 179; upvalues: self (val)
            if self.props.onFadeOut then
                self.props.onFadeOut()
            end
        end)

        self.transparencyMotor:setGoal((getTransparencySpringFromSettings(self.props.chatSettings)(1)))
    end
end

function v1.didUpdate(a1, a2, a3) -- Line: 190; upvalues: getSizeSpringFromSettings (val)
    if a1.props.fadingOut then
        a1:fadeOut()
        return
    end

    if a1.state.fullHeight ~= a3.fullHeight then
        a1.updateHeight(a1.state.fullHeight)
    end

    if a1.state.fullWidth ~= a3.fullWidth then
        a1.widthMotor:setGoal((getSizeSpringFromSettings(a1.props.chatSettings)(a1.state.fullWidth)))
    end
end

function v1.didMount(a1)
    -- Line: 205
    -- upvalues: getSizeSpringFromSettings (val), getTransparencySpringFromSettings (val)
    if not a1.props.fadingOut then
        local chatSettings = a1.props.chatSettings
        local v1 = getSizeSpringFromSettings(chatSettings)

        a1.transparencyMotor:setGoal((getTransparencySpringFromSettings(chatSettings)(a1.props.chatSettings.Transparency)))
        a1.widthMotor:setGoal((v1(a1.state.fullWidth)))
    end
end

function v1.willUnmount(a1) -- Line: 216
    a1.transparencyMotor:destroy()
    a1.widthMotor:destroy()
end

return v1