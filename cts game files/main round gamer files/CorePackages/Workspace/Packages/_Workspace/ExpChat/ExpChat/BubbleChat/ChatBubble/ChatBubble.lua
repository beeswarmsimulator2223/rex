-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.BubbleChat.ChatBubble.ChatBubble
-- Decompile time: 27.27 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local TextChatService = game:GetService("TextChatService")
local Flags = ExpChat.Flags
local getEnablePerBubbleCustomization = require(Flags.getEnablePerBubbleCustomization)
local Parent = ExpChat.Parent
local Roact = require(Parent.Roact)
local Otter = require(Parent.Otter)
local Dictionary = require(Parent.llama).Dictionary
local ExpChatShared = require(Parent.ExpChatShared)
local Config = require(ExpChat.Config)
local memoize = require(ExpChat.memoize)
local Helpers = ExpChat.BubbleChat.Helpers
local getSpringFromSettings = require(Helpers.getSpringFromSettings)
local getTextBounds = require(Helpers.getTextBounds)
local getDictFromBubbleChatMessageProperties = require(Helpers.getDictFromBubbleChatMessageProperties)
local shouldSendHighFrequencyTelemetry = require(ExpChat.shouldSendHighFrequencyTelemetry)
local ClientSettingsUtility = require(ExpChat.ClientSettings.ClientSettingsUtility)
local getFFlagExpChatUseUpdatedMessageRendered = require(ExpChat.Flags.getFFlagExpChatUseUpdatedMessageRendered)
local u60 = require(ExpChat.Flags.getFIntExpChatMessageRenderUserThrottlePermyriad)()
local getFFlagExpChatExcludeFOMORenders = require(ExpChat.Flags.getFFlagExpChatExcludeFOMORenders)
local FFlagExpChatPresetChatEnabled = ExpChatShared.Flags.FFlagExpChatPresetChatEnabled
local EngineFeatureExpChatGlobalChatEngineTelemetryEnabled = require(ExpChat.Flags.EngineFeatureExpChatGlobalChatEngineTelemetryEnabled)
local getPresetIconRichText = ExpChatShared.getPresetIconRichText
local getPresetIconSize = ExpChatShared.getPresetIconSize
local isPresetMessage = ExpChatShared.isPresetMessage
local v1 = Roact.Component:extend("ChatBubble")
v1.defaultProps = {isMostRecent = true, text = "", timestamp = 0}
local u82 = memoize(function(a1, a2)
    -- Line: 43
    -- upvalues: Dictionary (val), getDictFromBubbleChatMessageProperties (val)
    if a2 then
        return Dictionary.join(a1, getDictFromBubbleChatMessageProperties(a2))
    end

    return a1
end)

function v1.init(a1) -- Line: 54; upvalues: Roact (val), Otter (val)
    local v1, v2 = Roact.createBinding(0)
    a1.width = v1
    a1.updateWidth = v2
    a1.widthMotor = Otter.createSingleMotor(0)

    a1.widthMotor:onStep(function(a1_2) -- Line: 57; upvalues: a1 (val)
        a1.updateWidth((math.round(a1_2)))
    end)

    v1, v2 = Roact.createBinding(0)
    a1.height = v1
    a1.updateHeight = v2
    a1.heightMotor = Otter.createSingleMotor(0)

    a1.heightMotor:onStep(function(a1_2) -- Line: 63; upvalues: a1 (val)
        a1.updateHeight((math.round(a1_2)))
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

    a1.size = Roact.joinBindings({a1.width, a1.height}):map(function(a1) -- Line: 75
        return UDim2.fromOffset(a1[1], a1[2])
    end)
end

function v1.render(a1)
    -- Line: 80
    -- upvalues: getEnablePerBubbleCustomization (val), u82 (val), Config (val), FFlagExpChatPresetChatEnabled (val)
    -- upvalues: isPresetMessage (val), getFFlagExpChatUseUpdatedMessageRendered (val)
    -- upvalues: shouldSendHighFrequencyTelemetry (val), u60 (val), getFFlagExpChatExcludeFOMORenders (val)
    -- upvalues: EngineFeatureExpChatGlobalChatEngineTelemetryEnabled (val), TextChatService (val)
    -- upvalues: getPresetIconRichText (val), Roact (val), Dictionary (val)
    local ImageLabel, UIGradient, UIPadding, v1
    local chatSettings = a1.props.chatSettings

    if getEnablePerBubbleCustomization() then
        chatSettings = u82(a1.props.chatSettings, a1.props.bubbleChatMessageProperties)
    end

    local UICorner = nil
    local FontFace = nil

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
        FontFace = chatSettings.FontFace
    end

    local CornerRadius = Config.DefaultBubbleChatChildrenCustomizationProperties.UICorner.CornerRadius
    local UIPadding_2 = Config.DefaultBubbleChatChildrenCustomizationProperties.UIPadding
    local v2 = a1.props.renderInsert
        and a1.props.insertSize.X + chatSettings.Padding
        or 0
    local isTextChatServiceOn = FFlagExpChatPresetChatEnabled
        and isPresetMessage(a1.props) and a1.props.isTextChatServiceOn
    local isMostRecent = a1.props.isMostRecent
        and chatSettings.TailVisible and a1.props.showCaret

    if getFFlagExpChatUseUpdatedMessageRendered()
        and a1.props.textChatMessageInstance
        and shouldSendHighFrequencyTelemetry(u60) then
        if not getFFlagExpChatExcludeFOMORenders() or not a1.props.isHiddenMessage then
            if not EngineFeatureExpChatGlobalChatEngineTelemetryEnabled then
                TextChatService:SendExpChatMessageClientRendered(a1.props.textChatMessageInstance, "bubble_chat")
            else
                TextChatService:SendExpChatMessageClientRendered(a1.props.textChatMessageInstance, "bubble_chat", -1)
            end
        end
    end

    local translation = nil

    if FFlagExpChatPresetChatEnabled then
        translation = if not a1.props.useTranslation then
            a1.props.text
        else
            if not a1.props.translation then
                a1.props.text
            else
                if a1.props.translation == "" then
                    a1.props.text
                else
                    a1.props.translation

        if isTextChatServiceOn then
            translation = translation .. (" %*"):format((getPresetIconRichText(chatSettings.TextSize)))
        end
    end

    local createElement = Roact.createElement
    local v3 = {
        Transparency = 1,
        LayoutOrder = a1.props.timestamp,
        AnchorPoint = Vector2.new(0.5, 0.5),
        Size = a1.size,
        Position = UDim2.fromScale(1, 0.5),
    }
    local v4 = {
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
    local join = Dictionary.join
    local v5 = {
        LayoutOrder = 1,
        BorderSizePixel = 0,
        ClipsDescendants = true,
        BackgroundColor3 = chatSettings.BackgroundColor3,
        AnchorPoint = Vector2.new(0.5, 0),
        Size = UDim2.fromScale(1, 1),
        Position = UDim2.new(0.5, 0, 0, 0),
    }
    v5.BackgroundTransparency = if not ImageLabel then
        a1.backgroundTransparency or a1.transparency
    else
        if ImageLabel.Image == "" then a1.backgroundTransparency or a1.transparency else 1
    local backgroundTransparency_2 = a1.backgroundTransparency or a1.transparency
    v5.ImageTransparency = backgroundTransparency_2
    local v6 = join(ImageLabel, v5)
    local v7 = {}
    v5 = UICorner and Roact.createElement(
        "UICorner",
        {CornerRadius = UICorner.CornerRadius}
    )
        or Roact.createElement(
            "UICorner",
            {CornerRadius = CornerRadius}
        )
    v7.UICorner = v5
    v7.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Horizontal,
            SortOrder = Enum.SortOrder.LayoutOrder,
            VerticalAlignment = Enum.VerticalAlignment.Bottom,
            Padding = UDim.new(0, chatSettings.Padding),
        }
    )
    v5 = UIPadding and Roact.createElement("UIPadding", UIPadding)
        or Roact.createElement("UIPadding", UIPadding_2)
    v7.Padding = v5
    local renderInsert = a1.props.renderInsert and a1.props.renderInsert()
    v7.Insert = renderInsert
    local createElement_7 = Roact.createElement
    local v8 = {
        BackgroundTransparency = 1,
        TextWrapped = true,
        AutoLocalize = false,
        LayoutOrder = 2,
        Text = if FFlagExpChatPresetChatEnabled then
            translation
        else
            if not a1.props.useTranslation then
                a1.props.text
            else
                if not a1.props.translation then
                    a1.props.text
                else
                    if a1.props.translation == "" then
                        a1.props.text
                    else
                        a1.props.translation,
        Size = UDim2.new(1, -v2, 1, 0),
        AnchorPoint = Vector2.new(0.5, 0.5),
        Position = UDim2.fromScale(0.5, 0.5),
        FontFace = FontFace or nil,
    }
    v8.Font = if FontFace then nil else chatSettings.Font
    v8.TextColor3 = chatSettings.TextColor3
    v8.TextSize = chatSettings.TextSize
    v8.TextTransparency = a1.transparency
    v8.RichText = a1.props.isTextChatServiceOn
    v7.Text = createElement_7("TextLabel", v8)
    v5 = false

    if UIGradient ~= nil then
        v5 = Roact.createElement("UIGradient", UIGradient)
    end

    v7.Gradient = v5
    v4.ChatBubbleFrame = createElement_3("ImageLabel", v6, v7)

    if not isMostRecent then
        v1 = nil
    else
        local createElement_8 = Roact.createElement
        v6 = {
            LayoutOrder = 2,
            BackgroundTransparency = 1,
            Image = "rbxasset://textures/ui/InGameChat/Caret.png",
            Size = UDim2.fromOffset(9, 6),
            ImageColor3 = chatSettings.BackgroundColor3,
            ImageTransparency = a1.backgroundTransparency,
        }
        v7 = {}
        v5 = false

        if UIGradient ~= nil then
            v5 = Roact.createElement("UIGradient", UIGradient)
        end

        v7.Gradient = v5
        v1 = createElement_8("ImageLabel", v6, v7)
    end

    v4.Caret = v1

    return createElement("Frame", v3, v4)
end

function v1:fadeOut()
    -- Line: 246
    -- upvalues: getEnablePerBubbleCustomization (val), u82 (val), getSpringFromSettings (val)
    local chatSettings = self.props.chatSettings

    if getEnablePerBubbleCustomization() then
        chatSettings = u82(self.props.chatSettings, self.props.bubbleChatMessageProperties)
    end

    if not self.isFadingOut then
        self.isFadingOut = true
        self.transparencyMotor:onComplete(function() -- Line: 254; upvalues: self (val)
            if self.props.onFadeOut then
                self.props.onFadeOut(self.props.messageId)
            end
        end)

        local v1 = getSpringFromSettings(chatSettings, "transparency")
        self.transparencyMotor:setGoal((v1(1)))
        self.backgroundTransparencyMotor:setGoal((v1(1)))
    end
end

function v1.didUpdate(a1, a2)
    -- Line: 266
    -- upvalues: getEnablePerBubbleCustomization (val), u82 (val), getTextBounds (val), getSpringFromSettings (val)
    -- upvalues: FFlagExpChatPresetChatEnabled (val), isPresetMessage (val), getPresetIconSize (val)
    if a1.props.fadingOut then
        a1:fadeOut()
    end

    local chatSettings = a1.props.chatSettings

    if getEnablePerBubbleCustomization() then
        chatSettings = u82(a1.props.chatSettings, a1.props.bubbleChatMessageProperties)
    end

    if a2.text ~= a1.props.text
        or a2.useTranslation ~= a1.props.useTranslation
        or a2.translation ~= a1.props.translation
        or a2.chatSettings ~= a1.props.chatSettings
        or a2.renderInsert ~= a1.props.renderInsert
        or a2.insertSize ~= a1.props.insertSize then
        local v1 = if not a1.props.useTranslation then
            getTextBounds(a1.props.text, chatSettings)
        else
            if not a1.props.translation then
                getTextBounds(a1.props.text, chatSettings)
            else
                if a1.props.translation == "" then
                    getTextBounds(a1.props.text, chatSettings)
                else
                    getTextBounds(a1.props.translation, chatSettings)
        local v2 = getSpringFromSettings(chatSettings, "size")
        local Padding = chatSettings.Padding
        local X = v1.X
        local Y = v1.Y

        if a1.props.renderInsert then
            X = X + (a1.props.insertSize.X + Padding)
            Y = math.max(Y, a1.props.insertSize.Y + Padding * 2)
        end

        local isTextChatServiceOn = FFlagExpChatPresetChatEnabled
            and isPresetMessage(a1.props) and a1.props.isTextChatServiceOn

        if FFlagExpChatPresetChatEnabled and isTextChatServiceOn then
            local v3 = getPresetIconSize(chatSettings.TextSize)
            X = X + (v3 + Padding)
            Y = math.max(Y, v3)
        end

        a1.heightMotor:setGoal((v2(Y)))
        a1.widthMotor:setGoal((v2(X)))
    end
end

function v1.didMount(a1)
    -- Line: 311
    -- upvalues: getEnablePerBubbleCustomization (val), u82 (val), getTextBounds (val), getSpringFromSettings (val)
    -- upvalues: FFlagExpChatPresetChatEnabled (val), isPresetMessage (val), getPresetIconSize (val), Otter (val)
    -- upvalues: ClientSettingsUtility (val)
    a1.isMounted = true
    local chatSettings = a1.props.chatSettings

    if getEnablePerBubbleCustomization() then
        chatSettings = u82(a1.props.chatSettings, a1.props.bubbleChatMessageProperties)
    end

    local v1 = if not a1.props.useTranslation then
        getTextBounds(a1.props.text, chatSettings)
    else
        if not a1.props.translation then
            getTextBounds(a1.props.text, chatSettings)
        else
            if a1.props.translation == "" then
                getTextBounds(a1.props.text, chatSettings)
            else
                getTextBounds(a1.props.translation, chatSettings)
    local v2 = getSpringFromSettings(chatSettings, "size")
    local v3 = getSpringFromSettings(chatSettings, "transparency")
    local X = v1.X
    local Y = v1.Y

    if a1.props.renderInsert then
        X = X + (a1.props.insertSize.X + chatSettings.Padding)
        Y = math.max(Y, a1.props.insertSize.Y + chatSettings.Padding * 2)
    end

    local isTextChatServiceOn = FFlagExpChatPresetChatEnabled
        and isPresetMessage(a1.props) and a1.props.isTextChatServiceOn

    if FFlagExpChatPresetChatEnabled and isTextChatServiceOn then
        local v4 = getPresetIconSize(chatSettings.TextSize)
        X = X + (v4 + chatSettings.Padding)
        Y = math.max(Y, v4)
    end

    if not a1.props.isMostRecent then
        a1.heightMotor:setGoal((v2(Y)))
        a1.widthMotor:setGoal((v2(X)))
    else
        a1.heightMotor:setGoal((v2(Y)))
        a1.widthMotor:setGoal((Otter.instant(X)))
    end

    a1.transparencyMotor:setGoal((v3(chatSettings.Transparency)))

    local v5 = ClientSettingsUtility.getBackgroundTransparency(chatSettings, a1.props.clientSettings)

    if getEnablePerBubbleCustomization() then
        local bubbleChatMessageProperties = a1.props.bubbleChatMessageProperties

        if bubbleChatMessageProperties and bubbleChatMessageProperties.BackgroundTransparency then
            v5 = ClientSettingsUtility.getBackgroundTransparency(
                {BackgroundTransparency = bubbleChatMessageProperties.BackgroundTransparency},
                a1.props.clientSettings
            )
        end
    end

    a1.backgroundTransparencyMotor:setGoal((v3(v5)))
end

function v1.willUnmount(a1) -- Line: 370
    a1.isMounted = false
    a1.transparencyMotor:destroy()
    a1.backgroundTransparencyMotor:destroy()
    a1.heightMotor:destroy()
    a1.widthMotor:destroy()
end

return v1