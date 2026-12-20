-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.InitialView
-- Decompile time: 2.64 ms

local CorePackages = game:GetService("CorePackages")
local Parent = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local PlayerNameLabel = require(Parent.Components.PlayerNameLabel)
local AvatarHeadShot = require(Parent.Components.AvatarHeadShot)
local AssetList = require(Parent.Components.AssetList)
local InspectAndBuyContext = require(Parent.Components.InspectAndBuyContext)
local v1 = Roact.PureComponent:extend("InitialView")

function v1.render(a1)
    -- Line: 13
    -- upvalues: Roact (val), InspectAndBuyContext (val), AvatarHeadShot (val), PlayerNameLabel (val), AssetList (val)
    local view = a1.props.view
    local detailsInformation = a1.props.detailsInformation

    return Roact.createElement(
        InspectAndBuyContext.Consumer,
        {
            render = function(a1)
                -- Line: 18
                -- upvalues: view (val), Roact (upval), detailsInformation (val), AvatarHeadShot (upval)
                -- upvalues: PlayerNameLabel (upval), AssetList (upval)
                local v1 = a1[view]
                return Roact.createElement(
                    "ScrollingFrame",
                    {
                        BackgroundTransparency = 1,
                        ScrollBarThickness = 0,
                        Selectable = false,
                        Position = UDim2.new(0, v1.BorderPaddingSize, 0, 10),
                        Size = UDim2.new(1, -(2 * v1.BorderPaddingSize), 1, -36),
                        ScrollingDirection = Enum.ScrollingDirection.Y,
                        Visible = not detailsInformation.viewingDetails,
                    },
                    {
                        UIListLayout = Roact.createElement(
                            "UIListLayout",
                            {
                                Padding = UDim.new(0, 15),
                                HorizontalAlignment = Enum.HorizontalAlignment.Left,
                                SortOrder = Enum.SortOrder.LayoutOrder,
                            }
                        ),
                        Top = Roact.createElement(
                            "Frame",
                            {
                                BackgroundTransparency = 1,
                                LayoutOrder = 2,
                                Size = UDim2.new(1, 0, 0, v1.TopSizeY),
                            },
                            {
                                UIListLayout = Roact.createElement(
                                    "UIListLayout",
                                    {
                                        Padding = UDim.new(0, 10),
                                        SortOrder = Enum.SortOrder.LayoutOrder,
                                        FillDirection = Enum.FillDirection.Horizontal,
                                    }
                                ),
                                AvatarHeadShot = Roact.createElement(AvatarHeadShot),
                                PlayerNameLabel = Roact.createElement(PlayerNameLabel),
                            }
                        ),
                        AssetList = Roact.createElement(AssetList),
                    }
                )
            end,
        }
    )
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2) -- Line: 53
    return {view = a1.view, detailsInformation = a1.detailsInformation}
end)(v1)