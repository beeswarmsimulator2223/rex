-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.ChatSheet.useHardwareInsets
-- Decompile time: 2.16 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local GuiService = game:GetService("GuiService")
local React = require(Parent.React)

local function getHardwareSafeAreaInsets() -- Line: 9; upvalues: GuiService (val)
    local InsetArea = GuiService:GetInsetArea(Enum.ScreenInsets.DeviceSafeInsets)
    local InsetArea_2 = GuiService:GetInsetArea(Enum.ScreenInsets.None)

    return {
        left = InsetArea.Min.X - InsetArea_2.Min.X,
        top = InsetArea.Min.Y - InsetArea_2.Min.Y,
        right = InsetArea_2.Max.X - InsetArea.Max.X,
        bottom = InsetArea_2.Max.Y - InsetArea.Max.Y,
    }
end

return function(a1) -- Line: 21; upvalues: React (val), getHardwareSafeAreaInsets (val); types: a1: userdata?
    local v1, u5 = React.useState(getHardwareSafeAreaInsets)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 24; upvalues: a1 (val), u5 (val), getHardwareSafeAreaInsets (upval)
            local u11 = nil

            if a1 then
                u11 = (a1:GetPropertyChangedSignal("AbsoluteSize")):Connect(function()
                    -- Line: 28
                    -- upvalues: u5 (upval), getHardwareSafeAreaInsets (upval)
                    u5(function(a1) -- Line: 29; upvalues: getHardwareSafeAreaInsets (upval)
                        local v1 = getHardwareSafeAreaInsets()

                        if v1.bottom == a1.bottom
                            and v1.top == a1.top
                            and v1.left == a1.left
                            and v1.right == a1.right then
                            return a1
                        end

                        return v1
                    end)
                end)
            end

            return function() -- Line: 45; upvalues: u11 (ref)
                if u11 then
                    u11:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end