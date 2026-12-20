-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AvatarExperienceCatalog.AvatarExperienceCatalog.Components.ResultsList.CatalogViewRecycler.useSeeAllScrollAnchor
-- Decompile time: 1.02 ms

local Parent = script:FindFirstAncestor("AvatarExperienceCatalog").Parent
local React = require(Parent.React)

require(Parent.AvatarExperienceUIKit.RecycledFeedTypes)
require(script.Parent.Parent.WidgetListInfoViewModel)
require(script.Parent.useCatalogViewRecyclerViewModel)

return function(a1, a2) -- Line: 17; upvalues: React (val); types: a1: table, a2: function
    local u5 = React.useRef(nil)
    local v1 = {a1, a2}
    local v2 = {a1}

    return (React.useCallback(
        function(a1_2) -- Line: 23; upvalues: a1 (val), u5 (val), a2 (val)
            local current = a1.current

            if current then
                u5.current = current:captureScrollAnchorSnapshot()
            end

            a2(a1_2)
        end,
        v1
    )),
        (React.useCallback(
            function() -- Line: 31; upvalues: u5 (val), a1 (val)
                local current = u5.current
                local current_2 = a1.current

                if current ~= nil and current_2 ~= nil then
                    return current_2:restoreScrollAnchorSnapshot(current)
                end

                return false
            end,
            v2
        ))
end