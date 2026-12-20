-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceUIKit.AvatarExperienceUIKit.BackgroundLayers.BackgroundImage
-- Decompile time: 1.85 ms

local Parent = script:FindFirstAncestor("AvatarExperienceUIKit").Parent
local React = require(Parent.React)
local Dash = require(Parent.Dash)
local connectImageLoaded = require(script.Parent.connectImageLoaded)
local FFlagAXBackgroundImageOnLoaded = require(Parent.AvatarExperienceFlags).FFlagAXBackgroundImageOnLoaded
local u21 = {resourceIdentifier = ""}
u21.anchorPoint = Vector2.new(0.5, 0.5)
u21.color = Color3.fromRGB(255, 255, 255)
u21.position = UDim2.fromScale(0.5, 0.5)
u21.scaleType = Enum.ScaleType.Fit

return function(a1)
    -- Line: 31
    -- upvalues: Dash (val), u21 (val), FFlagAXBackgroundImageOnLoaded (val), React (val), connectImageLoaded (val)
    -- types: a1: table
    local v1 = Dash.join(u21, a1)
    local v2 = nil

    if FFlagAXBackgroundImageOnLoaded then
        local onLoaded = v1.onLoaded
        local resourceIdentifier = v1.resourceIdentifier
        local u14 = React.useRef(nil)
        local v3 = {onLoaded, resourceIdentifier}
        v2 = React.useCallback(
            function(a1)
                -- Line: 39
                -- upvalues: u14 (val), onLoaded (val), resourceIdentifier (val), connectImageLoaded (upval)
                -- types: a1: userdata?
                if u14.current then
                    u14.current:Disconnect()

                    u14.current = nil
                end

                if a1 and onLoaded and resourceIdentifier ~= "" then
                    u14.current = connectImageLoaded(a1, onLoaded)
                end
            end,
            v3
        )
    end

    local createElement = React.createElement
    local v4 = {
        AnchorPoint = v1.anchorPoint,
        Position = v1.position,
        BackgroundTransparency = 1,
        BorderSizePixel = 0,
        Image = v1.resourceIdentifier,
        ImageColor3 = v1.color,
        ImageTransparency = v1.transparency,
        ScaleType = v1.scaleType,
        Size = UDim2.fromScale(1, 1),
        ZIndex = v1.ZIndex,
    }
    v4[React.Tag] = v1.tag
    v4.ref = if not FFlagAXBackgroundImageOnLoaded then nil else if not v1.onLoaded then nil else v2

    return createElement(
        "ImageLabel",
        v4,
        {
            CornerRadius = React.createElement(
                "UICorner",
                {CornerRadius = v1.cornerRadius}
            ),
        }
    )
end