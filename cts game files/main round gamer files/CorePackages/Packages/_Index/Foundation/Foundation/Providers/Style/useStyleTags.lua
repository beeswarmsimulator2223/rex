-- Script path: game:GetService("CorePackages").Packages._Index.Foundation.Foundation.Providers.Style.useStyleTags
-- Decompile time: 1.51 ms

local Parent = script.Parent
local Foundation = script:FindFirstAncestor("Foundation")
local Parent_2 = Foundation.Parent
local React = require(Parent_2.React)
local TagsContext = require(Parent.TagsContext)
local getFormattedTags = require(Foundation.Utility.getFormattedTags)

require(Foundation.Components.Types)

return function(a1) -- Line: 12; upvalues: getFormattedTags (val), React (val), TagsContext (val)
    local u3 = getFormattedTags(a1)
    local u7 = React.useContext(TagsContext)
    local v1 = {u3, u7}

    React.useLayoutEffect(
        function() -- Line: 16; upvalues: u3 (val), u7 (val)
            if u3 ~= nil then
                u7(string.split(u3, " "))
            end
        end,
        v1
    )

    return u3
end