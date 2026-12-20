-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChatInput.UI.AutocompleteDropdown.AutocompleteDropdown
-- Decompile time: 20.01 ms

local ExpChat = script:FindFirstAncestor("ExpChat")
local TextChatService = game:GetService("TextChatService")
local Parent = ExpChat.Parent
local React = require(Parent.React)
local ExpChatShared = require(Parent.ExpChatShared)
local Foundation = require(Parent.Foundation)
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local List = require(Parent.llama).List
local Dictionary = require(Parent.llama).Dictionary
local Config = require(ExpChat.Config)
local AutocompleteEntry = require(script.Parent.AutocompleteEntry)
local AutocompleteEntryV2 = require(script.Parent.AutocompleteEntryV2)
local Constants = require(ExpChat.PresetChat.Constants)
local FFlagExpChatAutocompleteDropdownRedesign = require(ExpChat.Flags.FFlagExpChatAutocompleteDropdownRedesign)
local FFlagExpChatEmojiDropdownShowAnalytics = require(ExpChat.Flags.FFlagExpChatEmojiDropdownShowAnalytics)
local FFlagExpChatEmojiDropdownDismissAnalytics = require(ExpChat.Flags.FFlagExpChatEmojiDropdownDismissAnalytics)
local useEmojiDropdownDismissAnalytics = require(script.Parent.useEmojiDropdownDismissAnalytics)
local u69 = if not FFlagExpChatAutocompleteDropdownRedesign then AutocompleteEntry else AutocompleteEntryV2

return React.memo(function(a1)
    -- Line: 32
    -- upvalues: React (val), FFlagExpChatAutocompleteDropdownRedesign (val), Foundation (val), useStyle (val)
    -- upvalues: FFlagExpChatEmojiDropdownShowAnalytics (val), ExpChatShared (val), Constants (val)
    -- upvalues: FFlagExpChatEmojiDropdownDismissAnalytics (val), useEmojiDropdownDismissAnalytics (val)
    -- upvalues: Dictionary (val), u69 (val), List (val), Config (val), TextChatService (val)
    local v1, v2
    local u4 = React.useRef(nil)
    local u10 = if not FFlagExpChatAutocompleteDropdownRedesign then
        nil
    else
        Foundation.Hooks.useTokens()
    local Theme = useStyle().Theme

    if FFlagExpChatEmojiDropdownShowAnalytics then
        local activated = a1.activated

        if activated then
            activated = false

            if #a1.results > 0 then
                activated = false

                if a1.autocompleteType == "emojis" then
                    activated = a1.isChatInputBarVisible ~= false
                end
            end
        end

        local v3 = {activated}
        React.useEffect(
            function() -- Line: 45; upvalues: activated (val), ExpChatShared (upval), Constants (upval)
                if activated then
                    ExpChatShared.Analytics:TelemetryLogEvent(
                        ExpChatShared.Analytics.ExpChatPresetActionConfig,
                        {
                            event_type = Constants.Analytics.EventTypes.Show,
                            component = Constants.Analytics.Components.EmojiDropdown,
                        },
                        Constants.Analytics.ExtendedStandardizedFields
                    )
                end
            end,
            v3
        )

        if FFlagExpChatEmojiDropdownDismissAnalytics then
            useEmojiDropdownDismissAnalytics(activated, a1.results, a1.chosenEmojiForAnalyticsRef)
        end
    end

    local v4 = React.useCallback(function(a1_2)
        -- Line: 59
        -- upvalues: Dictionary (upval), React (upval), u69 (upval), FFlagExpChatAutocompleteDropdownRedesign (upval)
        -- upvalues: a1 (val), List (upval), u10 (val)
        local v1 = Dictionary.map(
            a1_2,
            function(a1_3, a2)
                -- Line: 60
                -- upvalues: React (upval), u69 (upval), FFlagExpChatAutocompleteDropdownRedesign (upval), a1 (upval)
                -- upvalues: List (upval), a1_2 (val)
                local createElement = React.createElement
                local v1 = {
                    result = a1_3,
                    query = if not FFlagExpChatAutocompleteDropdownRedesign then nil else a1.query,
                    layoutOrder = a2,
                    chatInputBarSettings = a1.chatInputBarSettings,
                    setTransparency = a1.setTransparency,
                    transparencyValue = a1.transparencyValue,
                    isDividerVisible = List.count(a1_2) ~= a2,
                    selectedIndex = a1.selectedIndex,
                    autocompleteType = a1.autocompleteType,
                    onAutocompleteDropdownHover = a1.onAutocompleteDropdownHover,
                    onAutocompleteSelected = a1.onAutocompleteSelected,
                }

                return (createElement(u69, v1)), a1_3
            end
        )
        v1["$layout"] = React.createElement(
            "UIListLayout",
            {
                Padding = if not FFlagExpChatAutocompleteDropdownRedesign then
                    nil
                else
                    UDim.new(0, u10.Gap.XXSmall),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        )

        return v1
    end)

    local function setCanvasPosition()
        -- Line: 86
        -- upvalues: u4 (val), a1 (val), Config (upval), FFlagExpChatAutocompleteDropdownRedesign (upval), u10 (val)
        local v1

        if not u4.current then
            return Vector2.new(0, 0)
        end

        local current = a1.autocompleteDropdownRef.current
        local Y = current and current.AbsoluteSize.Y or Config.AutocompleteFrameDefaultSizeY

        if FFlagExpChatAutocompleteDropdownRedesign then
            Y = u4.current.AbsoluteSize.Y
        end

        local Y_2 = a1.chatInputBarSettings.TextSize + 16
        local v2 = 0

        if current
            and current:FindFirstChild("ScrollBarFrame")
            and current.ScrollBarFrame:FindFirstChild("ScrollViewFrame")
            and current.ScrollBarFrame.ScrollViewFrame:FindFirstChild("ScrollView")
            and current.ScrollBarFrame.ScrollViewFrame.ScrollView:FindFirstChild("OffsetFrame") then
            for i, v in ipairs(current.ScrollBarFrame.ScrollViewFrame.ScrollView.OffsetFrame:GetChildren()) do
                if v.ClassName == "Frame" and v.LayoutOrder <= a1.selectedIndex then
                    v2 = v2 + v.AbsoluteSize.Y

                    if v.LayoutOrder == a1.selectedIndex then
                        Y_2 = v.AbsoluteSize.Y
                    end
                end
            end
        end

        local Y_3 = u4.current.CanvasPosition.Y
        local v3 = Y_3 + Y
        local v4 = v2 - Y_2

        if FFlagExpChatAutocompleteDropdownRedesign then
            v1 = u10.Gap.XXSmall * math.max(a1.selectedIndex - 1, 0)
            v4 = v4 + v1
            v2 = v2 + v1
        end

        v1 = Y_3

        if v3 < v2 then
            v1 = v2 - Y
        end

        if v4 < Y_3 then
            v1 = v4
        end

        return Vector2.new(0, v1)
    end

    local VerticalAlignment = nil
    local Enabled = false
    local ChatWindowConfiguration = TextChatService:FindFirstChildOfClass("ChatWindowConfiguration")

    if ChatWindowConfiguration then
        VerticalAlignment = ChatWindowConfiguration.VerticalAlignment
        Enabled = ChatWindowConfiguration.Enabled
    end

    local v5 = false

    if VerticalAlignment == Enum.VerticalAlignment.Top then
        v5 = not Enabled
    end

    local current = a1.textBoxRef.current
        and a1.textBoxRef.current.AbsoluteSize.Y + 20
    local chatWindow = a1.autocompleteDropdownRef.current
        and a1.autocompleteDropdownRef.current:FindFirstAncestor("appLayout")
            and (a1.autocompleteDropdownRef.current:FindFirstAncestor("appLayout")):FindFirstChild("chatWindow")
        or nil

    if not FFlagExpChatAutocompleteDropdownRedesign then
        v1 = UDim2.new(0.95, 0, 0, #a1.results > 3 and Config.AutocompleteFrameDefaultSizeY or #a1.results * Config.AutocompleteEntryDefaultSizeY)
        v2 = UDim2.new(0, 0, 0, v5 and current or 0)
    else
        local v6 = math.min(#a1.results, 3.5)
        local v7 = math.max(math.ceil(v6) - 1, 0)
        v1 = UDim2.new(1, 0, 0, 2 * u10.Padding.Small + v6 * u10.Size.Size_1000 + v7 * u10.Gap.XXSmall)
        local XSmall = u10.Gap.XSmall
        v2 = UDim2.new(0, 0, 0, if not v5 then -XSmall else (current or 0) + XSmall)
    end

    local createElement = React.createElement
    local v8 = {BackgroundTransparency = 1, ZIndex = 2}
    local v9 = v5 and Vector2.new(0, 0) or Vector2.new(0, 1)
    v8.AnchorPoint = v9
    v8.Size = v1
    v8.Position = v2
    local activated_2 = a1.activated and #a1.results > 0
    v8.Visible = activated_2
    v8.ref = a1.autocompleteDropdownRef
    v9 = {
        UISizeConstraint = React.createElement(
            "UISizeConstraint",
            {
                MaxSize = Vector2.new(Config.ChatWindowMaxWidth, chatWindow and not v5 and chatWindow.AbsoluteSize.Y or (1 / 0)),
            }
        ),
    }
    local createElement_3 = React.createElement
    local v10 = {
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1),
        BackgroundTransparency = a1.setTransparency(0, a1.transparencyValue),
        BackgroundColor3 = a1.chatInputBarSettings.BackgroundColor3,
    }
    local v11 = {}
    local createElement_4 = React.createElement
    local v12 = {ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
    local Color3 = if not FFlagExpChatAutocompleteDropdownRedesign then
        Config.ChatInputBarBorderColor3
    else
        u10.Color.Stroke.Default.Color3
    v12.Color = Color3
    v12.Transparency = a1.setTransparency(if not FFlagExpChatAutocompleteDropdownRedesign then Config.ChatInputBarBorderTransparency else u10.Color.Stroke.Default.Transparency, a1.transparencyValue)
    v11.Border = createElement_4("UIStroke", v12)
    local createElement_5 = React.createElement
    v12 = {}
    local v13 = if not FFlagExpChatAutocompleteDropdownRedesign then
        UDim.new(0, 3)
    else
        UDim.new(0, u10.Radius.Large)
    v12.CornerRadius = v13
    v11.Corner = createElement_5("UICorner", v12)
    local createElement_6 = React.createElement
    v12 = {
        BackgroundTransparency = 1,
        ClipsDescendants = true,
        ZIndex = 2,
        Size = UDim2.fromScale(1, 1),
    }
    v13 = {
        UIPadding = if not FFlagExpChatAutocompleteDropdownRedesign then
            nil
        else
            React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, u10.Padding.Small),
                    PaddingRight = UDim.new(0, u10.Padding.Small),
                    PaddingTop = UDim.new(0, u10.Padding.Small),
                    PaddingBottom = UDim.new(0, u10.Padding.Small),
                }
            ),
    }
    local createElement_8 = React.createElement
    local v14 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        ScrollBarThickness = 4,
        Selectable = false,
        ZIndex = 2,
    }
    local v15 = if not FFlagExpChatAutocompleteDropdownRedesign then
        UDim2.new(1, -4, 1, 0)
    else
        UDim2.fromScale(1, 1)
    v14.Size = v15
    v14.AutomaticCanvasSize = Enum.AutomaticSize.Y
    v15 = if not FFlagExpChatAutocompleteDropdownRedesign then
        UDim2.new(0, 0, 0, #a1.results * Config.AutocompleteEntryDefaultSizeY)
    else
        UDim2.new()
    v14.CanvasSize = v15
    v14.CanvasPosition = setCanvasPosition()
    v14.ScrollBarImageColor3 = Theme.UIEmphasis.Color
    v14.ScrollBarImageTransparency = a1.setTransparency(0, a1.transparencyValue)
    v14.VerticalScrollBarInset = if not FFlagExpChatAutocompleteDropdownRedesign then
        Enum.ScrollBarInset.Always
    else
        Enum.ScrollBarInset.ScrollBar
    v14.ClipsDescendants = not not FFlagExpChatAutocompleteDropdownRedesign
    v14.ref = u4
    v15 = {}
    local createElement_9 = React.createElement
    local v16 = {
        BackgroundTransparency = 1,
        AutomaticSize = if not FFlagExpChatAutocompleteDropdownRedesign then nil else Enum.AutomaticSize.Y,
    }
    local v17 = if not FFlagExpChatAutocompleteDropdownRedesign then
        UDim2.new(1, 8, 1, 0)
    else
        UDim2.fromScale(1, 0)
    v16.Size = v17
    v15.OffsetFrame = createElement_9("Frame", v16, v4(a1.results))
    v13.ScrollView = createElement_8("ScrollingFrame", v14, v15)
    v11.ScrollViewFrame = createElement_6("Frame", v12, v13)
    v9.ScrollBarFrame = createElement_3("Frame", v10, v11)

    return createElement("Frame", v8, v9)
end)