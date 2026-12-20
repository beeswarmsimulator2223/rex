-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameTile.GameTile.Footer.FriendIcon
-- Decompile time: 4.84 ms

local Parent = script:FindFirstAncestor("GameTile").Parent
local Roact = require(Parent.Roact)
local UserLib = require(Parent.UserLib)
local Constants = UserLib.Utils.Constants
local getRbxthumbWithTypeSizeAndOptions = UserLib.Utils.getRbxthumbWithTypeSizeAndOptions
local Constants_2 = require(Parent.AppChat.Constants)
local ImageSetLabel = require(Parent.UIBlox).Core.ImageSet.ImageSetLabel
local GetImageData = require(Parent.RobloxAppAssets).GetImageData
local Colors = (require(Parent.Style)).Colors
local v1 = Roact.PureComponent:extend("FriendIcon")
v1.defaultProps = {layoutOrder = 0, showBackground = true, maskColor = Colors.White}

function v1.render(a1)
    -- Line: 25
    -- upvalues: Constants_2 (val), getRbxthumbWithTypeSizeAndOptions (val), Constants (val), Roact (val)
    -- upvalues: ImageSetLabel (val), GetImageData (val)
    local user = a1.props.user
    local dotSize = a1.props.dotSize
    local itemSize = a1.props.itemSize
    local layoutOrder = a1.props.layoutOrder
    local showBackground = a1.props.showBackground
    local maskColor = a1.props.maskColor
    local v1 = dotSize ~= nil
    local PresenceIndicatorSizeKey = Constants_2:GetPresenceIndicatorSizeKey(dotSize)
    local v2 = nil
    local v3 = nil

    if user then
        if v1 then
            v3 = Constants_2.PresenceIndicatorImagesBySize[PresenceIndicatorSizeKey][user.presence]
        end

        v2 = getRbxthumbWithTypeSizeAndOptions(user.id, Constants.RbxthumbTypes.AvatarHeadShot, 48)
    end

    local createElement = Roact.createElement
    local v4 = {BorderSizePixel = 0, BackgroundColor3 = Color3.fromRGB(209, 209, 209)}
    v4.BackgroundTransparency = if not showBackground then 1 else 0
    v4.LayoutOrder = layoutOrder
    v4.Size = UDim2.new(0, itemSize, 0, itemSize)
    local v5 = {
        Profile = Roact.createElement(
            ImageSetLabel,
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                ZIndex = 1,
                Image = GetImageData(v2) or v2,
                Size = UDim2.new(0, itemSize, 0, itemSize),
            }
        ),
    }
    local v6 = showBackground
        and Roact.createElement(
            "ImageLabel",
            {
                BackgroundTransparency = 1,
                BorderSizePixel = 0,
                Image = "rbxasset://textures/ui/LuaApp/graphic/gr-avatar-frame-36x36.png",
                ZIndex = 2,
                ImageColor3 = maskColor,
                Size = UDim2.new(0, itemSize, 0, itemSize),
            }
        )
        or nil
    v5.Mask = v6
    v6 = showBackground
        and v1
            and Roact.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 3,
                    Image = v3,
                    Position = UDim2.new(1, -dotSize, 1, -dotSize),
                    Size = UDim2.new(0, dotSize, 0, dotSize),
                }
            )
        or nil
    v5.Dot = v6

    return createElement("Frame", v4, v5)
end

return v1