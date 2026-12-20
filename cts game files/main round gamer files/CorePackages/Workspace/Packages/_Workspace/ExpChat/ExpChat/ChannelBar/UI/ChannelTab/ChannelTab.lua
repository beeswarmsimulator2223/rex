-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.ChannelBar.UI.ChannelTab.ChannelTab
-- Decompile time: 17.84 ms

local Players = game:GetService("Players")
local ExpChat = script:FindFirstAncestor("ExpChat")
local Parent = ExpChat.Parent
local Config = require(ExpChat.Config)
local React = require(Parent.React)
local Dictionary = require(Parent.llama).Dictionary
local UIBlox = require(Parent.UIBlox)
local ExpChatShared = require(Parent.ExpChatShared)
local SharedFlags = require(Parent.SharedFlags)
local ChannelTabDisplayLabel = ExpChatShared.ChannelTabDisplayLabel
local CursorKind = UIBlox.App.SelectionImage.CursorKind
local Interactable = UIBlox.Core.Control.Interactable
local useSelectionCursor = UIBlox.App.SelectionImage.useSelectionCursor
local FFlagExpChatUseSharedChannelTabDisplayLabel = SharedFlags.FFlagExpChatUseSharedChannelTabDisplayLabel
local TextService = game:GetService("TextService")
local Localization = require(ExpChat.Localization)
local getOtherDisplayNameInWhisperChannel = require(ExpChat.getOtherDisplayNameInWhisperChannel)
local getUnreadIndicatorLayout = require(script.Parent.getUnreadIndicatorLayout)
local useTabImpression = require(script.Parent.useTabImpression)
local FFlagExpChatGlobalTabDefault = require(ExpChat.Flags.FFlagExpChatGlobalTabDefault)
local FFlagExpChatMemoizeChannelBar = require(ExpChat.Flags.FFlagExpChatMemoizeChannelBar)
local unreachable = ExpChatShared.TabTypes.unreachable
local u76 = Color3.fromRGB(255, 255, 255)
local u77 = {
    channelName = "",
    hasUnreadMessages = false,
    isDividerVisible = false,
    isTabCollapsed = false,
    isTabSelected = false,
    tabIndex = 1,
    isTabVisibleToUser = true,
    isLayoutReady = true,
}

local function createUnreadDot(a1, a2)
    -- Line: 74
    -- upvalues: React (val), Config (val)
    -- types: a1: userdata, a2: number
    return React.createElement(
        "Frame",
        {
            BorderSizePixel = 0,
            Size = UDim2.new(0, 8, 0, 8),
            Position = a1,
            AnchorPoint = Vector2.new(1, 0.5),
            BackgroundColor3 = Config.ChannelTabsSettings.UnreadDotColor3,
            BackgroundTransparency = a2,
        },
        {
            UICorner = React.createElement(
                "UICorner",
                {CornerRadius = UDim.new(1, 0)}
            ),
        }
    )
end

local function ChannelTab(a1)
    -- Line: 89
    -- upvalues: Dictionary (val), u77 (val), useTabImpression (val), FFlagExpChatGlobalTabDefault (val)
    -- upvalues: Localization (val), FFlagExpChatUseSharedChannelTabDisplayLabel (val), ChannelTabDisplayLabel (val)
    -- upvalues: Players (val), getOtherDisplayNameInWhisperChannel (val), unreachable (val), React (val)
    -- upvalues: useSelectionCursor (val), CursorKind (val), TextService (val), getUnreadIndicatorLayout (val)
    -- upvalues: FFlagExpChatMemoizeChannelBar (val), Interactable (val), createUnreadDot (val), u76 (val), Config (val)
    -- types: a1: table
    local onTabSelected, tabRef, u92, v1
    local u5 = Dictionary.join(u77, a1)

    useTabImpression({
        enabled = u5.isLayoutReady,
        name = u5.channelName,
        tabType = u5.tabType,
        index = u5.tabIndex,
        inOverflow = u5.isTabCollapsed,
        visible = u5.isTabVisibleToUser,
        hasUnreadMessages = u5.hasUnreadMessages,
        isSelected = if not FFlagExpChatGlobalTabDefault then nil else u5.isTabSelected,
    })

    local v2 = Localization.useLocalization(
        if not FFlagExpChatUseSharedChannelTabDisplayLabel then
            {
                yourServer = "CoreScripts.TextChat.ChannelTabs.Here",
                moreServers = "CoreScripts.TextChat.ChannelTabs.Global2",
                friends = "CoreScripts.TextChat.ChannelTabs.Friends",
                system = "CoreScripts.TextChat.ChannelTabs.System",
                team = "CoreScripts.TextChat.ChannelTabs.Team",
            }
        else
            ChannelTabDisplayLabel.LocalizationKeys
    )
    local tabType = u5.tabType
    local channelName = u5.channelName

    if FFlagExpChatUseSharedChannelTabDisplayLabel then
        channelName = ChannelTabDisplayLabel.getDisplayLabel(tabType, u5.channelName, u5.textChannel, Players.LocalPlayer, v2)
    elseif tabType == "TextChat" then
        local channelName_2 = u5.channelName

        if string.find(channelName_2, "RBXGeneral") then
            channelName = v2.yourServer
        elseif string.find(channelName_2, "RBXSystem") then
            channelName = v2.system
        elseif string.find(channelName_2, "^RBXTeam") then
            channelName = v2.team
        elseif string.find(channelName_2, "^RBXWhisper")
            and u5.textChannel
            and Players.LocalPlayer then
            v1 = getOtherDisplayNameInWhisperChannel(u5.textChannel, Players.LocalPlayer)

            if v1 then
                channelName = v1
            end
        end
    elseif tabType ~= "UniverseChat" then
        if tabType ~= "FriendsChat" then
            unreachable(tabType)
        else
            channelName = v2.friends
        end
    elseif string.find(u5.channelName, "RBXGlobal") then
        channelName = v2.moreServers
    end

    local u85 = channelName
    v1, u92 = React.useState(u5.channelTabsSettings.BackgroundColor3)
    local v3 = useSelectionCursor(CursorKind.RoundedSlot)
    local hasUnreadMessages = u5.hasUnreadMessages and not u5.isTabCollapsed
    local v4 = nil
    local v5 = nil
    local v6, u107 = React.useBinding(nil)
    local v7, u112 = React.useBinding(nil)

    local function v8(a1) -- Line: 159; upvalues: u112 (val)
        u112(a1.AbsoluteSize.X)
    end

    local useEffect = React.useEffect
    local v9 = {
        u5.channelTabsSettings.FontFace,
        u5.channelTabsSettings.TextSize,
        u5.hasUnreadMessages,
        u5.isTabCollapsed,
        u85,
    }

    useEffect(
        function() -- Line: 164; upvalues: u107 (val), u5 (val), u85 (val), TextService (upval)
            u107(nil)

            if u5.hasUnreadMessages and not u5.isTabCollapsed then
                local u7 = false
                task.spawn(function()
                    -- Line: 171
                    -- upvalues: u85 (upval), u5 (upval), TextService (upval), u7 (ref), u107 (upval)
                    local GetTextBoundsParams = Instance.new("GetTextBoundsParams")
                    GetTextBoundsParams.Text = u85
                    GetTextBoundsParams.Font = u5.channelTabsSettings.FontFace
                    GetTextBoundsParams.Size = u5.channelTabsSettings.TextSize
                    GetTextBoundsParams.Width = (1 / 0)
                    local success, err = pcall(function()
                        -- Line: 178
                        -- upvalues: TextService (upval), GetTextBoundsParams (val)
                        return TextService:GetTextBoundsAsync(GetTextBoundsParams)
                    end)

                    if success and not u7 then
                        u107((math.ceil(err.X)))
                    end
                end)

                return function() -- Line: 186; upvalues: u7 (ref)
                    u7 = true
                end
            end
        end,
        v9
    )

    if hasUnreadMessages then
        local v10 = (React.joinBindings({naturalTextWidth = v6, tabWidth = v7})):map(function(a1)
            -- Line: 203
            -- upvalues: getUnreadIndicatorLayout (upval), u5 (val)
            return getUnreadIndicatorLayout(u5.hasUnreadMessages, u5.isTabCollapsed, a1.tabWidth, a1.naturalTextWidth, 12, 8, 8)
        end)
        v4 = v10:map(function(a1) -- Line: 214
            if a1 then
                return (UDim2.new(0, a1.textWidth, 1, 0))
            end

            return (UDim2.new(1, -40, 1, 0))
        end)
        v5 = v10:map(function(a1) -- Line: 219
            if a1 then
                return (UDim2.fromOffset(a1.textLeft, 0))
            end

            return (UDim2.fromOffset(28, 0))
        end)
    end

    if not FFlagExpChatMemoizeChannelBar then
        onTabSelected = u5.onTabSelected
    else
        local useCallback = React.useCallback
        v9 = {u5.onTabSelected, u5.channelName}
        onTabSelected = useCallback(
            function() -- Line: 227; upvalues: u5 (val)
                if u5.onTabSelected then
                    u5.onTabSelected(u5.channelName)
                end
            end,
            v9
        )
    end

    if not FFlagExpChatMemoizeChannelBar then
        tabRef = u5.tabRef
    else
        local useCallback_2 = React.useCallback
        local v11 = {u5.tabRef, u5.channelName}
        tabRef = useCallback_2(
            function(a1) -- Line: 235; upvalues: u5 (val); types: a1: userdata?
                if u5.tabRef then
                    u5.tabRef(a1, u5.channelName)
                end
            end,
            v11
        )
    end

    local createElement = React.createElement
    local v12 = {Size = UDim2.fromScale(1, 1)}
    v12.BackgroundTransparency = u5.isTabCollapsed
        and u5.setTransparency(u5.channelTabsSettings.BackgroundTransparency)
        or 1
    v12.BackgroundColor3 = u5.isTabCollapsed and v1 or u5.channelTabsSettings.BackgroundColor3
    v12.BorderSizePixel = 0
    v12.ref = tabRef
    v12.SelectionImageObject = v3
    v12.onStateChanged = if not FFlagExpChatMemoizeChannelBar then
        function() -- Line: 251
        end
    else
        nil
    v12[React.Change.AbsoluteSize] = v8
    v12[React.Event.Activated] = onTabSelected

    v12[React.Event.MouseEnter] = function() -- Line: 254; upvalues: u5 (val), u92 (val)
        if u5.isTabCollapsed then
            u92(u5.channelTabsSettings.HoverBackgroundColor3)
        end
    end

    v12[React.Event.MouseLeave] = function() -- Line: 259; upvalues: u5 (val), u92 (val)
        if u5.isTabCollapsed then
            u92(u5.channelTabsSettings.BackgroundColor3)
        end
    end

    local v13 = {}
    local createElement_2 = React.createElement
    local v14 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = v4 or UDim2.fromScale(1, 1),
        Position = v5,
        Text = u85,
        FontFace = u5.channelTabsSettings.FontFace,
        TextSize = u5.channelTabsSettings.TextSize,
    }
    local SelectedTabTextColor3 = u5.isTabSelected and u5.channelTabsSettings.SelectedTabTextColor3
        or u5.channelTabsSettings.TextColor3
    v14.TextColor3 = SelectedTabTextColor3
    v14.TextTransparency = u5.setTransparency(0)
    v14.TextStrokeColor3 = u5.channelTabsSettings.TextStrokeColor3
    v14.TextStrokeTransparency = u5.setTransparency(u5.channelTabsSettings.TextStrokeTransparency)
    v14.TextXAlignment = if not hasUnreadMessages then
        if not u5.isTabCollapsed then
            Enum.TextXAlignment.Center
        else
            Enum.TextXAlignment.Left
    else
        Enum.TextXAlignment.Left
    v14.TextYAlignment = Enum.TextYAlignment.Center
    v14.TextTruncate = Enum.TextTruncate.AtEnd
    local v15 = {
        UIPadding = if not hasUnreadMessages then
            React.createElement(
                "UIPadding",
                {
                    PaddingLeft = UDim.new(0, 12 + (if not u5.isTabCollapsed then 0 else 4)),
                    PaddingRight = UDim.new(0, 12),
                }
            )
        else
            nil,
    }
    v15.UnreadDot = hasUnreadMessages
        and createUnreadDot(UDim2.new(0, -8, 0.5, 0), u5.setTransparency(0))
    v13.TextLabel = createElement_2("TextLabel", v14, v15)
    local hasUnreadMessages_2 = u5.hasUnreadMessages
        and not hasUnreadMessages
            and createUnreadDot(UDim2.new(0, 10, 0.5, 0), u5.setTransparency(0))
    v13.UnreadDot = hasUnreadMessages_2
    local isTabSelected_2 = u5.isTabSelected
        and React.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 4),
                Position = UDim2.new(0, 0, 1, -4),
                BackgroundColor3 = u76,
                BackgroundTransparency = u5.setTransparency(0),
            }
        )
    v13.Highlight = isTabSelected_2
    local isDividerVisible = u5.isDividerVisible

    if isDividerVisible then
        local createElement_5 = React.createElement
        v14 = {BorderSizePixel = 0}
        v15 = u5.isTabCollapsed and Vector2.new(0, 1) or Vector2.new(0, 0.5)
        v14.AnchorPoint = v15
        v15 = u5.isTabCollapsed and UDim2.fromScale(0, 1) or UDim2.fromScale(1, 0.5)
        v14.Position = v15
        v15 = u5.isTabCollapsed
            and UDim2.new(1, 0, 0, Config.ChannelTabsSettings.DividerSize)
            or UDim2.new(0, Config.ChannelTabsSettings.DividerSize, 0.8, 0)
        v14.Size = v15
        v14.BackgroundTransparency = u5.setTransparency(Config.ChannelTabsSettings.DividerTransparency)
        v14.BackgroundColor3 = Config.ChannelTabsSettings.DividerColor3
        isDividerVisible = createElement_5("Frame", v14)
    end

    v13.Divider = isDividerVisible

    return createElement(Interactable, v12, v13)
end

if FFlagExpChatMemoizeChannelBar then
    return (React.memo(ChannelTab))
end

return ChannelTab