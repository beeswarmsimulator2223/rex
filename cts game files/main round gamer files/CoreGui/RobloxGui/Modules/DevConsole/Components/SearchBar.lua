-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.SearchBar
-- Decompile time: 2.84 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local ScrollingTextBox = require(script.Parent.ScrollingTextBox)
local Constants = require(script.Parent.Parent.Constants)
local v1 = Roact.Component:extend("SearchBar")

function v1.render(a1) -- Line: 18; upvalues: Roact (val), Constants (val), ScrollingTextBox (val)
    local size = a1.props.size
    local pos = a1.props.pos
    local frameHeight = a1.props.frameHeight
    local textSize = a1.props.textSize
    local font = a1.props.font
    local searchTerm = a1.props.searchTerm
    local layoutOrder = a1.props.layoutOrder
    local visible = a1.props.visible
    local showClear = a1.props.showClear
    local v1 = frameHeight * 0.6
    local createElement = Roact.createElement
    local v2 = {
        Size = size,
        Position = pos,
        BackgroundColor3 = Constants.Color.UnselectedGray,
        BorderColor3 = Constants.Color.BorderGray,
        Visible = visible,
        LayoutOrder = layoutOrder,
    }
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {
        Name = "SearchIcon",
        BackgroundTransparency = 1,
        Size = UDim2.new(0, v1, 0, v1),
        Position = UDim2.new(0, 10, 0.5, -v1 / 2),
        Image = Constants.Image.Search,
    }
    v3.SearchImage = createElement_2("ImageLabel", v4)
    local v5 = showClear

    if v5 then
        local createElement_3 = Roact.createElement
        v4 = {
            Size = UDim2.new(0, -v1, 0, v1),
            Position = UDim2.new(1, -10, 0.5, -v1 / 2),
            BackgroundTransparency = 1,
            Image = Constants.Image.Clear,
        }
        v4[Roact.Event.InputEnded] = a1.props.cancelInput
        v5 = createElement_3("ImageButton", v4)
    end

    v3.ClearButton = v5
    local createElement_4 = Roact.createElement
    v4 = {}
    v4.Text = searchTerm and searchTerm or ""
    v4.TextSize = textSize
    v4.Font = font
    v4.Size = UDim2.new(1, -(2 * frameHeight), 1, 0)
    v4.Position = UDim2.new(0, 20 + v1, 0, 0)
    v4.ShowNativeInput = true
    v4.TextColor3 = Constants.Color.Text
    v4.BackgroundTransparency = 1
    v4.TextXAlignment = 0
    v4.ClearTextOnFocus = false
    v4.PlaceholderText = "Search"
    v4[Roact.Ref] = a1.props.refForParent
    v4.TextBoxFocusLost = a1.props.focusLost
    v3.InputField = createElement_4(ScrollingTextBox, v4)

    return createElement("Frame", v2, v3)
end

return v1