-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.InExperienceDetailsPrompt.InExperienceDetailsPrompt.Hooks.useImageLoadingState
-- Decompile time: 1.98 ms

local ContentProvider = game:GetService("ContentProvider")
local Parent = (script:FindFirstAncestor("InExperienceDetailsPrompt")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 6; upvalues: React (val), ContentProvider (val); types: a1: string?
    local v1, u5 = React.useState(false)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 9; upvalues: a1 (val), u5 (val), ContentProvider (upval)
            if a1 and a1 ~= "" then
                if (ContentProvider:GetAssetFetchStatus(a1)) == Enum.AssetFetchStatus.Success then
                    u5(true)
                    return
                end

                u5(false)

                local u14 = true
                task.spawn(function()
                    -- Line: 24
                    -- upvalues: ContentProvider (upval), a1 (upval), u14 (ref), u5 (upval)
                    ContentProvider:PreloadAsync(
                        {a1},
                        function(a1_2, a2) -- Line: 25; upvalues: u14 (upval), a1 (upval), u5 (upval)
                            if u14 and a1_2 == a1 and a2 == Enum.AssetFetchStatus.Success then
                                u5(true)
                            end
                        end
                    )
                end)

                return function() -- Line: 34; upvalues: u14 (ref)
                    u14 = false
                end
            end

            u5(false)
        end,
        v2
    )

    return v1
end