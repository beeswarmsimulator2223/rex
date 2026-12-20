-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ChatUIPrimitives.ChatUIPrimitives.Hooks.useExpressionTrayController
-- Decompile time: 1.92 ms

local ChatUIPrimitives = script:FindFirstAncestor("ChatUIPrimitives")
local Parent = ChatUIPrimitives.Parent
local React = require(Parent.React)

require(ChatUIPrimitives.UniversalMessage.Types)

return function(a1) -- Line: 28; upvalues: React (val); types: a1: table
    local categoryGroups = a1.categoryGroups
    local v1, u6 = React.useState(false)
    local v2, u11 = React.useState("")
    local v3 = {categoryGroups}

    React.useEffect(
        function() -- Line: 34; upvalues: u11 (val), categoryGroups (val)
            u11(function(a1) -- Line: 35; upvalues: categoryGroups (upval); types: a1: string
                for i, j in categoryGroups do
                    if j.categoryGroupId == a1 then
                        return a1
                    end
                end

                if #categoryGroups > 0 then
                    return categoryGroups[1].categoryGroupId
                end

                return ""
            end)
        end,
        v3
    )

    return {
        isOpen = v1,
        activeGroupId = v2,
        onEntryActivated = React.useCallback(
            function() -- Line: 45; upvalues: u6 (val)
                u6(function(a1) -- Line: 46; types: a1: boolean
                    return not a1
                end)
            end,
            {}
        ),
        onGroupActivated = u11,
        close = React.useCallback(
            function() -- Line: 51; upvalues: u6 (val)
                u6(false)
            end,
            {}
        ),
    }
end