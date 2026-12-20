-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BulkPurchaseApp.BulkPurchaseApp.Components.Box
-- Decompile time: 1.66 ms

local Parent = (script:FindFirstAncestor("BulkPurchaseApp")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 12; upvalues: React (val); types: a1: table
    local v1
    local v2 = if not a1.children then {} else table.clone(a1.children)
    local v3 = table.clone(a1)
    v3.cornerRadius = nil
    v3.padding = nil
    v3.children = nil

    if typeof(a1.padding) == "number" then
        v1 = {
            PaddingBottom = UDim.new(0, a1.padding),
            PaddingLeft = UDim.new(0, a1.padding),
            PaddingRight = UDim.new(0, a1.padding),
            PaddingTop = UDim.new(0, a1.padding),
        }
    elseif typeof(a1.padding) ~= "table" then
        v1 = nil
    else
        v1 = {
            PaddingTop = UDim.new(0, if not a1.padding then 0 else if not a1.padding[1] then 0 else a1.padding[1]),
        }
        v1.PaddingRight = UDim.new(0, if not a1.padding then 0 else if not a1.padding[2] then 0 else a1.padding[2])
        v1.PaddingBottom = UDim.new(0, if not a1.padding then 0 else if not a1.padding[3] then 0 else a1.padding[3])
        v1.PaddingLeft = UDim.new(0, if not a1.padding then 0 else if not a1.padding[4] then 0 else a1.padding[4])
    end

    if v1 then
        v2.Padding = React.createElement("UIPadding", v1)
    end

    if a1.cornerRadius then
        v2.Radius = React.createElement(
            "UICorner",
            {CornerRadius = a1.cornerRadius}
        )
    end

    return React.createElement("Frame", v3, v2)
end