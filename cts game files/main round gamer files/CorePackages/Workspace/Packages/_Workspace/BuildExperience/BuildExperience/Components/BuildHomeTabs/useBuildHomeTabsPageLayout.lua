-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.BuildHomeTabs.useBuildHomeTabsPageLayout
-- Decompile time: 3.14 ms

local BuildExperience = script:FindFirstAncestor("BuildExperience")
local Parent = BuildExperience.Parent
local Foundation = require(Parent.Foundation)
local Motion = require(Parent.Motion)
local React = require(Parent.React)
local FFlagBuildUpdatedSearchUXForGA = require(BuildExperience.Flags.FFlagBuildUpdatedSearchUXForGA)
local FIntBuildExperienceHomeTabsSlideMilliseconds = require(BuildExperience.Flags.FIntBuildExperienceHomeTabsSlideMilliseconds)

return function(a1)
    -- Line: 24
    -- upvalues: FIntBuildExperienceHomeTabsSlideMilliseconds (val), Foundation (val), React (val), Motion (val)
    -- upvalues: FFlagBuildUpdatedSearchUXForGA (val)
    -- types: a1: table
    local u24
    local u5 = math.max(0, FIntBuildExperienceHomeTabsSlideMilliseconds) / 1000
    local reducedMotion = Foundation.Hooks.usePreferences().reducedMotion
    local useMemo = React.useMemo
    local v1 = {a1.tabs}
    local v2 = useMemo(
        function() -- Line: 29; upvalues: a1 (val)
            local v1
            local v2 = {}

            for i, j in a1.tabs do
                v1 = tostring(j.id)
                v2[v1] = i - 1
            end

            return v2
        end,
        v1
    )
    local u19 = v2[a1.activeTab] or 0
    v1, u24 = Motion.useMotion({page = u19})

    if not FFlagBuildUpdatedSearchUXForGA then
        local u38 = React.useRef(a1.showTabs)
        local showTabs = a1.showTabs
        local v3 = {u19, u24, reducedMotion, showTabs, u5}

        React.useLayoutEffect(
            function()
                -- Line: 53
                -- upvalues: showTabs (val), u38 (val), reducedMotion (val), u24 (val), Motion (upval), u19 (val)
                -- upvalues: u5 (val)
                local current = showTabs and u38.current and not reducedMotion
                u38.current = showTabs

                u24(
                    Motion.createState(
                        {page = u19},
                        {
                            default = Motion.transition({
                                duration = if not current then 0 else u5,
                                easingStyle = Enum.EasingStyle.Quad,
                            }),
                        }
                    )
                )
            end,
            v3
        )
    else
        local v4 = {u19, u24, reducedMotion, u5}
        React.useLayoutEffect(
            function() -- Line: 41; upvalues: u24 (val), Motion (upval), u19 (val), reducedMotion (val), u5 (val)
                u24(
                    Motion.createState(
                        {page = u19},
                        {
                            default = Motion.transition({
                                duration = if not reducedMotion then u5 else 0,
                                easingStyle = Enum.EasingStyle.Quad,
                            }),
                        }
                    )
                )
            end,
            v4
        )
    end

    return {pageOffset = v1.page, tabOrder = v2}
end