-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ShareSheet.ShareSheet.Components.useShareSheetSelection
-- Decompile time: 2.32 ms

local Parent = (script:FindFirstAncestor("ShareSheet")).Parent
local React = require(Parent.React)

return function() -- Line: 14; upvalues: React (val)
    local v1, u4 = React.useState({})
    return {
        onConversationActivated = React.useCallback(
            function(a1) -- Line: 16; upvalues: u4 (val); types: a1: string
                u4(function(a1_2) -- Line: 18; upvalues: a1 (val); types: a1_2: table
                    local v1 = table.clone(a1_2)

                    if v1[a1] then
                        v1[a1] = nil
                        return v1
                    end

                    v1[a1] = true

                    return v1
                end)
            end,
            {}
        ),
        onSendActivated = React.useCallback(
            function() -- Line: 29; upvalues: u4 (val)
                u4({})
            end,
            {}
        ),
        selectedConversationIds = v1,
    }
end