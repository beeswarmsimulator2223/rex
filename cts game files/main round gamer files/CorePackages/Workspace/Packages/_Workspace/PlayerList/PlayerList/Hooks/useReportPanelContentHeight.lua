-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PlayerList.PlayerList.Hooks.useReportPanelContentHeight
-- Decompile time: 2.31 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local React = require(Parent.React)
local PanelContentHeightStore = require(Parent_2.Common.PanelContentHeightStore)

return function(a1) -- Line: 25; upvalues: React (val), PanelContentHeightStore (val); types: a1: number
    local u4 = React.useRef(nil)
    return React.useCallback(
        function(a1_2)
            -- Line: 28
            -- upvalues: u4 (val), PanelContentHeightStore (upval), a1 (val)
            -- types: a1_2: userdata?
            if u4.current then
                u4.current:Disconnect()

                u4.current = nil
            end

            if a1_2 == nil then
                return
            end

            local UIListLayout = a1_2:FindFirstChildOfClass("UIListLayout")

            if UIListLayout then
                u4.current = (UIListLayout:GetPropertyChangedSignal("AbsoluteContentSize")):Connect(function()
                    -- Line: 37
                    -- upvalues: a1_2 (val), PanelContentHeightStore (upval), a1 (upval)
                    local UIListLayout = a1_2:FindFirstChildOfClass("UIListLayout")

                    if UIListLayout then
                        local Y = UIListLayout.AbsoluteContentSize.Y
                        a1_2.CanvasSize = UDim2.new(0, 0, 0, Y)

                        PanelContentHeightStore.setBodyContentHeight(a1 + Y)
                    end
                end)
            end

            local UIListLayout_2 = a1_2:FindFirstChildOfClass("UIListLayout")

            if UIListLayout_2 then
                local Y = UIListLayout_2.AbsoluteContentSize.Y
                a1_2.CanvasSize = UDim2.new(0, 0, 0, Y)

                PanelContentHeightStore.setBodyContentHeight(a1 + Y)
            end
        end,
        {a1}
    )
end