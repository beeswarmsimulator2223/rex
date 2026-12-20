-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildPageHeader.useBuildPageHeaderSearch
-- Decompile time: 5.55 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local FIntBuildCompactSearchFadeMilliseconds = require(BuildExperience.Flags.FIntBuildCompactSearchFadeMilliseconds)

require(BuildExperience.Stores.GetSearchQueryStore.createSearchQueryStore)

local releaseFocusWithin = require(BuildExperience.utils.releaseFocusWithin)

return function(a1)
    -- Line: 26
    -- upvalues: React (val), Foundation (val), Motion (val), releaseFocusWithin (val)
    -- upvalues: FIntBuildCompactSearchFadeMilliseconds (val)
    -- types: a1: table
    local searchQueryStore = a1.searchQueryStore
    local u5 = React.useRef(nil)
    local u7 = searchQueryStore.useIsSearchActive()
    local u9 = a1.isCompact and u7
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    local v1, u24 = Motion.useMotion({progress = if not u9 then 0 else 1})
    local v2 = {u7}

    React.useEffect(
        function() -- Line: 34; upvalues: u7 (val), releaseFocusWithin (upval), u5 (val)
            if not u7 then
                releaseFocusWithin(u5.current)
            end
        end,
        v2
    )

    local u37 = React.useRef(a1.isCompact)
    u37.current = a1.isCompact
    local v3 = {searchQueryStore}

    React.useEffect(
        function() -- Line: 46; upvalues: u37 (val), searchQueryStore (val)
            return function() -- Line: 47; upvalues: u37 (upval), searchQueryStore (upval)
                if u37.current then
                    searchQueryStore.endSearch()
                    return
                end

                searchQueryStore.setIsSearchActive(false)
            end
        end,
        v3
    )

    v3 = {u24, u9, reducedMotion}
    React.useEffect(
        function()
            -- Line: 56
            -- upvalues: u24 (val), Motion (upval), u9 (val), reducedMotion (val)
            -- upvalues: FIntBuildCompactSearchFadeMilliseconds (upval)
            u24(
                Motion.createState(
                    {progress = if not u9 then 0 else 1},
                    {
                        default = Motion.transition({
                            duration = if not reducedMotion then FIntBuildCompactSearchFadeMilliseconds / 1000 else 0,
                            easingStyle = Enum.EasingStyle.Quad,
                        }),
                    }
                )
            )
        end,
        v3
    )

    return {isCompactSearchOpen = u9, fadeProgress = v1.progress, headerRef = u5}
end