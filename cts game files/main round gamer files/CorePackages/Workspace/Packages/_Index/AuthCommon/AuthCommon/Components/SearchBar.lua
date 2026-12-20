-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Components.SearchBar
-- Decompile time: 2.95 ms

local Parent = script:FindFirstAncestor("AuthCommon").Parent
local AppFonts = require(Parent.Style).AppFonts
local Roact = require(Parent.Roact)
local ImageSetLabel = require(Parent.UIBlox).Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local v1 = Roact.PureComponent:extend("LoginSearchBar")

function v1.init(a1) -- Line: 31
    a1.state = {longText = false}
    a1.lastInput = 0

    function a1.searchTextChanged(a1_2) -- Line: 38; upvalues: a1 (val); types: a1_2: userdata
        local u6 = a1_2.AbsoluteSize.X < a1_2.TextBounds.X

        if u6 ~= a1.state.longText then
            a1_2.TextXAlignment = u6 and Enum.TextXAlignment.Right
                or Enum.TextXAlignment.Left
            spawn(function() -- Line: 42; upvalues: a1 (upval), u6 (val)
                a1:setState({longText = u6})
            end)
        end

        if a1.props.TextChanged then
            a1.lastInput = a1.lastInput + 1
            local lastInput = a1.lastInput

            wait(0.3)

            if lastInput == a1.lastInput then
                a1.props.TextChanged(a1_2)
            end
        end
    end
end

function v1.render(a1) -- Line: 64; upvalues: Roact (val), ImageSetLabel (val), GetImageData (val), AppFonts (val)
    local props = a1.props
    local Offset = props.Size.Y.Offset
    local IconSize = props.IconSize
    local TextSize = props.TextSize
    local PlaceholderText = props.PlaceholderText
    local PlaceholderColor3 = props.PlaceholderColor3
    local Text = props.Text
    local TextColor3 = props.TextColor3
    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Size = props.Size,
        Position = props.Position,
        Image = GetImageData("LuaApp/buttons/buttonFill") or "LuaApp/buttons/buttonFill",
        ImageColor3 = props.ImageColor3,
        ScaleType = Enum.ScaleType.Slice,
        SliceCenter = Rect.new(8, 8, 9, 9),
    }
    local v2 = {
        SearchIcon = Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                Size = UDim2.new(0, IconSize, 0, IconSize),
                Position = UDim2.new(0, Offset * 0.5, 0, Offset * 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                Image = GetImageData("LuaApp/icons/ic-search-new") or "LuaApp/icons/ic-search-new",
                ImageColor3 = TextColor3,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {
        Size = UDim2.new(1, -Offset - 10, 1, 0),
        Position = UDim2.new(0, Offset, 0, 0),
        TextSize = TextSize,
        TextColor3 = TextColor3,
        PlaceholderText = PlaceholderText,
        PlaceholderColor3 = PlaceholderColor3,
        Font = AppFonts.default:getDefault(),
    }
    v3.TextXAlignment = a1.state.longText and Enum.TextXAlignment.Right
        or Enum.TextXAlignment.Left
    v3.BackgroundTransparency = 1
    v3.Text = Text
    v3.ClearTextOnFocus = false
    v3.ClipsDescendants = true
    v3[Roact.Change.Text] = a1.searchTextChanged
    v2.SearchInput = createElement_3("TextBox", v3)

    return createElement(ImageSetLabel, v1, v2)
end

return v1