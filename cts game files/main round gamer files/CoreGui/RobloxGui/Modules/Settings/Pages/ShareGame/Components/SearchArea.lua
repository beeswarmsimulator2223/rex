-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.SearchArea
-- Decompile time: 7.98 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local GetFFlagShareGameSearchBoxFocusAnalytics = require(RobloxGui.Modules.Settings.Flags.GetFFlagShareGameSearchBoxFocusAnalytics)
local SearchBox = require(ShareGame.Components.SearchBox)
local IconButton = require(ShareGame.Components.IconButton)
local Constants = require(ShareGame.Constants)
local Text = require(CorePackages.Workspace.Packages.AppCommonLib).Text
local Theme = require(RobloxGui.Modules.Settings.Theme)
local SetSearchAreaActive = require(ShareGame.Actions.SetSearchAreaActive)
local SetSearchText = require(ShareGame.Actions.SetSearchText)
local ShareGameIcons = require(RobloxGui.Modules.Settings.Pages.ShareGame.Spritesheets.ShareGameIcons)
local u74 = require(ShareGame.getTranslator)()
local ImagePath = ShareGameIcons:GetImagePath()
local Frame = ShareGameIcons:GetFrame("search_large")
local u84 = Theme.font(Enum.Font.SourceSans)
local GRAY3 = Constants.Color.GRAY3
local u89 = Theme.textSize(20)
local v1 = Roact.PureComponent:extend("SearchArea")

function v1.init(a1) -- Line: 38; upvalues: u74 (val)
    a1.state = {cancelText = u74:FormatByKey("Feature.SettingsHub.Action.CancelSearch")}
    a1.searchField = nil
end

function v1.render(a1)
    -- Line: 45
    -- upvalues: Text (val), u84 (val), u89 (val), Roact (val), IconButton (val), ImagePath (val), Frame (val)
    -- upvalues: SearchBox (val), GetFFlagShareGameSearchBoxFocusAnalytics (val), GRAY3 (val)
    local fullWidthSearchBar = a1.props.fullWidthSearchBar
    local searchBoxMargin = a1.props.searchBoxMargin
    local anchorPoint = a1.props.anchorPoint
    local position = a1.props.position
    local zIndex = a1.props.zIndex
    local searchAreaActive = a1.props.searchAreaActive
    local size = a1.props.size
    local cancelText = a1.state.cancelText
    local v1 = Text.GetTextWidth(cancelText, u84, u89)
    local v2 = searchBoxMargin + v1
    local setSearchText = a1.props.setSearchText

    if not fullWidthSearchBar then
        return Roact.createElement(
            SearchBox,
            {
                anchorPoint = Vector2.new(1, 0.5),
                position = UDim2.new(1, 0, 0.5, 0),
                size = UDim2.new(0, 177, 0, 28),
                zIndex = zIndex,
                onTextChanged = setSearchText,
                searchFieldRef = function(a1_2) -- Line: 155; upvalues: a1 (val)
                    a1.searchField = a1_2
                end,
            }
        )
    end

    local createElement = Roact.createElement
    local v3 = {
        SearchButton = Roact.createElement(
            IconButton,
            {
                visible = not searchAreaActive,
                anchorPoint = anchorPoint,
                position = position,
                size = UDim2.new(0, 44, 0, 44),
                zIndex = zIndex,
                iconHorizontalAlignment = Enum.HorizontalAlignment.Right,
                iconSpritePath = ImagePath,
                iconSpriteFrame = Frame,
                onClick = function(a1_2) -- Line: 82; upvalues: a1 (val)
                    a1.props.setSearchAreaActive(true)
                end,
            }
        ),
        SearchBox = Roact.createElement(
            SearchBox,
            {
                anchorPoint = Vector2.new(0, 0.5),
                position = UDim2.new(0, 0, 0.5, 0),
                size = UDim2.new(1, -v2, 0, 28),
                zIndex = zIndex,
                visible = searchAreaActive,
                modalFocused = searchAreaActive,
                onTextChanged = setSearchText,
                onTextBoxFocused = function() -- Line: 96; upvalues: GetFFlagShareGameSearchBoxFocusAnalytics (upval), a1 (val)
                    if GetFFlagShareGameSearchBoxFocusAnalytics() and a1.props.analytics then
                        a1.props.analytics:onSearchFocused()
                    end
                end,
                onTextBoxFocusLost = function(a1_2) -- Line: 101; upvalues: a1 (val)
                    if a1_2 == "" then
                        a1.props.setSearchAreaActive(false)
                    end
                end,
                searchFieldRef = function(a1_2) -- Line: 106; upvalues: a1 (val)
                    a1.searchField = a1_2
                end,
            }
        ),
    }
    local createElement_4 = Roact.createElement
    local v4 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0.5),
        Position = UDim2.new(1, 0, 0.5, 0),
        Size = UDim2.new(0, v1, 1, 0),
        TextSize = u89,
        TextColor3 = GRAY3,
        Font = u84,
        ZIndex = zIndex,
        Visible = searchAreaActive,
    }

    v4[Roact.Ref] = function(a1_2) -- Line: 121; upvalues: cancelText (val), a1 (val)
        if a1_2 then
            a1_2.Text = cancelText

            if not a1.textConnection then
                local PropertyChangedSignal = a1_2:GetPropertyChangedSignal("Text")
                a1.textConnection = PropertyChangedSignal:connect(function()
                    -- Line: 131
                    -- upvalues: a1 (upval), a1_2 (val)
                    a1:setState({cancelText = a1_2.Text})
                end)
            end
        end
    end

    v4[Roact.Event.Activated] = function(a1_2) -- Line: 139; upvalues: a1 (val)
        a1.props.setSearchAreaActive(false)
    end

    v3.Cancel = createElement_4("TextButton", v4)

    return createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            AnchorPoint = anchorPoint,
            Position = position,
            Size = size,
            ZIndex = zIndex,
        },
        v3
    )
end

function v1.didUpdate(a1, a2) -- Line: 162
    local fullWidthSearchBar = a1.props.fullWidthSearchBar

    if a1.searchField then
        if not a1.props.isPageOpen and a2.isPageOpen then
            spawn(function() -- Line: 170; upvalues: fullWidthSearchBar (val), a1 (val)
                if fullWidthSearchBar then
                    a1.props.setSearchAreaActive(false)
                    return
                end

                a1.searchField.Text = ""
            end)
        end

        if fullWidthSearchBar then
            local searchAreaActive = a1.props.searchAreaActive
            local searchAreaActive_2 = a2.searchAreaActive

            if searchAreaActive and not searchAreaActive_2 then
                a1.searchField:CaptureFocus()
                return
            end

            if not searchAreaActive and searchAreaActive_2 then
                a1.searchField.Text = ""
            end
        end
    end
end

return (RoactRodux.UNSTABLE_connect2(
    function(a1, a2) -- Line: 194
        return {
            isPageOpen = a1.Page.IsOpen,
            searchAreaActive = a1.ConversationsSearch.SearchAreaActive,
        }
    end,
    function(a1) -- Line: 199; upvalues: SetSearchAreaActive (val), SetSearchText (val)
        return {
            setSearchAreaActive = function(a1_2) -- Line: 201; upvalues: a1 (val), SetSearchAreaActive (upval)
                a1(SetSearchAreaActive(a1_2))
            end,
            setSearchText = function(a1_2) -- Line: 204; upvalues: a1 (val), SetSearchText (upval)
                a1(SetSearchText(a1_2))
            end,
        }
    end
)(v1))