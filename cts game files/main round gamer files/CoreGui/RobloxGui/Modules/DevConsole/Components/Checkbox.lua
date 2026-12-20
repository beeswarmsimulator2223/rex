-- Script path: game:GetService("CoreGui").RobloxGui.Modules.DevConsole.Components.Checkbox
-- Decompile time: 2.18 ms

local CorePackages = game:GetService("CorePackages")
local Constants = require(script.Parent.Parent.Constants)
local Roact = require(CorePackages.Packages.Roact)
local v1 = Roact.Component:extend("Checkbox")

function v1.render(a1) -- Line: 8; upvalues: Constants (val), Roact (val)
    local Size = a1.props.Size
    local Position = a1.props.Position or UDim2.new(0, 0, 0, 0)
    local v1 = a1.props.LayoutOrder or 0
    local Name = a1.props.Name
    local SelectedColor = a1.props.SelectedColor or Constants.Color.SelectedBlue
    local UnselectedColor = a1.props.UnselectedColor or Constants.Color.UnselectedGray
    local OnSelectedStateChanged = a1.props.OnSelectedStateChanged
    local Check = ""
    local v2 = 1
    local v3 = UnselectedColor

    if a1.props.IsSelected then
        Check = Constants.Image.Check
        v2 = 0
        v3 = SelectedColor
    end

    local createElement = Roact.createElement
    local v4 = {
        Size = Size,
        Position = Position,
        Image = Check,
        BackgroundColor3 = v3,
        BackgroundTransparency = 0,
        BorderColor3 = Constants.Color.Text,
        BorderSizePixel = v2,
        LayoutOrder = v1,
    }

    v4[Roact.Event.Activated] = function(a1_2)
        -- Line: 39
        -- upvalues: OnSelectedStateChanged (val), Name (val), a1 (val)
        if OnSelectedStateChanged then
            OnSelectedStateChanged(Name, not a1.props.IsSelected)
        end
    end

    return createElement("ImageButton", v4)
end

return v1