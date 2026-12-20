-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Components.Cells.AvatarCircle.CircleMask
-- Decompile time: 1.89 ms

local Parent = script:FindFirstAncestor("AppChat").Parent
local Foundation = require(Parent.Foundation)
local React = require(Parent.React)
local useCursor = Foundation.Hooks.useCursor
local u14 = {
    Size36x36 = "rbxasset://textures/ui/LuaChat/graphic/gr-profile-border-36x36.png",
    Size48x48 = "rbxasset://textures/ui/LuaChat/graphic/gr-profile-border-48x48.png",
}

return function(a1) -- Line: 28; upvalues: u14 (val), useCursor (val), React (val); types: a1: table
    local v1 = u14[a1.overlaySize or "Size36x36"]
    local v2 = useCursor()
    local createElement = React.createElement
    local v3 = {
        Size = UDim2.new(1, 0, 1, 0),
        BackgroundColor3 = a1.circleInteriorBackgroundColor3,
        BackgroundTransparency = a1.circleInteriorBackgroundTransparency,
        BorderSizePixel = 0,
        Image = "",
        SelectionImageObject = v2,
        AutoButtonColor = false,
        ClipsDescendants = true,
    }
    v3[React.Event.Activated] = a1.onActivated
    v3.Selectable = a1.selectable
    v3.LayoutOrder = a1.LayoutOrder

    return createElement(
        "ImageButton",
        v3,
        {
            imageMask = React.createElement(
                "ImageLabel",
                {
                    BackgroundTransparency = 1,
                    BorderSizePixel = 0,
                    ZIndex = 2,
                    Image = v1,
                    ImageColor3 = a1.circleColor3,
                    ImageTransparency = a1.circleTransparency,
                    Size = UDim2.fromScale(1, 1),
                },
                a1.renderAboveMask
            ),
        },
        a1.children
    )
end