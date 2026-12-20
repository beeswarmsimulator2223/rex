-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Components.Comments.GetCommentSessionFiltersStore.createCommentSessionFiltersStore
-- Decompile time: 2.72 ms

local Parent = (script:FindFirstAncestor("Moments")).Parent
local Signals = require(Parent.Signals)

require(script.Parent.Parent.GetCommentCollectionStore.CommentCollectionTypes)

local createSignal = Signals.createSignal
local u17 = {sessionHiddenCommentIds = {}, recentlyBlockedAuthorIds = {}}

return function() -- Line: 27; upvalues: createSignal (val), u17 (val)
    local u2, u3 = createSignal(u17)
    return {
        getFilters = u2,
        reset = function() -- Line: 30; upvalues: u3 (val)
            u3({sessionHiddenCommentIds = {}, recentlyBlockedAuthorIds = {}})
        end,
        hideCommentForSession = function(a1) -- Line: 37; upvalues: u2 (val), u3 (val); types: a1: string
            local v1 = u2(false)

            if v1.sessionHiddenCommentIds[a1] == true then
                return
            end

            local v2 = table.clone(v1.sessionHiddenCommentIds)
            v2[a1] = true

            u3({
                sessionHiddenCommentIds = v2,
                recentlyBlockedAuthorIds = v1.recentlyBlockedAuthorIds,
            })
        end,
        markAuthorRecentlyBlocked = function(a1) -- Line: 50; upvalues: u2 (val), u3 (val); types: a1: string
            local v1 = u2(false)

            if v1.recentlyBlockedAuthorIds[a1] == true then
                return
            end

            local v2 = table.clone(v1.recentlyBlockedAuthorIds)
            v2[a1] = true

            u3({
                sessionHiddenCommentIds = v1.sessionHiddenCommentIds,
                recentlyBlockedAuthorIds = v2,
            })
        end,
        unmarkAuthorRecentlyBlocked = function(a1) -- Line: 63; upvalues: u2 (val), u3 (val); types: a1: string
            local v1 = u2(false)

            if v1.recentlyBlockedAuthorIds[a1] ~= true then
                return
            end

            local v2 = table.clone(v1.recentlyBlockedAuthorIds)
            v2[a1] = nil

            u3({
                sessionHiddenCommentIds = v1.sessionHiddenCommentIds,
                recentlyBlockedAuthorIds = v2,
            })
        end,
        isCommentSessionHidden = function(a1) -- Line: 76; upvalues: u2 (val); types: a1: string
            return u2(false).sessionHiddenCommentIds[a1] == true
        end,
        isAuthorRecentlyBlocked = function(a1) -- Line: 80; upvalues: u2 (val); types: a1: string
            return u2(false).recentlyBlockedAuthorIds[a1] == true
        end,
    }
end