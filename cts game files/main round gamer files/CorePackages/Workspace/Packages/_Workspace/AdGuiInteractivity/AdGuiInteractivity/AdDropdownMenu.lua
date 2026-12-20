-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AdGuiInteractivity.AdGuiInteractivity.AdDropdownMenu
-- Decompile time: 16.78 ms

local Parent = script.Parent.Parent
local Roact = require(Parent.Roact)
local UIBlox = require(Parent.UIBlox)
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Interactable = UIBlox.Core.Control.Interactable
local RobloxTranslator = require(Parent.RobloxTranslator)
local u24 = RobloxTranslator:FormatByKey("CoreScripts.Ads.Label.WhyThisAd")
local u28 = RobloxTranslator:FormatByKey("CoreScripts.Ads.Label.ReportAd")
local u29 = Images["icons/actions/info"]
local u30 = Images["icons/actions/feedback"]
local u38 = require(script.Parent.Flags).GetAdGuiInteractivityPixelsPerStud() / 50

local function applyScalingUDim(a1) -- Line: 20; upvalues: u38 (val); types: a1: UDim2
    return UDim.new(a1.Scale, a1.Offset * u38)
end

local function applyScalingUDim2(a1) -- Line: 24; upvalues: u38 (val); types: a1: Vector2
    return UDim2.new(a1.X.Scale, a1.X.Offset * u38, a1.Y.Scale, a1.Y.Offset * u38)
end

local function applyScalingNumber(a1) -- Line: 28; upvalues: u38 (val); types: a1: number
    return a1 * u38
end

local function WhyThisAdRow(a1)
    -- Line: 41
    -- upvalues: Roact (val), Interactable (val), u38 (val), ImageSetLabel (val), u29 (val), u24 (val)
    -- types: a1: table
    local createElement = Roact.createElement
    local v1 = {AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1}
    v1[Roact.Event.Activated] = a1.onWhyThisAdActivated

    function v1.onStateChanged() -- Line: 46
    end

    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {}
    local v4 = UDim.new(0, 10)
    v3.CornerRadius = UDim.new(v4.Scale, v4.Offset * u38)
    v2.UICorner = createElement_2("UICorner", v3)
    local createElement_3 = Roact.createElement
    v3 = {}
    v4 = UDim.new(0, 16)
    v3.PaddingTop = UDim.new(v4.Scale, v4.Offset * u38)
    v4 = UDim.new(0, 8)
    v3.PaddingBottom = UDim.new(v4.Scale, v4.Offset * u38)
    v4 = UDim.new(0, 16)
    v3.PaddingLeft = UDim.new(v4.Scale, v4.Offset * u38)
    v4 = UDim.new(0, 48)
    v3.PaddingRight = UDim.new(v4.Scale, v4.Offset * u38)
    v2.UIPadding = createElement_3("UIPadding", v3)
    local createElement_4 = Roact.createElement
    v3 = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }
    v4 = UDim.new(0, 16)
    v3.Padding = UDim.new(v4.Scale, v4.Offset * u38)
    v2.UIListLayout = createElement_4("UIListLayout", v3)
    local createElement_5 = Roact.createElement
    v3 = {BackgroundTransparency = 1, Image = u29}
    v4 = UDim2.fromOffset(24, 24)
    v3.Size = UDim2.new(v4.X.Scale, v4.X.Offset * u38, v4.Y.Scale, v4.Y.Offset * u38)
    v2.Icon = createElement_5(ImageSetLabel, v3)
    v2.TextLabel = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextScaled = false,
            TextWrapped = true,
            Text = u24,
            TextColor3 = Color3.new(1, 1, 1),
            Font = Enum.Font.GothamMedium,
            TextSize = 24 * u38,
            AutomaticSize = Enum.AutomaticSize.XY,
        }
    )

    return createElement(Interactable, v1, v2)
end

local function ReportAdRow(a1)
    -- Line: 81
    -- upvalues: Roact (val), Interactable (val), u38 (val), ImageSetLabel (val), u30 (val), u28 (val)
    -- types: a1: table
    local createElement = Roact.createElement
    local v1 = {AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1}
    v1[Roact.Event.Activated] = a1.onReportAdActivated

    function v1.onStateChanged() -- Line: 86
    end

    local v2 = {}
    local createElement_2 = Roact.createElement
    local v3 = {}
    local v4 = UDim.new(0, 10)
    v3.CornerRadius = UDim.new(v4.Scale, v4.Offset * u38)
    v2.UICorner = createElement_2("UICorner", v3)
    local createElement_3 = Roact.createElement
    v3 = {}
    v4 = UDim.new(0, 8)
    v3.PaddingTop = UDim.new(v4.Scale, v4.Offset * u38)
    v4 = UDim.new(0, 16)
    v3.PaddingBottom = UDim.new(v4.Scale, v4.Offset * u38)
    v4 = UDim.new(0, 16)
    v3.PaddingLeft = UDim.new(v4.Scale, v4.Offset * u38)
    v4 = UDim.new(0, 48)
    v3.PaddingRight = UDim.new(v4.Scale, v4.Offset * u38)
    v2.UIPadding = createElement_3("UIPadding", v3)
    local createElement_4 = Roact.createElement
    v3 = {
        FillDirection = Enum.FillDirection.Horizontal,
        HorizontalAlignment = Enum.HorizontalAlignment.Left,
        VerticalAlignment = Enum.VerticalAlignment.Center,
    }
    v4 = UDim.new(0, 16)
    v3.Padding = UDim.new(v4.Scale, v4.Offset * u38)
    v2.UIListLayout = createElement_4("UIListLayout", v3)
    local createElement_5 = Roact.createElement
    v3 = {BackgroundTransparency = 1, Image = u30}
    v4 = UDim2.fromOffset(24, 24)
    v3.Size = UDim2.new(v4.X.Scale, v4.X.Offset * u38, v4.Y.Scale, v4.Y.Offset * u38)
    v2.Icon = createElement_5(ImageSetLabel, v3)
    v2.TextLabel = Roact.createElement(
        "TextLabel",
        {
            BackgroundTransparency = 1,
            TextScaled = false,
            TextWrapped = true,
            Text = u28,
            TextColor3 = Color3.new(1, 1, 1),
            Font = Enum.Font.GothamMedium,
            TextSize = 24 * u38,
            AutomaticSize = Enum.AutomaticSize.XY,
        }
    )

    return createElement(Interactable, v1, v2)
end

function AdDropdownMenu(a1)
    -- Line: 121
    -- upvalues: Roact (val), u38 (val), WhyThisAdRow (val), ReportAdRow (val)
    -- types: a1: table
    local createElement = Roact.createElement
    local v1 = {Visible = a1.showDropDownMenu}
    local Position = a1.Position or UDim2.new(0.5, 0, 0.5, 0)
    v1.Position = Position
    v1.BackgroundColor3 = Color3.new(0, 0, 0)
    v1.BackgroundTransparency = a1.transparency
    local AnchorPoint = a1.AnchorPoint or Vector2.new(0.5, 0.5)
    v1.AnchorPoint = AnchorPoint
    local v2 = UDim2.new(0.24, 0, 0.12, 0)
    v1.Size = UDim2.new(v2.X.Scale, v2.X.Offset * u38, v2.Y.Scale, v2.Y.Offset * u38)
    v1.AutomaticSize = Enum.AutomaticSize.XY
    local v3 = {}
    local createElement_2 = Roact.createElement
    local v4 = {}
    local v5 = UDim.new(0, 10)
    v4.CornerRadius = UDim.new(v5.Scale, v5.Offset * u38)
    v3.UICorner = createElement_2("UICorner", v4)
    v3.UIListLayout = Roact.createElement(
        "UIListLayout",
        {
            FillDirection = Enum.FillDirection.Vertical,
            HorizontalAlignment = Enum.HorizontalAlignment.Left,
            VerticalAlignment = Enum.VerticalAlignment.Center,
        }
    )
    v3[1] = (WhyThisAdRow(a1))
    v3[2] = ReportAdRow(a1)

    return createElement("Frame", v1, v3)
end

return AdDropdownMenu