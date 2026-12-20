-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Components.AlertView.CheckIcon
-- Decompile time: 1.69 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local Images = require(script.Parent.Images)
local v1 = Roact.PureComponent:extend("CheckIcon")
v1.defaultProps = {
    checked = false,
    onActivated = function() -- Line: 11
    end,
}

function v1.render(a1) -- Line: 14; upvalues: Images (val), UIBlox (val), Roact (val)
    local checkFill

    if not a1.props.checked then
        checkFill = Images.checkStroke
    else
        checkFill = Images.checkFill

        if not checkFill then
            checkFill = Images.checkStroke
        end
    end

    return UIBlox.Style.withStyle(function(a1_2) -- Line: 16; upvalues: Roact (upval), checkFill (val), a1 (val)
        local createElement = Roact.createElement
        local v1 = {BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.new(0, 17, 0, 17)}
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = {
            AutoButtonColor = false,
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            Image = checkFill.Image,
            ImageRectOffset = checkFill.ImageRectOffset,
            ImageRectSize = checkFill.ImageRectSize,
            ImageColor3 = a1_2.Theme.UIDefault.Color,
            ScaleType = Enum.ScaleType.Slice,
            Size = UDim2.new(1, 0, 1, 0),
            SliceCenter = checkFill.SliceCenter,
        }
        v3[Roact.Event.MouseButton1Click] = a1.props.onActivated
        v2.Button = createElement_2("ImageButton", v3)

        return createElement("Frame", v1, v2)
    end)
end

return v1