-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.EditProfileBackground.EditProfileBackground.Components.ProfileBackgroundButton.ProfileBackgroundButton
-- Decompile time: 4.37 ms

local EditProfileBackground = script:FindFirstAncestor("EditProfileBackground")
local Parent = EditProfileBackground.Parent
local React = require(Parent.React)
local Image = (require(Parent.Foundation)).Image
local useSelectedTheme = require(Parent.RoactUtils).Hooks.useSelectedTheme
local Constants = require(EditProfileBackground.Common.Constants)
local u23 = Constants.BACKGROUND_ASSET_IDS[1]
local u28 = Color3.fromRGB(255, 255, 255)
local u33 = Color3.fromRGB(0, 0, 0)
local u38 = Color3.fromRGB(80, 80, 80)
local u43 = Color3.fromRGB(30, 38, 58)
local u48 = Color3.fromRGB(156, 178, 196)
local u49 = {}
local v1 = Constants.BACKGROUND_ASSET_IDS[2]
u49[v1] = (Color3.fromRGB(255, 242, 216))
v1 = Constants.BACKGROUND_ASSET_IDS[3]
u49[v1] = (Color3.fromRGB(254, 244, 194))
v1 = Constants.BACKGROUND_ASSET_IDS[4]
u49[v1] = (Color3.fromRGB(238, 246, 216))
v1 = Constants.BACKGROUND_ASSET_IDS[5]
u49[v1] = (Color3.fromRGB(214, 254, 202))
v1 = Constants.BACKGROUND_ASSET_IDS[6]
u49[v1] = (Color3.fromRGB(192, 255, 226))
v1 = Constants.BACKGROUND_ASSET_IDS[7]
u49[v1] = (Color3.fromRGB(208, 252, 255))
v1 = Constants.BACKGROUND_ASSET_IDS[8]
u49[v1] = (Color3.fromRGB(238, 244, 255))

local function getButtonColor(a1, a2)
    -- Line: 38
    -- upvalues: u23 (val), u43 (val), u48 (val), u49 (val)
    -- types: a1: number, a2: string
    if a1 ~= u23 then
        return u49[a1]
    end

    if a2 == "dark" then
        return u43
    end

    return u48
end

return function(a1)
    -- Line: 53
    -- upvalues: useSelectedTheme (val), React (val), u23 (val), u43 (val), u48 (val), u49 (val), u28 (val), u33 (val)
    -- upvalues: u38 (val), Image (val)
    -- types: a1: table
    local buttonSize = a1.buttonSize
    local v1 = useSelectedTheme()
    local useCallback = React.useCallback
    local v2 = {a1.onActivated, a1.selected, a1.profileBackgroundId}
    local v3 = useCallback(
        function() -- Line: 57; upvalues: a1 (val)
            if a1.selected then
                return
            end

            if a1.onActivated then
                a1.onActivated(a1.profileBackgroundId)
            end
        end,
        v2
    )
    local v4 = math.floor(buttonSize * 0.4)
    local profileBackgroundId = a1.profileBackgroundId
    v2 = if profileBackgroundId ~= u23 then
        u49[profileBackgroundId]
    else
        if v1 ~= "dark" then u48 else u43
    local createElement = React.createElement
    local v5 = {
        Size = UDim2.new(0, buttonSize, 0, buttonSize),
        BackgroundTransparency = 0,
        BackgroundColor3 = v2,
    }
    v5.BorderSizePixel = if not a1.selected then 0 else 3
    v5.BorderColor3 = if not a1.selected then u33 else u28
    v5.LayoutOrder = a1.LayoutOrder
    v5[React.Event.Activated] = v3
    local v6 = {
        UICorner = React.createElement(
            "UICorner",
            {CornerRadius = UDim.new(0.5, 0)}
        ),
    }
    local v7 = a1.selected
        and React.createElement(
            "Frame",
            {
                BackgroundTransparency = 0.5,
                ZIndex = 2,
                Position = UDim2.fromScale(0.5, 0.5),
                AnchorPoint = Vector2.new(0.5, 0.5),
                BackgroundColor3 = u38,
                Size = UDim2.fromScale(0.8, 0.8),
            },
            {
                UICorner = React.createElement(
                    "UICorner",
                    {CornerRadius = UDim.new(0.5, 0)}
                ),
            }
        )
        or nil
    v6.Overlay = v7
    v7 = a1.selected
        and React.createElement(
            Image,
            {
                tag = "position-center-center anchor-center-center",
                Image = "rbxassetid://6031094667",
                ZIndex = 3,
                Size = UDim2.fromOffset(v4, v4),
            }
        )
        or nil
    v6.Checkmark = v7

    return createElement("ImageButton", v5, v6)
end