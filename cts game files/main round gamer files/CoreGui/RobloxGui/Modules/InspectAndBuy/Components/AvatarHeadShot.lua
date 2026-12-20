-- Script path: game:GetService("CoreGui").RobloxGui.Modules.InspectAndBuy.Components.AvatarHeadShot
-- Decompile time: 1.93 ms

local CorePackages = game:GetService("CorePackages")
local CoreGui = game:GetService("CoreGui")
local Parent_2 = script.Parent.Parent
local Roact = require(CorePackages.Packages.Roact)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local Colors = require(Parent_2.Colors)
local v1 = Roact.PureComponent:extend("AvatarHeadShot")
local Modules = CoreGui:WaitForChild("RobloxGui"):WaitForChild("Modules")
local Headshot = require(Modules.Common.LegacyThumbnailUrls).Headshot

function v1.render(a1) -- Line: 19; upvalues: Headshot (val), Roact (val), Colors (val)
    local playerId = a1.props.playerId
    local v1 = nil

    if playerId and playerId ~= "" then
        v1 = Headshot:format(playerId, 48, 48)
    end

    if not v1 then
        return nil
    end

    return Roact.createElement(
        "ImageLabel",
        {
            BorderSizePixel = 0,
            LayoutOrder = 1,
            Size = UDim2.new(0, 48, 0, 48),
            BackgroundColor3 = Colors.GrayBackground,
            Image = v1,
        },
        {
            MaskFrame = Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    Image = "rbxasset://textures/ui/LuaApp/graphic/gr-avatar mask-90x90.png",
                    Size = UDim2.new(1, 0, 1, 0),
                    ImageColor3 = Colors.Carbon,
                }
            ),
        }
    )
end

return RoactRodux.UNSTABLE_connect2(function(a1, a2) -- Line: 50
    return {playerId = a1.playerId}
end)(v1)