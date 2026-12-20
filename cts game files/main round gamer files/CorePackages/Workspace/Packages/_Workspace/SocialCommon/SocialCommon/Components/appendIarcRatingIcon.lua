-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SocialCommon.SocialCommon.Components.appendIarcRatingIcon
-- Decompile time: 3.88 ms

local Parent = script:FindFirstAncestor("SocialCommon").Parent
local React = require(Parent.React)
local Image = (require(Parent.Foundation)).Image
local u13 = {LayoutOrder = 3, tag = "shrink-0"}

return function(a1, a2, a3, a4, a5)
    -- Line: 35
    -- upvalues: u13 (val), React (val), Image (val)
    -- types: a1: table, a2: string?, a3: number?, a4: number, a5: table?
    if a2 ~= nil and a3 ~= nil then
        local v1 = a5 or u13
        local v2 = table.clone(a1)
        v2.IarcRatingIcon = React.createElement(
            Image,
            {
                Name = "IarcRatingIcon",
                BackgroundTransparency = 1,
                Image = a2,
                Size = UDim2.fromOffset(a4 * a3, a4),
                ScaleType = Enum.ScaleType.Fit,
                AnchorPoint = v1.AnchorPoint,
                Position = v1.Position,
                ZIndex = v1.ZIndex,
                LayoutOrder = v1.LayoutOrder,
                tag = v1.tag,
            }
        )

        return v2
    end

    return a1
end