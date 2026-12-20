-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.Chat.useMaxAttachmentsMessage
-- Decompile time: 1.90 ms

local Parent = (script:FindFirstAncestor("BuildExperience")).Parent
local React = require(Parent.React)

return function(a1) -- Line: 16; upvalues: React (val); types: a1: boolean
    local v1, u5 = React.useState(nil)
    local v2 = {a1}

    React.useEffect(
        function() -- Line: 18; upvalues: a1 (val), u5 (val)
            if a1 then
                u5(nil)
            end
        end,
        v2
    )

    v2 = {a1}

    return {
        count = if not a1 then v1 else nil,
        show = React.useCallback(
            function() -- Line: 23; upvalues: a1 (val), u5 (val)
                if a1 then
                    return
                end

                u5(function(a1) -- Line: 27; types: a1: number?
                    return (a1 or 0) + 1
                end)
            end,
            v2
        ),
        dismiss = React.useCallback(
            function() -- Line: 31; upvalues: u5 (val)
                u5(nil)
            end,
            {}
        ),
    }
end