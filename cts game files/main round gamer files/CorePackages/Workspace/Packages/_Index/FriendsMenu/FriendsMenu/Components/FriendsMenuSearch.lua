-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsMenu.FriendsMenu.Components.FriendsMenuSearch
-- Decompile time: 5.68 ms

local FriendsMenu = script:FindFirstAncestor("FriendsMenu")
local Parent = FriendsMenu.Parent
local React = require(Parent.React)
local UIBlox = require(Parent.UIBlox)
local LocalizationHelper = (require(Parent.NotificationsCommon)).LocalizationHelper
local Debounce = require(Parent.NotificationsCommon).Debounce
local SharedFlags = require(Parent.SharedFlags)
local Foundation = require(Parent.Foundation)
local useCursor = Foundation.Hooks.useCursor
local useTokens = Foundation.Hooks.useTokens
local normalizeFontFace = Foundation.Utility.normalizeFontFace
local GetFFlagEnableFriendsListSearchNormalizationErrorFix = SharedFlags.GetFFlagEnableFriendsListSearchNormalizationErrorFix
local useStyle = UIBlox.Core.Style.useStyle
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local ImageSetButton = UIBlox.Core.ImageSet.ImageSetButton
local Images = UIBlox.App.ImageSet.Images
local getLocalizedStrings = LocalizationHelper.getLocalizedStrings
local FriendsListContext = require(FriendsMenu.Context.FriendsListContext)
local u50 = Images["icons/menu/search"]
local u51 = Images["icons/actions/edit/clear"]
local u52 = 8
local u53 = 6
local u54 = 18
local u55 = 4
local u56 = 24
local u57 = 16
local u59 = u54 + u56 + u55
local u60 = 4
local u61 = {searchPlaceHolder = "Feature.SettingsHub.Label.SearchForFriendsPlaceholder.FriendsRename"}

return (React.memo(
    (React.forwardRef(function(a1, a2)
        -- Line: 47
        -- upvalues: useStyle (val), useTokens (val), React (val), FriendsListContext (val), getLocalizedStrings (val)
        -- upvalues: u61 (val), u52 (ref), u53 (ref), u54 (ref), u56 (ref), u55 (ref), u57 (ref), u60 (ref), u59 (ref)
        -- upvalues: useCursor (val), Foundation (val), GetFFlagEnableFriendsListSearchNormalizationErrorFix (val)
        -- upvalues: Debounce (val), ImageSetLabel (val), u50 (val), normalizeFontFace (val), ImageSetButton (val)
        -- upvalues: u51 (val)
        -- types: a1: table
        local v1
        local v2 = useStyle()
        local v3 = useTokens()
        local v4 = React.useContext(FriendsListContext)
        local v5 = getLocalizedStrings(u61)
        local u43 = React.useRef(nil)

        if v3 then
            u52 = v3.Size.Size_200
            u53 = v3.Size.Size_150
            u54 = v3.Size.Size_400
            u56 = v3.Size.Size_600
            u55 = v3.Size.Size_100
            u57 = v3.FontSize.FontSize_300
            u60 = v3.Radius.Small
            u59 = u54 + u56 + u55
        end

        local v6 = useCursor(Foundation.Enums.CursorType.RoundedRect)

        if a2 then
            u43 = a2
        end

        local searchFriendsString = v4.searchFriendsString
        local searchFriends = v4.searchFriends
        local v7 = #searchFriendsString > 0
        local v8 = if not GetFFlagEnableFriendsListSearchNormalizationErrorFix() then
            function(a1) -- Line: 86; upvalues: searchFriends (val); types: a1: table
                searchFriends(a1.Text)
            end
        else
            React.useCallback(
                Debounce(
                    function(a1) -- Line: 78; upvalues: searchFriends (val); types: a1: table
                        searchFriends(a1.Text:lower())
                    end,
                    0.5
                ),
                {searchFriends}
            )
        local useEffect = React.useEffect
        local v9 = {u43.current}

        useEffect(
            function() -- Line: 93; upvalues: u43 (ref), a1 (val)
                if u43.current and a1.focusElement then
                    u43.current:CaptureFocus()
                end
            end,
            v9
        )

        local createElement = React.createElement
        v9 = {
            BackgroundTransparency = 1,
            AnchorPoint = Vector2.new(0, 0.5),
            Size = a1.size,
            LayoutOrder = a1.layoutOrder,
        }
        local v10 = {
            UIListLayout = React.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    VerticalAlignment = Enum.VerticalAlignment.Center,
                    HorizontalAlignment = Enum.HorizontalAlignment.Left,
                    Padding = UDim.new(0, u55),
                }
            ),
        }
        v10.UIStroke = React.createElement(
            "UIStroke",
            {
                Thickness = 1,
                Color = v2.Theme.UIDefault.Color,
                Transparency = v2.Theme.UIDefault.Transparency,
            }
        )
        v10.UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0, u60)}
        )
        v10.UIPadding = React.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, u52),
                PaddingRight = UDim.new(0, u52),
                PaddingTop = UDim.new(0, u53),
                PaddingBottom = UDim.new(0, u53),
            }
        )
        v10.SearchIcon = React.createElement(
            ImageSetLabel,
            {
                LayoutOrder = 0,
                BackgroundTransparency = 1,
                Size = UDim2.fromOffset(u54, u54),
                Image = u50,
                ImageColor3 = v2.Theme.IconEmphasis.Color,
                ImageTransparency = v2.Theme.IconEmphasis.Transparency,
            }
        )
        local createElement_7 = React.createElement
        local v11 = {
            LayoutOrder = 1,
            BackgroundTransparency = 1,
            Size = UDim2.new(1, u59 * -1, 1, 0),
            ClearTextOnFocus = false,
            PlaceholderColor3 = v2.Theme.TextDefault.Color,
            PlaceholderText = v5.searchPlaceHolder,
            Text = searchFriendsString,
            TextColor3 = v2.Theme.TextDefault.Color,
            TextWrapped = true,
            TextXAlignment = Enum.TextXAlignment.Left,
            TextSize = u57,
            FontFace = normalizeFontFace(v3.Typography.BodyLarge.Font),
            ref = u43,
        }
        v11[React.Event.Focused] = a1.onFocus
        v11[React.Change.Text] = v8
        v11.SelectionImageObject = v6
        v10.SearchField = createElement_7("TextBox", v11)

        if not v7 then
            v1 = nil
        else
            local createElement_8 = React.createElement
            v11 = {
                BackgroundTransparency = 1,
                LayoutOrder = 2,
                Size = UDim2.new(0, u56, 0, u56),
                Image = u51,
                ImageColor3 = v2.Theme.IconEmphasis.Color,
                ImageTransparency = v2.Theme.IconEmphasis.Transparency,
            }

            v11[React.Event.Activated] = function() -- Line: 159; upvalues: searchFriends (val)
                searchFriends("")
            end

            v11.SelectionImageObject = v6
            v1 = createElement_8(ImageSetButton, v11) or nil
        end

        v10.ClearButton = v1

        return (createElement("Frame", v9, v10))
    end))
))