-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.ScrollbarOverlay
-- Decompile time: 2.02 ms

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local ViewRecycler = require(ViewRecyclerRoblox.Parent.ViewRecycler)

return {
    connect = function(a1, a2, a3) -- Line: 6; upvalues: ViewRecycler (val); types: a1: userdata, a2: userdata
        local u3 = false

        local function synchronize()
            -- Line: 9
            -- upvalues: u3 (ref), a1 (val), a2 (val), a3 (val), ViewRecycler (upval)
            if u3 then
                return
            end

            local ScrollBarThickness = a1.ScrollBarThickness
            a2.Position = UDim2.fromOffset(if a3 ~= ViewRecycler.Axis.Y then 0 else if a1.VerticalScrollBarPosition ~= Enum.VerticalScrollBarPosition.Left then 0 else ScrollBarThickness, 0)
            local v1 = if a3 ~= ViewRecycler.Axis.X then
                UDim2.new(1, -ScrollBarThickness, 1, 0)
            else
                UDim2.new(1, 0, 1, -ScrollBarThickness)
            a2.Size = v1
        end

        synchronize()

        local u14 = (a1:GetPropertyChangedSignal("ScrollBarThickness")):Connect(synchronize)
        local u22 = (a1:GetPropertyChangedSignal("VerticalScrollBarPosition")):Connect(synchronize)

        return function() -- Line: 28; upvalues: u3 (ref), u14 (val), u22 (val)
            if u3 then
                return
            end

            u3 = true
            u14:Disconnect()
            u22:Disconnect()
        end
    end,
}