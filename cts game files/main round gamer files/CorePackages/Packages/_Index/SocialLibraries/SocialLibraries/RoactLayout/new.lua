-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.RoactLayout.new
-- Decompile time: 0.76 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local Roact = require(SocialLibraries.dependencies).Roact

return function(a1, a2) -- Line: 5; upvalues: Roact (val)
    local element, size, v1
    local v2 = {blockLayout = a1}

    for i, v in ipairs(
        a2 or {}
    ) do
        size = v.size
        element = v.element
        v1 = i .. "-block"
        v2[v1] = (Roact.createElement(
            "Frame",
            {BackgroundTransparency = 1, Size = size, LayoutOrder = i},
            {child = element}
        ))
    end

    return v2
end