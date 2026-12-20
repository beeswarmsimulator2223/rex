-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.useTrackedRect
-- Decompile time: 2.64 ms

local Parent = (script:FindFirstAncestor("SplitPane")).Parent
local React = require(Parent.React)
local isSplitPaneEducationalTourGuiObjectVisible = require(script.Parent.isSplitPaneEducationalTourGuiObjectVisible)

return function(a1)
    -- Line: 8
    -- upvalues: React (val), isSplitPaneEducationalTourGuiObjectVisible (val)
    -- types: a1: userdata?
    local v1, u5 = React.useState(nil)
    local v2 = {a1}

    React.useLayoutEffect(
        function() -- Line: 11; upvalues: a1 (val), u5 (val), isSplitPaneEducationalTourGuiObjectVisible (upval)
            if a1 == nil then
                u5(nil)
                return
            end

            local function updateRect()
                -- Line: 17
                -- upvalues: isSplitPaneEducationalTourGuiObjectVisible (upval), a1 (upval), u5 (upval)
                if not isSplitPaneEducationalTourGuiObjectVisible(a1) then
                    u5(nil)
                    return
                end

                local AbsolutePosition = a1.AbsolutePosition
                local AbsoluteSize = a1.AbsoluteSize

                u5(Rect.new(AbsolutePosition.X, AbsolutePosition.Y, AbsolutePosition.X + AbsoluteSize.X, AbsolutePosition.Y + AbsoluteSize.Y))
            end

            updateRect()

            local u47 = {}
            local v1 = (a1:GetPropertyChangedSignal("AbsolutePosition")):Connect(updateRect)
            local PropertyChangedSignal_2 = a1:GetPropertyChangedSignal("AbsoluteSize")
            u47[1] = v1
            u47[2] = PropertyChangedSignal_2:Connect(updateRect)
            local Parent = a1

            while Parent ~= nil do
                if Parent:IsA("GuiObject") then
                    u47[#u47 + 1] = ((Parent:GetPropertyChangedSignal("Visible")):Connect(updateRect))
                end

                Parent = Parent.Parent
            end

            return function() -- Line: 41; upvalues: u47 (val)
                for i, j in u47 do
                    j:Disconnect()
                end
            end
        end,
        v2
    )

    return v1
end