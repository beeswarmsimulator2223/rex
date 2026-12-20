-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.Components.LoadingFriendsPage
-- Decompile time: 2.02 ms

local CorePackages = game:GetService("CorePackages")
game:GetService("CoreGui"):WaitForChild("RobloxGui")

local LoadingBar = require(CorePackages.Workspace.Packages.AppBlox).LoadingBar
local Roact = require(CorePackages.Packages.Roact)
local v1 = Roact.PureComponent:extend("LoadingFriendsPage")

function v1.render(a1) -- Line: 14; upvalues: Roact (val), LoadingBar (val)
    local LayoutOrder = a1.props.LayoutOrder
    local ZIndex = a1.props.ZIndex
    local u5 = 0

    local function incrementLayoutOrder() -- Line: 20; upvalues: u5 (ref)
        u5 = u5 + 1
        return u5
    end

    local createElement = Roact.createElement
    local v1 = {
        BackgroundTransparency = 1,
        Size = UDim2.new(1, 0, 1, 0),
        LayoutOrder = LayoutOrder,
        ZIndex = ZIndex,
    }
    local v2 = {
        listLayout = Roact.createElement(
            "UIListLayout",
            {
                FillDirection = Enum.FillDirection.Vertical,
                HorizontalAlignment = Enum.HorizontalAlignment.Center,
                VerticalAlignment = Enum.VerticalAlignment.Center,
                SortOrder = Enum.SortOrder.LayoutOrder,
            }
        ),
    }
    local createElement_3 = Roact.createElement
    local v3 = {BackgroundTransparency = 1, Size = UDim2.new(0, 70, 0, 16)}
    u5 = u5 + 1
    v3.LayoutOrder = u5
    v3.ZIndex = ZIndex
    v2.loadingIndicator = createElement_3(
        "Frame",
        v3,
        {
            loadingBar = Roact.createElement(
                LoadingBar,
                {ZIndex = ZIndex}
            ),
        }
    )

    return (createElement("Frame", v1, v2))
end

return v1