-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.Utils.useTextBounds
-- Decompile time: 1.07 ms

local SocialLibraries = script:FindFirstAncestor("SocialLibraries")
local dependencies = require(SocialLibraries.dependencies)
local React = dependencies.React
local getTextBoundsAsync = dependencies.Foundation.Utility.getTextBoundsAsync

return function(a1, a2, a3, a4)
    -- Line: 7
    -- upvalues: React (val), getTextBoundsAsync (val)
    -- types: a1: string, a3: number, a4: number?
    local v1, u8 = React.useState(nil)
    local v2 = {a1, a2, a3, a4}

    React.useEffect(
        function() -- Line: 10; upvalues: getTextBoundsAsync (upval), a1 (val), a2 (val), a3 (val), a4 (val), u8 (val)
            local u0 = false
            task.spawn(function()
                -- Line: 12
                -- upvalues: getTextBoundsAsync (upval), a1 (upval), a2 (upval), a3 (upval), a4 (upval), u0 (ref)
                -- upvalues: u8 (upval)
                local v1 = getTextBoundsAsync(a1, a2, a3, a4)

                if v1 and not u0 then
                    u8(v1)
                end
            end)

            return function() -- Line: 19; upvalues: u0 (ref)
                u0 = true
            end
        end,
        v2
    )

    return v1
end