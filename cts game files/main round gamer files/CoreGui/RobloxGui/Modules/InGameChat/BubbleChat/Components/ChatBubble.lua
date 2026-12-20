-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InGameChat.BubbleChat.Components.ChatBubble
-- Decompile time: 10.27 ms

local CorePackages = game:GetService("CorePackages")
local TextService = game:GetService("TextService")
local TextChatService = game:GetService("TextChatService")
local Otter = require(CorePackages.Packages.Otter)
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local t = require(CorePackages.Packages.t)
local Cryo = require(CorePackages.Packages.Cryo)
local Parent = script.Parent.Parent
local Types = require(Parent.Types)
local getSizeSpringFromSettings = require(Parent.Helpers.getSizeSpringFromSettings)
local getTransparencySpringFromSettings = require(Parent.Helpers.getTransparencySpringFromSettings)
local CoreGui = game:GetService("CoreGui")
local v1 = Roact.PureComponent:extend("ChatBubble")
v1.validateProps = t.strictInterface({
    messageId = t.string,
    fadingOut = t.optional(t.boolean),
    onFadeOut = t.optional(t.callback),
    isMostRecent = t.optional(t.boolean),
    theme = t.optional(t.string),
    renderInsert = t.optional(t.callback),
    insertSize = t.optional(t.Vector2),
    chatSettings = Types.IChatSettings,
    text = t.string,
    timestamp = t.number,
})
v1.defaultProps = {theme = "Light", isMostRecent = true}

local function initMockSizingLabel() -- Line: 41; upvalues: CoreGui (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Enabled = false
    ScreenGui.Name = "RichTextSizingLabel"
    local TextLabel = Instance.new("TextLabel")
    TextLabel.TextWrapped = true
    TextLabel.RichText = true
    TextLabel.Parent = ScreenGui
    ScreenGui.Parent = CoreGui

    return TextLabel
end

function v1.init(a1) -- Line: 53; upvalues: Roact (val), Otter (val), TextChatService (val)
    local v1, v2 = Roact.createBinding(0)
    a1.width = v1
    a1.updateWidth = v2
    a1.widthMotor = Otter.createSingleMotor(0)

    a1.widthMotor:onStep(function(a1_2) -- Line: 56; upvalues: a1 (val)
        a1.updateWidth((math.round(a1_2)))
    end)

    v1, v2 = Roact.createBinding(0)
    a1.height = v1
    a1.updateHeight = v2
    a1.heightMotor = Otter.createSingleMotor(0)

    a1.heightMotor:onStep(function(a1_2) -- Line: 62; upvalues: a1 (val)
        a1.updateHeight((math.round(a1_2)))
    end)

    v1, v2 = Roact.createBinding(1)
    a1.transparency = v1
    a1.updateTransparency = v2
    a1.transparencyMotor = Otter.createSingleMotor(1)

    a1.transparencyMotor:onStep(a1.updateTransparency)

    a1.size = Roact.joinBindings({a1.width, a1.height}):map(function(a1) -- Line: 70
        return UDim2.fromOffset(a1[1], a1[2])
    end)
    a1.mockSizingLabel = nil
    a1.isRichTextEnabled = TextChatService.ChatVersion == Enum.ChatVersion.TextChatService
end

function v1.getBoundsFromSizingLabel(a1, a2, a3, a4, a5) -- Line: 79; upvalues: CoreGui (val)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.Enabled = false
    ScreenGui.Name = "RichTextSizingLabel"
    local v1 = Instance.new("TextLabel")
    v1.TextWrapped = true
    v1.RichText = true
    v1.Parent = ScreenGui
    ScreenGui.Parent = CoreGui
    v1.Text = a2
    v1.TextSize = a3
    v1.Font = a4
    v1.Size = UDim2.fromOffset(a5.X, a5.Y)
    local TextBounds = v1.TextBounds

    v1.Parent:Destroy()

    return TextBounds
end

function v1:getTextBounds() -- Line: 92; upvalues: TextService (val)
    local chatSettings = self.props.chatSettings
    local v1 = Vector2.new(chatSettings.Padding * 4, chatSettings.Padding * 2)

    Vector2.new(0, 0)

    return (if not self.isRichTextEnabled then
        TextService:GetTextSize(self.props.text, chatSettings.TextSize, chatSettings.Font, (Vector2.new(chatSettings.MaxWidth, 10000)))
    else
        self:getBoundsFromSizingLabel(self.props.text, chatSettings.TextSize, chatSettings.Font, (Vector2.new(chatSettings.MaxWidth, 10000))))
        + v1
end

function v1.render(a1) -- Line: 116; upvalues: Roact (val), Cryo (val)
    local chatSettings = a1.props.chatSettings
    local BackgroundImage = chatSettings.BackgroundImage
    local BackgroundGradient = chatSettings.BackgroundGradient
    local v1 = a1.props.renderInsert
        and a1.props.insertSize.X + chatSettings.Padding
        or 0
    local createElement = Roact.createElement
    local v2 = {
        Transparency = 1,
        LayoutOrder = a1.props.timestamp,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = a1.size,
        Position = UDim2.fromScale(1, 0.5),
    }
    local v3 = {
        Layout = Roact.createElement(
            "UIListLayout",
            {
                SortOrder = Enum.SortOrder.LayoutOrder,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                Padding = UDim.new(0, -1),
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v4 = Cryo.Dictionary.join(
        BackgroundImage,
        {
            LayoutOrder = 1,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            BackgroundColor3 = chatSettings.BackgroundColor3,
            AnchorPoint = Vector2.new(0.5, 0),
            Size = UDim2.fromScale(1, 1),
            Position = UDim2.new(0.5, 0, 0, 0),
            BackgroundTransparency = if BackgroundImage.Image == "" then a1.transparency else 1,
            ImageTransparency = a1.transparency,
        }
    )
    local v5 = {}
    local CornerEnabled = chatSettings.CornerEnabled
        and Roact.createElement(
            "UICorner",
            {CornerRadius = chatSettings.CornerRadius}
        )
    v5.UICorner = CornerEnabled
    v5.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            Padding = UDim.new(0, chatSettings.Padding),
        }
    )
    v5.Padding = Roact.createElement(
        "UIPadding",
        {
            PaddingTop = UDim.new(0, chatSettings.Padding),
            PaddingRight = UDim.new(0, chatSettings.Padding),
            PaddingBottom = UDim.new(0, chatSettings.Padding),
            PaddingLeft = UDim.new(0, chatSettings.Padding),
        }
    )
    local renderInsert = a1.props.renderInsert and a1.props.renderInsert()
    v5.Insert = renderInsert
    v5.Text = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextWrapped = true,
            AutoLocalize = false,
            LayoutOrder = 2,
            Text = a1.props.text,
            Size = UDim2.new(1, -v1, 1, 0),
            AnchorPoint = Vector2.new(0.5, 0.5),
            Position = UDim2.fromScale(0.5, 0.5),
            Font = chatSettings.Font,
            TextColor3 = chatSettings.TextColor3,
            TextSize = chatSettings.TextSize,
            TextTransparency = a1.transparency,
            RichText = a1.isRichTextEnabled,
        }
    )
    local Enabled = BackgroundGradient.Enabled
        and Roact.createElement("UIGradient", BackgroundGradient)
    v5.Gradient = Enabled
    v3.Frame = createElement_3("ImageLabel", v4, v5)
    local isMostRecent = a1.props.isMostRecent
        and chatSettings.TailVisible
            and a1.props.showCarat
                and Roact.createElement(
                    "ImageLabel",
                    {
                        LayoutOrder = 2,
                        BackgroundTransparency = 1,
                        Image = "rbxasset://textures/ui/InGameChat/Caret.png",
                        Size = UDim2.fromOffset(9, 6),
                        ImageColor3 = chatSettings.BackgroundColor3,
                        ImageTransparency = a1.transparency,
                    }
                )
    v3.Carat = isMostRecent

    return createElement("Frame", v2, v3)
end

function v1:fadeOut() -- Line: 205; upvalues: getTransparencySpringFromSettings (val)
    if not self.isFadingOut then
        self.isFadingOut = true
        self.transparencyMotor:onComplete(function() -- Line: 209; upvalues: self (val)
            if self.props.onFadeOut then
                self.props.onFadeOut(self.props.messageId)
            end
        end)

        self.transparencyMotor:setGoal((getTransparencySpringFromSettings(self.props.chatSettings)(1)))
    end
end

function v1.didUpdate(a1, a2) -- Line: 220; upvalues: getSizeSpringFromSettings (val)
    if a1.props.fadingOut then
        a1:fadeOut()
    end

    if a2.text ~= a1.props.text
        or a2.chatSettings ~= a1.props.chatSettings
        or a2.renderInsert ~= a1.props.renderInsert
        or a2.insertSize ~= a1.props.insertSize then
        local v1 = a1:getTextBounds()
        local v2 = getSizeSpringFromSettings(a1.props.chatSettings)
        local Padding = a1.props.chatSettings.Padding
        local X = v1.X
        local Y = v1.Y

        if a1.props.renderInsert then
            X = X + (a1.props.insertSize.X + Padding)
            Y = math.max(Y, a1.props.insertSize.Y + Padding * 2)
        end

        a1.heightMotor:setGoal((v2(Y)))
        a1.widthMotor:setGoal((v2(X)))
    end
end

function v1.didMount(a1)
    -- Line: 247
    -- upvalues: getSizeSpringFromSettings (val), getTransparencySpringFromSettings (val), Otter (val)
    a1.isMounted = true
    local v1 = a1:getTextBounds()
    local chatSettings = a1.props.chatSettings
    local v2 = getSizeSpringFromSettings(chatSettings)
    local v3 = getTransparencySpringFromSettings(chatSettings)
    local X = v1.X
    local Y = v1.Y

    if a1.props.renderInsert then
        X = X + (a1.props.insertSize.X + chatSettings.Padding)
        Y = math.max(Y, a1.props.insertSize.Y + chatSettings.Padding * 2)
    end

    if not a1.props.isMostRecent then
        a1.heightMotor:setGoal((v2(Y)))
        a1.widthMotor:setGoal((v2(X)))
    else
        a1.heightMotor:setGoal((v2(Y)))
        a1.widthMotor:setGoal((Otter.instant(X)))
    end

    a1.transparencyMotor:setGoal((v3(chatSettings.Transparency)))
end

function v1.willUnmount(a1) -- Line: 275
    a1.isMounted = false
    a1.transparencyMotor:destroy()
    a1.heightMotor:destroy()
    a1.widthMotor:destroy()
end

return RoactRodux.connect(function(a1, a2) -- Line: 282
    local v1 = a1.messages[a2.messageId]
    local v2 = {text = v1 and v1.text or ""}
    v2.timestamp = v1 and v1.timestamp or 0

    return v2
end)(v1)