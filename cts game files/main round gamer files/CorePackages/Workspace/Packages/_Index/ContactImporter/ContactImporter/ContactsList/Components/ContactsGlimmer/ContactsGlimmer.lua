-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ContactImporter.ContactImporter.ContactsList.Components.ContactsGlimmer.ContactsGlimmer
-- Decompile time: 3.20 ms

local ContactImporter = script:FindFirstAncestor("ContactImporter")
local dependencies = require(ContactImporter.dependencies)
local Roact = dependencies.Roact
local UIBlox = dependencies.UIBlox
local Skeleton = dependencies.Foundation.Skeleton
local withStyle = UIBlox.Style.withStyle
local v1 = Roact.PureComponent:extend("ContactsGlimmer")

function v1.render(a1) -- Line: 25; upvalues: withStyle (val), Roact (val), Skeleton (val)
    local props = a1.props
    return withStyle(function(a1_2) -- Line: 28; upvalues: Roact (upval), props (val), a1 (val), Skeleton (upval)
        local createElement = Roact.createElement
        local v1 = {
            BackgroundTransparency = 1,
            LayoutOrder = props.layoutOrder,
            Size = UDim2.new(1, 0, 0, 72),
        }
        local v2 = {}
        local createElement_2 = Roact.createElement
        local v3 = {BackgroundTransparency = 1, Size = UDim2.new(1, 0, 1, 0)}
        local v4 = {
            Layout = Roact.createElement(
                "UIListLayout",
                {
                    FillDirection = Enum.FillDirection.Horizontal,
                    VerticalAlignment = Enum.VerticalAlignment.Bottom,
                    SortOrder = Enum.SortOrder.LayoutOrder,
                    Padding = UDim.new(0, 0),
                }
            ),
        }
        local createElement_4 = Roact.createElement
        local v5 = {Size = UDim2.new(1, -68, 1, 0), BackgroundTransparency = 1}
        v5[Roact.Event.Activated] = a1.openBlankProfileView
        v5.LayoutOrder = 2
        v5.BackgroundColor3 = Color3.fromRGB(222, 22, 222)
        v4.middleGroup = createElement_4(
            "Frame",
            v5,
            {
                Layout = Roact.createElement(
                    "UIListLayout",
                    {
                        FillDirection = Enum.FillDirection.Vertical,
                        HorizontalAlignment = Enum.HorizontalAlignment.Left,
                        VerticalAlignment = Enum.VerticalAlignment.Center,
                        SortOrder = Enum.SortOrder.LayoutOrder,
                        Padding = UDim.new(0, 10),
                    }
                ),
                Padding = Roact.createElement(
                    "UIPadding",
                    {PaddingLeft = UDim.new(0, 12)}
                ),
                PlayerName = Roact.createElement(
                    Skeleton,
                    {LayoutOrder = 1, Size = UDim2.fromOffset(90, 14)}
                ),
                ContextualInfo = Roact.createElement(
                    Skeleton,
                    {LayoutOrder = 2, Size = UDim2.fromOffset(160, 14)}
                ),
            }
        )
        v2.entryContent = createElement_2("Frame", v3, v4)
        v2.Divider = Roact.createElement(
            "Frame",
            {
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 0, 1),
                Position = UDim2.new(0, 0, 1, 0),
                BackgroundColor3 = a1_2.Theme.Divider.Color,
                BackgroundTransparency = a1_2.Theme.Divider.Transparency,
            }
        )

        return createElement("Frame", v1, v2)
    end)
end

return v1