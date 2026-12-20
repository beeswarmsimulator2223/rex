-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.FriendsChat.FriendsChat.Message.FriendsChatTextMessage
-- Decompile time: 15.40 ms

local FriendsChat = script:FindFirstAncestor("FriendsChat")
local Parent = FriendsChat.Parent
local React = require(Parent.React)
local Foundation = require(Parent.Foundation)
local getTextBoundsAsync = Foundation.Utility.getTextBoundsAsync
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local getMessageTextSize = require(Parent.ChatUIPrimitives).Utils.getMessageTextSize
local useFinishChatWindowMessageRenderIntervals = require(Parent.ChatUIPrimitives).Hooks.useFinishChatWindowMessageRenderIntervals

require(script.Parent.MessageDisplayStore.useMessageDisplayStore)

local FFlagFriendsChatMessageSendPerfTracking = require(FriendsChat.Flags.FFlagFriendsChatMessageSendPerfTracking)
local FFlagFriendsChatLazyMountMessageSkeleton = require(FriendsChat.Flags.FFlagFriendsChatLazyMountMessageSkeleton)

local function fadeTransparency(a1, a2) -- Line: 53; types: a1: number, a2: number
    return a1 + a2 * (1 - a1)
end

local function isSystemDisplay(a1) -- Line: 66
    local v1 = false

    if a1 ~= nil then
        v1 = a1.displayStyle == "system"
    end

    return v1
end

local function displayWantsSkeleton(a1) -- Line: 72
    local v1 = false

    if a1 ~= nil then
        v1 = true

        if a1.skeletonWidth ~= "prefix" then
            v1 = a1.skeletonWidth == "full"
        end
    end

    return v1
end

return React.memo(function(a1)
    -- Line: 102
    -- upvalues: Foundation (val), normalizeFontFace (val), getMessageTextSize (val), React (val), Signals (val)
    -- upvalues: SignalsReact (val), FFlagFriendsChatMessageSendPerfTracking (val)
    -- upvalues: useFinishChatWindowMessageRenderIntervals (val), getTextBoundsAsync (val)
    -- upvalues: FFlagFriendsChatLazyMountMessageSkeleton (val)
    -- types: a1: table
    local u150
    local v1 = Foundation.Hooks.useTokens()
    local chatWindowSettings = a1.chatWindowSettings
    local u17 = normalizeFontFace((if not chatWindowSettings then nil else chatWindowSettings.FontFace) or v1.Typography.BodySmall.Font)
    local v2 = Font.new(u17.Family, Enum.FontWeight.SemiBold, u17.Style)
    local FontSize = getMessageTextSize(chatWindowSettings, a1.isSpatialUIEnabled)

    if not FontSize then
        FontSize = v1.Typography.BodySmall.FontSize
    end

    local u40 = math.max(1, FontSize - 2)
    local TextColor3 = if not chatWindowSettings then
        v1.Color.Content.Default.Color3
    else
        if not chatWindowSettings.TextColor3 then
            v1.Color.Content.Default.Color3
        else
            chatWindowSettings.TextColor3
    local Color3_2 = v1.Color.Content.Muted.Color3
    local TextStrokeColor3 = if not chatWindowSettings then nil else chatWindowSettings.TextStrokeColor3
    local TextStrokeTransparency = if not chatWindowSettings then
        1
    else
        if not chatWindowSettings.TextStrokeTransparency then
            1
        else
            chatWindowSettings.TextStrokeTransparency
    local textTransparency = a1.textTransparency or React.createBinding(0)
    local getDisplayId = a1.getDisplayId
    local getDisplayFromId = a1.getDisplayFromId
    local localize = a1.localize
    local v3 = {u40, localize}
    local u90 = React.useMemo(
        function() -- Line: 138; upvalues: u40 (val), localize (val)
            return {systemTextSize = u40, localize = localize}
        end,
        v3
    )
    local v4 = {getDisplayId, getDisplayFromId, u90}
    local u98 = React.useMemo(
        function() -- Line: 141; upvalues: Signals (upval), getDisplayFromId (val), getDisplayId (val), u90 (val)
            return Signals.createComputed(function(a1)
                -- Line: 142
                -- upvalues: getDisplayFromId (upval), getDisplayId (upval), u90 (upval)
                return getDisplayFromId(getDisplayId(a1), a1, u90)
            end)
        end,
        v4
    )
    v3 = SignalsReact.useSignalBinding(u98)
    v4 = SignalsReact.useSignalBinding(a1.getLayoutOrder)
    local getMessageIdFromDisplayId = a1.getMessageIdFromDisplayId
    local v5 = {getDisplayId, getMessageIdFromDisplayId}
    local u117 = useFinishChatWindowMessageRenderIntervals(
        (React.useCallback(
            function()
                -- Line: 152
                -- upvalues: FFlagFriendsChatMessageSendPerfTracking (upval), getMessageIdFromDisplayId (val)
                -- upvalues: getDisplayId (val)
                if FFlagFriendsChatMessageSendPerfTracking and getMessageIdFromDisplayId then
                    return getMessageIdFromDisplayId(getDisplayId(false))
                end

                return getDisplayId(false)
            end,
            v5
        ))
    )
    local u121 = React.useRef(nil)
    local v6 = {u117}
    local v7 = React.useCallback(
        function(a1) -- Line: 160; upvalues: u117 (val)
            if a1 and a1.Text and a1.Text ~= "" then
                u117()
            end
        end,
        v6
    )
    local v8 = {u117}

    React.useEffect(
        function() -- Line: 170; upvalues: FFlagFriendsChatMessageSendPerfTracking (upval), u121 (val), u117 (val)
            if not FFlagFriendsChatMessageSendPerfTracking then
                return
            end

            local current = u121.current

            if current ~= nil and current.Text ~= "" then
                u117()
            end
        end,
        v8
    )

    v8 = {FontSize}
    local u145 = React.useMemo(
        function() -- Line: 186; upvalues: FontSize (val)
            return UDim2.fromOffset(math.floor(FontSize * 3 / 2), FontSize)
        end,
        v8
    )
    v6, u150 = React.useBinding(u145)
    local v9 = {u145}

    React.useEffect(
        function() -- Line: 193; upvalues: u150 (val), u145 (val)
            u150(u145)
        end,
        v9
    )

    v9 = {u17, FontSize}
    React.useEffect(
        function() -- Line: 197; upvalues: getTextBoundsAsync (upval), u17 (val), FontSize (val), u150 (val)
            local u0 = false
            task.spawn(function()
                -- Line: 199
                -- upvalues: getTextBoundsAsync (upval), u17 (upval), FontSize (upval), u0 (ref), u150 (upval)
                local v1 = getTextBoundsAsync("          ", u17, FontSize)

                if not u0 and v1 ~= nil then
                    u150(UDim2.fromOffset(v1.X, v1.Y))
                end
            end)

            return function() -- Line: 206; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v9
    )

    local v10 = v3:map(function(a1) -- Line: 211
        if a1 == nil then
            return ""
        end

        if a1.skeletonWidth == "prefix" then
            return (("          %*"):format(a1.content))
        end

        return a1.content
    end)
    local u175 = {font = u17, textSize = FontSize, textColor = TextColor3}
    local u181 = {font = v2, textSize = u40, textColor = Color3_2}
    local v11 = v3:map(function(a1) -- Line: 237; upvalues: u181 (val), u175 (val)
        local v1 = false

        if a1 ~= nil then
            v1 = a1.displayStyle == "system"
        end

        if v1 then
            return u181
        end

        return u175
    end)
    local v12 = v11:map(function(a1) -- Line: 241; types: a1: table
        return a1.font
    end)
    local v13 = v11:map(function(a1) -- Line: 245; types: a1: table
        return a1.textSize
    end)
    local v14 = v11:map(function(a1) -- Line: 249; types: a1: table
        return a1.textColor
    end)
    local v15 = textTransparency:map(function(a1) -- Line: 253; upvalues: TextStrokeTransparency (val)
        return TextStrokeTransparency + a1 * (1 - TextStrokeTransparency)
    end)
    local v16 = React.joinBindings({display = v3, textTransparency = textTransparency}):map(function(a1) -- Line: 263
        if 0.9 <= a1.textTransparency then
            return false
        end

        local display = a1.display
        local v1 = false

        if display ~= nil then
            v1 = true

            if display.skeletonWidth ~= "prefix" then
                v1 = display.skeletonWidth == "full"
            end
        end

        return v1
    end)
    local v17 = React.joinBindings({display = v3, placeholder = v6}):map(function(a1) -- Line: 273
        local display = a1.display

        if display ~= nil and display.skeletonWidth == "full" then
            return UDim2.new(1, 0, 0, a1.placeholder.Y.Offset)
        end

        return a1.placeholder
    end)
    local v18 = v3:map(function(a1) -- Line: 281
        return a1 ~= nil
    end)
    local v19 = true

    if FFlagFriendsChatLazyMountMessageSkeleton then
        local v20 = {u98}
        v19 = SignalsReact.useSignalState(
            (React.useMemo(
                function() -- Line: 298; upvalues: Signals (upval), u98 (val)
                    return Signals.createComputed(function(a1) -- Line: 299; upvalues: u98 (upval)
                        local v1 = u98(a1)
                        local v2 = false

                        if v1 ~= nil then
                            v2 = true

                            if v1.skeletonWidth ~= "prefix" then
                                v2 = v1.skeletonWidth == "full"
                            end
                        end

                        return v2
                    end)
                end,
                v20
            ))
        )
    end

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AutomaticSize = Enum.AutomaticSize.Y,
            Size = UDim2.new(1, 0, 0, 0),
            LayoutOrder = v4,
            Visible = v18,
            ref = a1.guiObjectRef,
        },
        {
            body = React.createElement(
                "TextLabel",
                {
                    BackgroundTransparency = 1,
                    AutomaticSize = Enum.AutomaticSize.Y,
                    Size = UDim2.new(1, 0, 0, 0),
                    FontFace = v12,
                    TextSize = v13,
                    TextColor3 = v14,
                    TextStrokeColor3 = TextStrokeColor3,
                    TextStrokeTransparency = v15,
                    TextTransparency = textTransparency,
                    TextWrapped = true,
                    TextXAlignment = Enum.TextXAlignment.Left,
                    TextYAlignment = Enum.TextYAlignment.Top,
                    RichText = true,
                    Text = v10,
                    ref = u121,
                    [React.Change.Text] = v7,
                },
                {
                    stroke = React.createElement(
                        "UIStroke",
                        {
                            Color = TextStrokeColor3 or Color3.fromRGB(0, 0, 0),
                            Thickness = v1.Stroke.Thin,
                            Transparency = v15,
                        }
                    ),
                }
            ),
            skeleton = if not v19 then
                nil
            else
                React.createElement(
                    Foundation.Skeleton,
                    {
                        Size = v17,
                        Position = UDim2.fromOffset(0, 0),
                        AnchorPoint = Vector2.new(0, 0),
                        Visible = v16,
                    }
                ),
        }
    )
end)