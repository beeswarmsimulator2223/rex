-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.GameCollections.GameCollections.useGameSortHeaderButtonParams
-- Decompile time: 3.84 ms

local GameCollections = script:FindFirstAncestor("GameCollections")
local useNavigateToSeeAll = require(GameCollections.useNavigateToSeeAll)
local useNavigateToSortLinkWebView = require(GameCollections.useNavigateToSortLinkWebView)
local Parent = GameCollections.Parent
local React = require(Parent.React)
local useLocalization = require(Parent.Localization).Hooks.useLocalization

require(Parent.DiscoveryTypes)

local FFlagLuaAppHeaderButtonText = (require(Parent.SharedFlags)).FFlagLuaAppHeaderButtonText

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9, a10, a11)
    -- Line: 15
    -- upvalues: useNavigateToSeeAll (val), React (val), useNavigateToSortLinkWebView (val), useLocalization (val)
    -- upvalues: FFlagLuaAppHeaderButtonText (val)
    -- types: a1: function, a3: boolean, a4: number?, a5: string?, a6: string?, a7: string, a8: string?, a9: string?
    -- types: a10: string?, a11: function?
    local u18 = useNavigateToSeeAll(a2, a3, a4, a5, a6, a7)
    local v1 = {u18, a1}
    local v2 = React.useCallback(
        function() -- Line: 29; upvalues: u18 (val), a1 (val)
            u18()
            a1()
        end,
        v1
    )
    local u27 = useNavigateToSortLinkWebView()
    local v3 = {u27, a8, a7, a2, a3}
    v1 = React.useCallback(
        function() -- Line: 35; upvalues: a2 (val), a3 (val), a8 (val), u27 (val), a7 (val)
            local topicId = nil

            if a2 then
                topicId = if not a3 then a2.gameSetTypeId else a2.topicId
            end

            if a8 then
                u27(a8, a7, a2 and a2.displayName or "", topicId)
            end
        end,
        v3
    )
    local u39 = if not a8 then v2 else v1
    v3 = useLocalization({learnMore = "Feature.GameDetails.Label.LearnMore"})
    local learnMore = if not FFlagLuaAppHeaderButtonText then
        if not a8 then nil else v3.learnMore
    else
        if not a10 then if not a8 then nil else v3.learnMore else a10
    local v4 = {u27, a9, a7, a2, a3, u39, a11}

    return u39, learnMore,
        (React.useCallback(
            function() -- Line: 57; upvalues: a11 (val), a2 (val), a9 (val), a3 (val), u27 (val), a7 (val), u39 (val)
                if a11 then
                    a11()
                    return
                end

                if a2 and a9 then
                    local topicId = if not a3 then a2.gameSetTypeId else a2.topicId
                    u27(a9, a7, a2 and a2.displayName or "", topicId)

                    return
                end

                u39()
            end,
            v4
        ))
end