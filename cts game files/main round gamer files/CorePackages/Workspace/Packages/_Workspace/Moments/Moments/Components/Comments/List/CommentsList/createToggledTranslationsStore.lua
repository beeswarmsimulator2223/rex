-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.List.CommentsList.createToggledTranslationsStore
-- Decompile time: 1.04 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)

return function() -- Line: 15; upvalues: Signals (val)
    local v1, u4 = Signals.createSignal({})
    return {
        getToggledCommentIds = v1,
        toggle = function(a1) -- Line: 18; upvalues: u4 (val); types: a1: string
            u4(function(a1_2) -- Line: 19; upvalues: a1 (val); types: a1_2: table
                local v1 = table.clone(a1_2)

                if v1[a1] then
                    v1[a1] = nil
                    return v1
                end

                v1[a1] = true

                return v1
            end)
        end,
    }
end