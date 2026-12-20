-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.EnableChatButton.EnableChatButton
-- Decompile time: 6.53 ms

local TextChatService = game:GetService("TextChatService")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local useCursor = require(Parent.UIBlox).App.SelectionCursor.useCursor
local Localization = require(ExpChat.Localization)
local Config = require(ExpChat.Config)
local useInterpolatedClientSettings = require(ExpChat.ClientSettings.useInterpolatedClientSettings)
local EngineFeature = game:GetEngineFeature("EnableChatButtonTelemetryEnabled")
local FFlagExpChatNewInputBar = require(ExpChat.Flags.FFlagExpChatNewInputBar)

local function setTransparency(a1, a2) -- Line: 36
    return a2:map(function(a1_2) -- Line: 37; upvalues: a1 (val); types: a1_2: number
        return a1 + a1_2 * (1 - a1)
    end)
end

return Localization.connect(function() -- Line: 124
    return {EnableChatButtonText = "CoreScripts.TextChat.EnableChatButton.Label.UnlockChat"}
end)(function(a1)
    -- Line: 42
    -- upvalues: useCursor (val), useInterpolatedClientSettings (val), React (val), EngineFeature (val)
    -- upvalues: TextChatService (val), FFlagExpChatNewInputBar (val), Config (val)
    -- types: a1: table
    local v1 = useCursor()
    local isSpatialUIEnabled = a1.isSpatialUIEnabled
    local chatWindowSettings = a1.chatWindowSettings
    local BackgroundTransparency = useInterpolatedClientSettings(chatWindowSettings).BackgroundTransparency
    local BackgroundColor3 = (useInterpolatedClientSettings(chatWindowSettings)).BackgroundColor3
    local useEffect = React.useEffect
    local v2 = {a1.visible}

    useEffect(
        function() -- Line: 55; upvalues: EngineFeature (upval), a1 (val), TextChatService (upval)
            if EngineFeature and a1.visible then
                TextChatService:SendEnableChatButtonShown()
            end
        end,
        v2
    )

    local createElement = React.createElement
    v2 = {AutomaticSize = Enum.AutomaticSize.Y, BackgroundColor3 = BackgroundColor3}
    v2.BackgroundTransparency = if not FFlagExpChatNewInputBar then
        a1.transparencyValue:map(function(a1) -- Line: 37; upvalues: BackgroundTransparency (val); types: a1: number
            return BackgroundTransparency + a1 * (1 - BackgroundTransparency)
        end)
    else
        1
    v2.BorderSizePixel = 0
    v2.LayoutOrder = a1.LayoutOrder
    v2.Size = UDim2.fromScale(1, 0)
    v2.Visible = a1.visible
    v2.ZIndex = 2
    v2[React.Event.MouseEnter] = a1.onHovered
    v2[React.Event.MouseLeave] = a1.onUnhovered
    local v3 = {}
    local createElement_2 = React.createElement
    local v4 = {PaddingLeft = if not FFlagExpChatNewInputBar then UDim.new(0, 8) else nil}
    v4.PaddingRight = if not FFlagExpChatNewInputBar then UDim.new(0, 8) else nil
    local v5 = a1.addTopPadding and UDim.new(0, 8) or UDim.new(0, 0)
    v4.PaddingTop = v5
    v4.PaddingBottom = UDim.new(0, 1)
    v3.UIPadding = createElement_2("UIPadding", v4)
    local createElement_3 = React.createElement
    v4 = {
        AutomaticSize = Enum.AutomaticSize.XY,
        BackgroundColor3 = Config.EnableChatButtonBackgroundColor,
    }
    local EnableChatButtonBackgroundTransparency = Config.EnableChatButtonBackgroundTransparency
    v4.BackgroundTransparency = a1.transparencyValue:map(function(a1)
        -- Line: 37
        -- upvalues: EnableChatButtonBackgroundTransparency (val)
        -- types: a1: number
        return EnableChatButtonBackgroundTransparency + a1 * (1 - EnableChatButtonBackgroundTransparency)
    end)
    v4.Size = UDim2.fromScale(1, 0)
    v4.FontFace = Config.EnableChatButtonFontFace
    v4.Selectable = true
    v4.SelectionImageObject = v1
    v4.Text = if a1.EnableChatButtonText == nil then
        "Unlock chat"
    else
        if a1.EnableChatButtonText == "" then "Unlock chat" else a1.EnableChatButtonText
    v4.TextColor3 = Config.ChatInputBarTextColor3
    local ChatInputBarSpatialPanelTextSize = if not isSpatialUIEnabled then
        Config.ChatInputBarTextSize
    else
        Config.ChatInputBarSpatialPanelTextSize
    v4.TextSize = ChatInputBarSpatialPanelTextSize
    local transparencyValue_3 = a1.transparencyValue
    local u158 = 0
    v4.TextTransparency = transparencyValue_3:map(function(a1) -- Line: 37; upvalues: u158 (val); types: a1: number
        return u158 + a1 * (1 - u158)
    end)
    v4.TextWrapped = true
    v4.TextXAlignment = Enum.TextXAlignment.Center
    v4.TextYAlignment = Enum.TextYAlignment.Center
    v4.ZIndex = 2

    v4[React.Event.Activated] = function()
        -- Line: 104
        -- upvalues: EngineFeature (upval), TextChatService (upval), a1 (val)
        if EngineFeature then
            TextChatService:SendEnableChatButtonClicked()
        end

        a1.onActivated()
    end

    v3.EnableChatButton = createElement_3(
        "TextButton",
        v4,
        {
            Corner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(0, 8)}
            ),
            UIPadding = React.createElement(
                "UIPadding",
                {
                    PaddingBottom = UDim.new(0, 10),
                    PaddingLeft = UDim.new(0, 10),
                    PaddingRight = UDim.new(0, 10),
                    PaddingTop = UDim.new(0, 10),
                }
            ),
        }
    )

    return createElement("Frame", v2, v3)
end)