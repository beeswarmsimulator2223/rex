-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceProfilePictureEditor.AvatarExperienceProfilePictureEditor.Hooks.useGuiInset
-- Decompile time: 2.74 ms

local Parent = script:FindFirstAncestor("AvatarExperienceProfilePictureEditor").Parent
local Display = require(Parent.Display)
local GuiService = game:GetService("GuiService")
local UserInputService = game:GetService("UserInputService")
local React = require(Parent.React)

local function computeGuiInset() -- Line: 17; upvalues: Display (val), GuiService (val), UserInputService (val)
    local shouldUseDeviceSafeInsets = Display.shouldUseDeviceSafeInsets
    local GuiInset, GuiInset_2 = GuiService:GetGuiInset()
    local Y = UserInputService.BottomBarSize.Y
    local bottom = GuiService:GetSafeZoneOffsets().bottom

    return {
        top = if not shouldUseDeviceSafeInsets then UserInputService.StatusBarSize.Y else 0,
        left = GuiInset.X,
        right = GuiInset_2.X,
        bottom = if Y ~= 0 then Y else bottom,
    }
end

return {
    useGuiInset = function() -- Line: 31; upvalues: React (val), computeGuiInset (val), GuiService (val), UserInputService (val)
        local v1, u4 = React.useState(computeGuiInset)
        React.useEffect(
            function()
                -- Line: 34
                -- upvalues: u4 (val), computeGuiInset (upval), GuiService (upval), UserInputService (upval)
                local function updateGuiInset() -- Line: 35; upvalues: u4 (upval), computeGuiInset (upval)
                    u4((computeGuiInset()))
                end

                local u1 = {}
                local v1 = GuiService.SafeZoneOffsetsChanged:Connect(updateGuiInset)
                local v2 = (UserInputService:GetPropertyChangedSignal("StatusBarSize")):Connect(updateGuiInset)
                local v3 = (UserInputService:GetPropertyChangedSignal("BottomBarSize")):Connect(updateGuiInset)
                local PropertyChangedSignal_3 = UserInputService:GetPropertyChangedSignal("RightBarSize")
                u1[1] = v1
                u1[2] = v2
                u1[3] = v3
                u1[4] = PropertyChangedSignal_3:Connect(updateGuiInset)

                return function() -- Line: 46; upvalues: u1 (val)
                    for i, j in u1 do
                        j:Disconnect()
                    end
                end
            end,
            {}
        )

        return v1
    end,
    computeGuiInset = computeGuiInset,
}