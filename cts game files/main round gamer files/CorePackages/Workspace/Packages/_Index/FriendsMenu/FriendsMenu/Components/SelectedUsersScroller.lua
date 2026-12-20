-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.SelectedUsersScroller
-- Decompile time: 5.22 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local Context = FriendsMenu.Context
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local normalizeFontFace = require(Parent.Foundation).Utility.normalizeFontFace
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local Responsive = require(Parent.Responsive)
local useFocusGuiObject = (require(Parent.ReactFocusNavigation)).useFocusGuiObject
local useLastInputMode = (require(Parent.FocusNavigationUtils)).useLastInputMode
local useStyle = UIBlox.Core.Style.useStyle
local Constants = require(FriendsMenu.Constants)
local FriendsMenuUserCard = require(script.Parent.FriendsMenuUserCard)
local SelectedUsersContext = require(Context.SelectedUsersContext)

return function(a1)
    -- Line: 27
    -- upvalues: React (val), SelectedUsersContext (val), Responsive (val), useLastInputMode (val)
    -- upvalues: useFocusGuiObject (val), useStyle (val), useLocalization (val), FriendsMenuUserCard (val)
    -- upvalues: normalizeFontFace (val), Constants (val)
    -- types: a1: table
    local u4 = React.useContext(SelectedUsersContext)
    local v1 = Responsive.useBreakpointYOrLarger(Responsive.Keys.Medium)
    local u12 = useLastInputMode()
    local u14 = useFocusGuiObject()
    local u18 = React.useRef({})
    local u22 = React.useRef(nil)
    local v2 = useStyle()
    local Theme = v2.Theme
    local Font = v2.Font
    local v3 = useLocalization({
        selectedFriendsCountText = {
            "Feature.FriendsMenu.Label.SelectedFriendsCount",
            numerator = u4.selectedFriendsSize,
            denominator = a1.selectionLimit,
        },
        selectedFriendsCountNoLimitText = {
            "Feature.FriendsMenu.Label.SelectedFriendsCountNoLimit",
            selectedCount = u4.selectedFriendsSize,
        },
    })
    local useMemo = React.useMemo
    local v4 = {u4.selectedFriends}
    local v5 = useMemo(
        function() -- Line: 53; upvalues: u18 (val), React (upval), u4 (val), FriendsMenuUserCard (upval), u22 (val)
            local userData, userId, v1
            u18.current = {}
            local v2 = {
                UIListLayout = React.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Horizontal,
                        Padding = UDim.new(0, 8),
                        SortOrder = Enum.SortOrder.LayoutOrder,
                    }
                ),
            }
            local v3 = {}

            for k, v in pairs(u4.selectedFriends) do
                table.insert(
                    v3,
                    {userId = k, userData = v}
                )
            end

            table.sort(
                v3,
                function(a1, a2) -- Line: 67
                    return a1.userData.layoutOrder < a2.userData.layoutOrder
                end
            )

            for i, i2 in ipairs(v3) do
                userId = i2.userId
                userData = i2.userData
                v1 = "User-" .. tostring(userId)
                v2[v1] = (React.createElement(
                    FriendsMenuUserCard,
                    {
                        displayName = userData.displayName,
                        layoutOrder = userData.layoutOrder,
                        userId = userId,
                        unremovable = userData.unremovable,
                        onRemoved = function() -- Line: 80; upvalues: u22 (upval), i (val)
                            u22.current = i
                        end,
                        ref = function(a1) -- Line: 83; upvalues: u18 (upval), i (val)
                            u18.current[i] = a1
                        end,
                    }
                ))
            end

            return v2
        end,
        v4
    )
    local useEffect = React.useEffect
    local v6 = {u4.selectedFriends, u14, u12}

    useEffect(
        function() -- Line: 92; upvalues: u22 (val), u12 (val), u18 (val), u14 (val)
            if u22.current and u12 == "Focus" then
                local current = u18.current
                local v1 = #current

                if v1 == 0 then
                    u22.current = nil
                    return
                end

                local v2 = current[math.clamp(u22.current, 1, v1)]

                if v2 and v2.Parent then
                    u14(v2)
                end

                u22.current = nil
            end
        end,
        v6
    )

    local createElement = React.createElement
    v6 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        LayoutOrder = a1.layoutOrder,
    }
    local v7 = {
        VerticalLayout = React.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                Padding = UDim.new(0, 8),
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v8 = {
        BackgroundTransparency = 1,
        LayoutOrder = 0,
        Size = UDim2.new(1, 0, 0, 0),
        AutomaticSize = Enum.AutomaticSize.Y,
        FontFace = normalizeFontFace(v2.Tokens.Typography.TitleLarge.Font),
    }
    local selectedFriendsCountText = if not a1.selectionLimit then
        v3.selectedFriendsCountNoLimitText
    else
        v3.selectedFriendsCountText
    v8.Text = selectedFriendsCountText
    v8.TextColor3 = Theme.TextEmphasis.Color
    v8.TextSize = Font.BaseSize * Font.Header2.RelativeSize
    v8.TextTransparency = Theme.TextEmphasis.Transparency
    v8.TextXAlignment = Enum.TextXAlignment.Left
    v7.SelectedFriendsText = createElement_3("TextLabel", v8)
    v7.SelectedUsers = if u4.selectedFriendsSize == 0 or not v1 then
        nil
    else
        React.createElement(
            "ScrollingFrame",
            {
                BackgroundTransparency = 1,
                LayoutOrder = 1,
                ScrollBarThickness = 0,
                Selectable = false,
                Size = UDim2.new(1, 0, 0, Constants.FRIEND_MENU_CARD_SIZE),
                AutomaticCanvasSize = Enum.AutomaticSize.XY,
                ScrollingDirection = Enum.ScrollingDirection.X,
            },
            v5
        )

    return createElement("Frame", v6, v7)
end