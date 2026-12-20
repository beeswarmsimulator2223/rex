-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Settings.Pages.ShareGame.PresenceUtil
-- Decompile time: 1.55 ms

local CorePackages = game:GetService("CorePackages")
local React = require(CorePackages.Packages.React)
local UIBlox = require(CorePackages.Packages.UIBlox)
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local IconSize = UIBlox.App.Constant.IconSize
local Images = UIBlox.App.ImageSet.Images
local v1 = {Offline = "OFFLINE", Online = "ONLINE", InGame = "IN_GAME", InStudio = "IN_STUDIO"}
local u23 = {}
u23[v1.Online] = {
    Image = "component_assets/circle_16",
    Color = Color3.fromRGB(0, 180, 109),
    Size = UDim2.new(0, 12, 0, 12),
}
u23[v1.InGame] = {Image = "icons/menu/games_small"}
u23[v1.InStudio] = {Image = "icons/logo/studiologo_small"}

return {
    PresenceType = v1,
    GetIcon = function(a1)
        -- Line: 36
        -- upvalues: u23 (val), React (val), ImageSetLabel (val), Images (val), IconSize (val)
        -- types: a1: string
        local v1 = u23[a1]

        if not v1 then
            return
        end

        local createElement = React.createElement
        local v2 = {BackgroundTransparency = 1, Image = Images[v1.Image], ImageColor3 = v1.Color}
        local Size = v1.Size or UDim2.new(0, IconSize.Small, 0, IconSize.Small)
        v2.Size = Size

        return createElement(ImageSetLabel, v2)
    end,
}