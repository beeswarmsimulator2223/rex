-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.SearchBox
-- Decompile time: 6.59 ms

local CorePackages = game:GetService("CorePackages")
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Roact = require(CorePackages.Packages.Roact)
local Constants = require(RobloxGui.Modules.Settings.Pages.ShareGame.Constants)
local v1 = Roact.Component:extend("SearchBox")
local ShareGameIcons = require(RobloxGui.Modules.Settings.Pages.ShareGame.Spritesheets.ShareGameIcons)
local ImagePath = ShareGameIcons:GetImagePath()
local Frame = ShareGameIcons:GetFrame("search_border")
local u50 = Rect.new(3, 3, 4, 4)
local Frame_2 = ShareGameIcons:GetFrame("search_small")
local Frame_3 = ShareGameIcons:GetFrame("clear")
local ShareGame = RobloxGui.Modules.Settings.Pages.ShareGame
local Theme = require(RobloxGui.Modules.Settings.Theme)
local u72 = require(ShareGame.getTranslator)()

function v1.init(a1) -- Line: 37
    a1.state = {isTextWritten = false}
    a1.searchField = nil
end

function v1.render(a1)
    -- Line: 44
    -- upvalues: Roact (val), ImagePath (val), Frame (val), u50 (val), ImagePath (val), Frame_2 (val), Constants (val)
    -- upvalues: u72 (val), Theme (val), ImagePath (val), Frame_3 (val)
    local anchorPoint = a1.props.anchorPoint
    local onTextBoxFocusLost = a1.props.onTextBoxFocusLost
    local onTextBoxFocused = a1.props.onTextBoxFocused
    local position = a1.props.position
    local searchFieldRef = a1.props.searchFieldRef
    local size = a1.props.size
    local visible = a1.props.visible
    local zIndex = a1.props.zIndex
    local isTextWritten = a1.state.isTextWritten
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        AnchorPoint = anchorPoint,
        Position = position,
        Size = size,
        Visible = visible,
        Image = ImagePath,
        ImageRectOffset = Frame.offset,
        ImageRectSize = Frame.size,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = u50,
        ZIndex = zIndex,
    }
    local v2 = {
        UIPadding = Roact.createElement(
            "UIPadding",
            {
                PaddingLeft = UDim.new(0, 8),
                PaddingRight = UDim.new(0, 8),
                PaddingTop = UDim.new(0, 6),
                PaddingBottom = UDim.new(0, 6),
            }
        ),
        SearchIcon = Roact.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                Image = ImagePath,
                ImageRectOffset = Frame_2.offset,
                ImageRectSize = Frame_2.size,
                Size = UDim2.new(0, 16, 0, 16),
                ZIndex = zIndex,
            }
        ),
    }
    local createElement_4 = Roact.createElement
    local v3 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(0, 0.5),
        Position = UDim2.new(0, 28, 0.5, 0),
        Size = UDim2.new(1, -56, 1, 0),
        ClearTextOnFocus = false,
        PlaceholderColor3 = Constants.Color.GRAY3,
        PlaceholderText = u72:FormatByKey("Feature.SettingsHub.Label.SearchForFriendsPlaceholder.FriendsRename"),
        Text = "",
        TextColor3 = Constants.Color.WHITE,
        TextWrapped = true,
        TextXAlignment = Enum.TextXAlignment.Left,
        TextSize = Theme.textSize(16),
        Font = Theme.font(Enum.Font.SourceSans),
        ZIndex = zIndex,
    }

    v3[Roact.Ref] = function(a1_2) -- Line: 99; upvalues: a1 (val), searchFieldRef (val)
        a1.searchField = a1_2

        if searchFieldRef then
            searchFieldRef(a1_2)
        end
    end

    v3[Roact.Event.Focused] = function() -- Line: 108; upvalues: onTextBoxFocused (val)
        if onTextBoxFocused then
            onTextBoxFocused()
        end
    end

    v3[Roact.Event.FocusLost] = function(a1) -- Line: 113; upvalues: onTextBoxFocusLost (val)
        if onTextBoxFocusLost then
            onTextBoxFocusLost(a1.Text)
        end
    end

    v2.SearchField = createElement_4("TextBox", v3)
    local createElement_5 = Roact.createElement
    v3 = {
        BackgroundTransparency = 1,
        AnchorPoint = Vector2.new(1, 0),
        Position = UDim2.new(1, 0, 0, 0),
        Size = UDim2.new(0, 16, 0, 16),
        Image = ImagePath,
        ImageRectOffset = Frame_3.offset,
        ImageRectSize = Frame_3.size,
        ZIndex = zIndex,
        Visible = isTextWritten,
    }

    v3[Roact.Event.Activated] = function() -- Line: 129; upvalues: a1 (val)
        if a1.searchField then
            a1.searchField.Text = ""
            a1.searchField:CaptureFocus()
        end
    end

    v2.ClearButton = createElement_5("ImageButton", v3)

    return createElement("ImageLabel", v1, v2)
end

function v1.didMount(a1) -- Line: 142
    local searchField = a1.searchField
    local onTextChanged = a1.props.onTextChanged

    if searchField then
        a1.textBoxChangedConnection = (searchField:GetPropertyChangedSignal("Text")):Connect(function()
            -- Line: 147
            -- upvalues: searchField (val), a1 (val), onTextChanged (val)
            local Text = searchField.Text
            a1:setState({isTextWritten = 0 < (Text:len())})
            onTextChanged(Text)
        end)
    end
end

function v1.willUnmount(a1) -- Line: 157
    if a1.textBoxChangedConnection then
        a1.textBoxChangedConnection:Disconnect()
    end
end

return v1