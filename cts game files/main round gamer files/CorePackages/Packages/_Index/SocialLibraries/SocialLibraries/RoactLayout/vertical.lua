-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.RoactLayout.vertical
-- Decompile time: 0.91 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local Roact = (require(SocialLibraries.dependencies)).Roact
local new = require(script.Parent.new)

return function(a1) -- Line: 7; upvalues: Roact (val), new (val)
    return new(
        Roact.createElement(
            "UIListLayout",
            {SortOrder = Enum.SortOrder.LayoutOrder}
        ),
        a1
    )
end