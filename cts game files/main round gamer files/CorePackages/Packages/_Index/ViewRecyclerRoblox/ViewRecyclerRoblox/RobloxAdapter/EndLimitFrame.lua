-- Script path: game:GetService("CorePackages").Packages._Index.ViewRecyclerRoblox.ViewRecyclerRoblox.RobloxAdapter.EndLimitFrame
-- Decompile time: 2.03 ms

local ViewRecyclerRoblox = script:FindFirstAncestor("ViewRecyclerRoblox")
local ViewRecycler = require(ViewRecyclerRoblox.Parent.ViewRecycler)
local transparentFrame = require(ViewRecyclerRoblox.RobloxAdapter.transparentFrame)
local Axis = ViewRecycler.Axis

return {
    new = function() -- Line: 20; upvalues: transparentFrame (val), Axis (val)
        local ViewRecyclerEndLimit = transparentFrame("ViewRecyclerEndLimit")
        local Spacer = transparentFrame("Spacer")
        Spacer.Parent = ViewRecyclerEndLimit

        return {
            instance = ViewRecyclerEndLimit,
            place = function(a1, a2, a3, a4, a5) -- Line: 27; upvalues: Axis (upval), ViewRecyclerEndLimit (val), Spacer (val)
                local v1 = math.max(0, a4 - a3)

                if a2 ~= Axis.X then
                    ViewRecyclerEndLimit.AnchorPoint = Vector2.yAxis
                    ViewRecyclerEndLimit.Position = UDim2.fromOffset(0, a4)
                    ViewRecyclerEndLimit.Size = UDim2.fromScale(1, 0)
                    ViewRecyclerEndLimit.AutomaticSize = Enum.AutomaticSize.Y
                    Spacer.Size = UDim2.fromOffset(0, v1)
                else
                    ViewRecyclerEndLimit.AnchorPoint = Vector2.xAxis
                    ViewRecyclerEndLimit.Position = UDim2.fromOffset(a4, 0)
                    ViewRecyclerEndLimit.Size = UDim2.fromScale(0, 1)
                    ViewRecyclerEndLimit.AutomaticSize = Enum.AutomaticSize.X
                    Spacer.Size = UDim2.fromOffset(v1, 0)
                end

                ViewRecyclerEndLimit.ZIndex = a5
                ViewRecyclerEndLimit.Parent = a1
            end,
            destroy = function() -- Line: 45; upvalues: ViewRecyclerEndLimit (val)
                ViewRecyclerEndLimit:Destroy()
            end,
        }
    end,
}