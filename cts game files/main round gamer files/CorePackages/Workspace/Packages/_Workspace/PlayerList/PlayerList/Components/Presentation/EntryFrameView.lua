-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Components.Presentation.EntryFrameView
-- Decompile time: 9.39 ms

local Parent = script.Parent.Parent.Parent.Parent
local React = require(Parent.React)
local Cryo = require(Parent.Cryo)
local View = (require(Parent.Foundation)).View

local function EntryFrameView(a1) -- Line: 26; upvalues: React (val), View (val); types: a1: table
    local createElement = React.createElement
    local v1 = {
        BackgroundTransparency = 1,
        AutoButtonColor = false,
        Text = "",
        AutoLocalize = false,
        Size = a1.size,
        Selectable = not a1.isTeamFrame,
        Active = not a1.isTeamFrame,
        onActivated = a1.onActivated,
        onStateChanged = a1.onStateChanged,
        ref = a1.forwardRef,
    }
    local v2 = {
        BackgroundFrame = React.createElement(
            "Frame",
            {
                ZIndex = 0,
                BorderSizePixel = 0,
                Size = UDim2.new(1, 0, 1, 0),
                BackgroundTransparency = a1.backgroundStyle.Transparency,
                BackgroundColor3 = a1.backgroundStyle.Color,
            }
        ),
    }
    local createElement_3 = React.createElement
    local v3 = {
        ZIndex = 1,
        BorderSizePixel = 0,
        Visible = a1.doubleOverlay,
        Size = UDim2.new(1, 0, 1, 0),
    }
    local overlayStyle = a1.overlayStyle and a1.overlayStyle.Transparency
    v3.BackgroundTransparency = overlayStyle
    local overlayStyle_2 = a1.overlayStyle and a1.overlayStyle.Color
    v3.BackgroundColor3 = overlayStyle_2
    v2.DoubleOverLay = createElement_3("Frame", v3)
    local createElement_4 = React.createElement
    v3 = {ZIndex = 2, BorderSizePixel = 0, Size = UDim2.new(1, 0, 1, 0)}
    local overlayStyle_3 = a1.overlayStyle and a1.overlayStyle.Transparency
    v3.BackgroundTransparency = overlayStyle_3
    local overlayStyle_4 = a1.overlayStyle and a1.overlayStyle.Color
    v3.BackgroundColor3 = overlayStyle_4
    v2.OverlayFrame = createElement_4("Frame", v3, a1.children)

    return createElement(View, v1, v2)
end

return React.memo(
    (React.forwardRef(function(a1, a2) -- Line: 68; upvalues: React (val), EntryFrameView (val), Cryo (val)
        return React.createElement(
            EntryFrameView,
            Cryo.Dictionary.join(
                a1,
                {forwardRef = a2}
            )
        )
    end))
)