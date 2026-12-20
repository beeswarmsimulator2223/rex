-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.Presentation.GamepadMenu.ChatIcon
-- Decompile time: 1.76 ms

local CorePackages = game:GetService("CorePackages")
local Roact = require(CorePackages.Packages.Roact)
local t = require(CorePackages.Packages.t)
local UIBlox = require(CorePackages.Packages.UIBlox)
local RoactRodux = require(CorePackages.Packages.RoactRodux)
local withStyle = UIBlox.Core.Style.withStyle
local Images = UIBlox.App.ImageSet.Images
local ImageSetLabel = UIBlox.Core.ImageSet.ImageSetLabel
local Badge = UIBlox.App.Indicator.Badge
local u33 = Images["icons/menu/chat_on"]
local u34 = Images["icons/menu/chat_off"]
local v1 = Roact.PureComponent:extend("ChatIcon")
v1.validateProps = t.strictInterface({chatVisible = t.boolean, unreadMessages = t.integer})

function v1.render(a1)
    -- Line: 24
    -- upvalues: withStyle (val), u33 (val), u34 (val), Roact (val), ImageSetLabel (val), Badge (val)
    return withStyle(function(a1_2)
        -- Line: 25
        -- upvalues: u33 (upval), a1 (val), u34 (upval), Roact (upval), ImageSetLabel (upval), Badge (upval)
        local Theme = a1_2.Theme
        local v1 = u33

        if not a1.props.chatVisible then
            v1 = u34
        end

        local createElement = Roact.createElement
        local v2 = ImageSetLabel
        local v3 = {
            BackgroundTransparency = 1,
            ZIndex = 2,
            Size = UDim2.fromScale(1, 1),
            Image = v1,
            ImageColor3 = Theme.IconEmphasis.Color,
            ImageTransparency = Theme.IconEmphasis.Transparency,
        }
        local v4 = {}
        local v5 = false

        if 0 < a1.props.unreadMessages then
            v5 = Roact.createElement(
                Badge,
                {
                    hasShadow = false,
                    position = UDim2.new(0, 24, 0.5, 0),
                    anchorPoint = Vector2.new(0, 0.5),
                    value = a1.props.unreadMessages,
                }
            )
        end

        v4.Badge = v5

        return createElement(v2, v3, v4)
    end)
end

return RoactRodux.UNSTABLE_connect2(
    function(a1) -- Line: 52
        return {chatVisible = a1.chat.visible, unreadMessages = a1.chat.unreadMessages}
    end,
    nil
)(v1)