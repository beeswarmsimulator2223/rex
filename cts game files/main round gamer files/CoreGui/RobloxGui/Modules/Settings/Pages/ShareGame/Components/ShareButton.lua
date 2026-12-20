-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.ShareButton
-- Decompile time: 2.98 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local RobloxGui = game:GetService("CoreGui"):WaitForChild("RobloxGui")
local Theme = require(RobloxGui.Modules.Settings.Theme)
local u26 = Theme.font(Enum.Font.SourceSansSemibold, "Semibold")
local u29 = Theme.textSize(19)
local u34 = Color3.fromRGB(222, 225, 227)
local u39 = Color3.fromRGB(255, 255, 255)
local v1 = Roact.PureComponent:extend("ShareButton")

function v1.init(a1) -- Line: 14
    a1.state = {isHovering = false}
end

function v1.render(a1) -- Line: 20; upvalues: Roact (val), u34 (val), u39 (val), Theme (val), u29 (val), u26 (val)
    local size = a1.props.size
    local layoutOrder = a1.props.layoutOrder
    local onShare = a1.props.onShare
    local isEnabled = a1.props.isEnabled
    local text = a1.props.text
    local v1 = {}
    local createElement = Roact.createElement
    local v2 = {ApplyStrokeMode = Enum.ApplyStrokeMode.Border}
    v2.Color = if not a1.state.isHovering then u39 else if not isEnabled then u39 else u34
    v2.Thickness = Theme.DefaultStokeThickness
    v2.Transparency = if not isEnabled then 0.5 else 0
    v1.Border = createElement("UIStroke", v2)
    v1.UICorner = Roact.createElement(
        "UICorner",
        {CornerRadius = Theme.DefaultCornerRadius}
    )
    local createElement_3 = Roact.createElement
    v2 = {
        LayoutOrder = layoutOrder,
        Size = size,
        Text = text,
        TextSize = u29,
        Font = u26,
        AutoButtonColor = false,
    }
    v2.BackgroundColor3 = if not a1.state.isHovering then
        u39
    else
        if not isEnabled then u39 else u34
    v2.Transparency = if not isEnabled then 0.5 else 0

    v2[Roact.Event.Activated] = function() -- Line: 48; upvalues: isEnabled (val), onShare (val)
        if isEnabled then
            onShare()
        end
    end

    v2[Roact.Event.InputBegan] = function() -- Line: 53; upvalues: a1 (val)
        a1:setState({isHovering = true})
    end

    v2[Roact.Event.InputEnded] = function() -- Line: 56; upvalues: a1 (val)
        a1:setState({isHovering = false})
    end

    return createElement_3("TextButton", v2, v1)
end

return v1