-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useProfileName
-- Decompile time: 3.60 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent

require(Parent.DataHydration)

local React = require(Parent.React)
local useProfileNames = require(AppChat.Hooks.useProfileNames)

return function(a1) -- Line: 16; upvalues: React (val), useProfileNames (val); types: a1: string?
    local v1 = {a1}
    local u9 = useProfileNames(
        (React.useMemo(
            function() -- Line: 17; upvalues: a1 (val)
                if a1 then
                    return {a1}
                end

                return {}
            end,
            v1
        ))
    )

    return React.useMemo(
        function() -- Line: 22; upvalues: a1 (val), u9 (val)
            local v1 = if not a1 then nil else u9.namesByUserId[a1]
            return {
                status = u9.status,
                combinedName = if not v1 then nil else v1.combinedName,
                username = if not v1 then nil else v1.username,
            }
        end,
        {u9, a1}
    )
end