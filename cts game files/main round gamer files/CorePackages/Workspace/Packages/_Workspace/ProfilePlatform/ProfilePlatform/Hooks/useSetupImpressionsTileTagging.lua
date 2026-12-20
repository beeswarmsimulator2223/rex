-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useSetupImpressionsTileTagging
-- Decompile time: 1.93 ms

local Parent = script:FindFirstAncestor("ProfilePlatform").Parent
local React = require(Parent.React)
local ImpressionsTagUtility = (require(Parent.Impressions)).ImpressionsTagUtility

return function(a1, a2, a3)
    -- Line: 8
    -- upvalues: React (val), ImpressionsTagUtility (val)
    -- types: a2: string, a3: number
    local v1 = {a1, a2, a3}
    React.useEffect(
        function() -- Line: 9; upvalues: ImpressionsTagUtility (upval), a1 (val), a2 (val), a3 (val)
            ImpressionsTagUtility.AddTag(a1, a2, a3)
            return function() -- Line: 11; upvalues: ImpressionsTagUtility (upval), a1 (upval), a2 (upval), a3 (upval)
                ImpressionsTagUtility.RemoveTag(a1, a2, a3)
            end
        end,
        v1
    )
end