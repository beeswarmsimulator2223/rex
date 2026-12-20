-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.useBuildPageEligibility
-- Decompile time: 10.23 ms

local Parent = script:FindFirstAncestor("BuildExperience").Parent
local AmpUpsell = require(Parent.AmpUpsell)
local Navigation = require(Parent.Navigation)
local NavigationRodux = require(Parent.NavigationRodux)
local React = require(Parent.React)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local RobloxAppNavigation = require(Parent.RobloxAppNavigation)
local SharedFlags = require(Parent.SharedFlags)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useNavigationFocus = Navigation.useNavigationFocus
local AccessResponseEnum = AmpUpsell.AmpEnums.AccessResponseEnum
local ActionStatusEnum = AmpUpsell.AmpEnums.ActionStatusEnum
local OpenAmpWizardContainer = AmpUpsell.OpenAmpWizardContainer
local NavigateBack = NavigationRodux.Thunks.NavigateBack
local NavigateSideways = NavigationRodux.Thunks.NavigateSideways
local NavigationCommands = RobloxAppNavigation.NavigationCommands
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature = SharedFlags.FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature
local FStringCoreContentAmpNameSpace = SharedFlags.FStringCoreContentAmpNameSpace
local u56 = game:DefineFastInt("BuildPolicyRefreshTimeoutMs", 4000)
local u62 = game:DefineFastFlag("BuildEligibilityDialogNavigateHome", false)
local u65 = table.freeze({
    Prompting = "Prompting",
    Refreshing = "Refreshing",
    Ineligible = "Ineligible",
    Error = "Error",
    Leaving = "Leaving",
})

local function wasCancelled(a1) -- Line: 47; upvalues: ActionStatusEnum (val); types: a1: table?
    if a1 == nil then
        return false
    end

    for i, j in a1 do
        if j == ActionStatusEnum.Cancelled then
            return true
        end
    end

    return false
end

return {
    Status = u65,
    useBuildPageEligibility = function(a1)
        -- Line: 61
        -- upvalues: UniversalAppPolicy (val), useDispatch (val), useNavigationFocus (val), React (val), u65 (val)
        -- upvalues: FFlagSignalsNavP3Dispatch (val), NavigationCommands (val), NavigateBack (val), u62 (val)
        -- upvalues: AppPage (val), NavigateSideways (val), u56 (val), AccessResponseEnum (val), ActionStatusEnum (val)
        -- upvalues: OpenAmpWizardContainer (val), FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature (val)
        -- upvalues: FStringCoreContentAmpNameSpace (val)
        -- types: a1: boolean
        local v1
        local u4, u5 = UniversalAppPolicy.useAppPolicy(function(a1_2) -- Line: 62; upvalues: a1 (val)
            if not a1 then
                return true, true
            end

            return a1_2.getCanViewBuild(), a1_2.getCanUseBuild()
        end)
        local u7 = useDispatch()
        local u9 = useNavigationFocus()
        local u13 = React.useRef(false)
        local u17 = React.useRef(u9)
        local u21 = React.useRef(0)
        local v2, u26 = React.useState(false)
        local u31, u32 = React.useState(u65.Prompting)
        local v3 = {u7}
        local u38 = React.useCallback(
            function()
                -- Line: 76
                -- upvalues: u13 (val), u21 (val), u26 (val), u32 (val), u65 (upval), FFlagSignalsNavP3Dispatch (upval)
                -- upvalues: NavigationCommands (upval), u7 (val), NavigateBack (upval)
                u13.current = false
                u21.current = u21.current + 1

                u26(false)
                u32(u65.Leaving)

                if FFlagSignalsNavP3Dispatch then
                    NavigationCommands.back(true)
                    return
                end

                u7(NavigateBack(true))
            end,
            v3
        )

        if not u62 then
            v1 = u38
        else
            local v4 = {u7}
            v1 = React.useCallback(
                function()
                    -- Line: 89
                    -- upvalues: u13 (val), u21 (val), u26 (val), u32 (val), u65 (upval)
                    -- upvalues: FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval), AppPage (upval)
                    -- upvalues: u7 (val), NavigateSideways (upval)
                    u13.current = false
                    u21.current = u21.current + 1

                    u26(false)
                    u32(u65.Leaving)

                    if FFlagSignalsNavP3Dispatch then
                        NavigationCommands.sideways(
                            {routeName = AppPage.Home},
                            true
                        )
                        return
                    end

                    u7(
                        NavigateSideways(
                            {name = AppPage.Home},
                            true
                        )
                    )
                end,
                v4
            )
        end

        local u54 = React.useCallback(
            function()
                -- Line: 102
                -- upvalues: u26 (val), u32 (val), u65 (upval), u21 (val), u56 (upval), UniversalAppPolicy (upval)
                u26(false)
                u32(u65.Refreshing)

                local v1 = u21
                v1.current = v1.current + 1
                local current = u21.current

                task.delay(
                    u56 / 1000,
                    function()
                        -- Line: 108
                        -- upvalues: u21 (upval), current (val), UniversalAppPolicy (upval), u26 (upval), u32 (upval)
                        -- upvalues: u65 (upval)
                        if u21.current ~= current then
                            return
                        end

                        local v1 = UniversalAppPolicy.getAppFeaturePolicies()
                        local v2 = v1.getCanViewBuild()

                        if v1.getCanUseBuild() then
                            u26(true)
                            return
                        end

                        if not v2 then
                            u32(u65.Ineligible)
                            return
                        end

                        u32(u65.Error)
                    end
                )
            end,
            {}
        )
        local v5 = {u54, u38}
        local u62_2 = React.useCallback(
            function(a1, a2)
                -- Line: 127
                -- upvalues: AccessResponseEnum (upval), u54 (val), ActionStatusEnum (upval), u38 (val), u32 (val)
                -- upvalues: u65 (upval)
                if a1 == AccessResponseEnum.Granted then
                    u54()
                    return
                end

                if a2 ~= nil then
                    for i, j in a2 do
                        if j == ActionStatusEnum.Cancelled then
                            if true then
                                u38()
                                return
                            end

                            u32(u65.Error)

                            return
                        end
                    end
                end

                if false then
                    u38()
                    return
                end

                u32(u65.Error)
            end,
            v5
        )
        local v6 = {u9, u31}

        React.useEffect(
            function() -- Line: 137; upvalues: u17 (val), u9 (val), u31 (val), u65 (upval), u13 (val), u32 (val)
                local current = u17.current
                u17.current = u9

                if u9 and not current and u31 == u65.Prompting then
                    u13.current = false
                    return
                end

                if u9 and not current and u31 == u65.Leaving then
                    u13.current = false
                    u32(u65.Prompting)
                end
            end,
            v6
        )

        v6 = {u4, u5, a1}
        React.useEffect(
            function()
                -- Line: 149
                -- upvalues: a1 (val), u5 (val), u21 (val), u13 (val), u26 (val), u32 (val), u65 (upval), u4 (val)
                if not a1 then
                    return
                end

                if u5 then
                    u21.current = u21.current + 1
                    u13.current = false

                    u26(false)
                    u32(u65.Prompting)

                    return
                end

                if not u4 then
                    u21.current = u21.current + 1
                    u26(false)
                    u32(u65.Ineligible)
                end
            end,
            v6
        )

        v6 = {u4, u5, u7, a1, u62_2, u9, u31}
        React.useEffect(
            function()
                -- Line: 167
                -- upvalues: a1 (val), u9 (val), u31 (val), u65 (upval), u5 (val), u4 (val), u13 (val), u7 (val)
                -- upvalues: OpenAmpWizardContainer (upval), FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature (upval)
                -- upvalues: u62_2 (val), FStringCoreContentAmpNameSpace (upval)
                if a1
                    and u9
                    and u31 == u65.Prompting
                    and not u5
                    and u4
                    and not u13.current then
                    u13.current = true
                    u7(OpenAmpWizardContainer(FStringTriggerAgeCheckUpsellIncludingVPCAmpFeature, u62_2, nil, "BuildPage", nil, FStringCoreContentAmpNameSpace))
                end
            end,
            v6
        )

        React.useEffect(
            function() -- Line: 202; upvalues: u21 (val)
                return function() -- Line: 203; upvalues: u21 (upval)
                    local v1 = u21
                    v1.current = v1.current + 1
                end
            end,
            {}
        )

        local v7 = not a1 or u5 or v2
        local Ineligible = if v7 then u31 else if u4 then u31 else u65.Ineligible

        return {canEnterBuild = v7, status = Ineligible, onDialogDismiss = v1}
    end,
}