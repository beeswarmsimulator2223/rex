-- Script path: game:GetService("CorePackages").Packages._Index.UIBlox.UIBlox.Core.Style.useStyleMetadata
-- Decompile time: 0.57 ms

local Parent_2 = script.Parent
local Parent = Parent_2.Parent.Parent.Parent
local StyleContext = require(Parent_2.StyleContext)
local React = require(Parent.React)

return function() -- Line: 13; upvalues: React (val), StyleContext (val)
    local v1 = React.useContext(StyleContext)

    if not v1 then
        return nil
    end

    return v1.styleMetadata
end