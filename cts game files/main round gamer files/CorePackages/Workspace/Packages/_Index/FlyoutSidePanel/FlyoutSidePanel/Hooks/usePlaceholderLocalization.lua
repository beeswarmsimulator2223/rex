-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FlyoutSidePanel.FlyoutSidePanel.Hooks.usePlaceholderLocalization
-- Decompile time: 1.29 ms

local Parent = (script:FindFirstAncestor("FlyoutSidePanel")).Parent
local React = require(Parent.React)
local u9 = {
    ["Feature.RobloxSubscription.Description.ExclusiveBenefits"] = "Lorem ipsum dolor sit amet consectetur",
    ["Feature.RobloxSubscription.Action.Subscribe"] = "Lorem",
}

return function(a1) -- Line: 18; upvalues: React (val), u9 (val); types: a1: table
    return React.useMemo(
        function() -- Line: 19; upvalues: a1 (val), u9 (upval)
            local v1, v2
            local v3 = {}

            for k, v in pairs(a1) do
                v1 = if typeof(v) ~= "table" then v else v[1]
                v2 = u9[v1] or v1

                if typeof(v) == "table" then
                    for k2, i in pairs(v) do
                        if typeof(k2) == "string" then
                            v2 = string.gsub(
                                v2,
                                "{" .. k2 .. "}",
                                function() -- Line: 27; upvalues: i (val)
                                    return (tostring(i))
                                end
                            )
                        end
                    end
                end

                v3[k] = v2
            end

            return v3
        end,
        {a1}
    )
end