-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialTabsPage.SocialTabsPage.Hooks.useLocalizedTabs
-- Decompile time: 1.61 ms

local SocialTabsPage = script:FindFirstAncestor("SocialTabsPage")
local Parent = SocialTabsPage.Parent
local Cryo = require(Parent.Cryo)
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(SocialTabsPage.Common.Types)

return function(a1) -- Line: 11; upvalues: React (val), useLocalization (val), Cryo (val)
    local v1 = {a1}
    local u9 = useLocalization(
        (React.useMemo(
            function() -- Line: 12; upvalues: a1 (val)
                local v1 = {}

                for i, j in a1 do
                    v1[j.id] = j.tabLabelKey
                end

                return v1
            end,
            v1
        ))
    )

    return React.useMemo(
        function() -- Line: 22; upvalues: Cryo (upval), a1 (val), u9 (val)
            return Cryo.List.map(
                a1,
                function(a1) -- Line: 23; upvalues: u9 (upval)
                    return {id = a1.id, text = u9[a1.id]}
                end
            )
        end,
        {a1, u9}
    )
end