-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserList.UserList.Hooks.useCtaForRow
-- Decompile time: 8.58 ms

local UserList = script:FindFirstAncestor("UserList")
local Parent = UserList.Parent
local React = require(Parent.React)
local FFlagUserRowCtaAnalytics = require(Parent.SharedFlags).FFlagUserRowCtaAnalytics
local Foundation = require(Parent.Foundation)
local DataHydration = require(Parent.DataHydration)
local RoactUtils = require(Parent.RoactUtils)
local Enums = require(UserList.Common.Enums)
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local FFlagSignalsNavP3Dispatch = require(Parent.SharedFlags).FFlagSignalsNavP3Dispatch
local FFlagUserListCtaAnalyticsEnabled = require(Parent.SharedFlags).FFlagUserListCtaAnalyticsEnabled
local FFlagGameJoinCardSourceAttribution = require(Parent.SharedFlags).FFlagGameJoinCardSourceAttribution
local FFlagUserListSurfaceExtensions = require(Parent.SharedFlags).FFlagUserListSurfaceExtensions
local FFlagUserListCanonicalCtaAnalytics = require(UserList.Flags.FFlagUserListCanonicalCtaAnalytics)
local FFlagUserListViewCtaAnalytics = require(UserList.Flags.FFlagUserListViewCtaAnalytics)
local FFlagUserListRowViewCta = require(UserList.Flags.FFlagUserListRowViewCta)
local mapClientActionsToRowCta = if not FFlagUserListRowViewCta then
    nil
else
    require(UserList.Cta.mapClientActionsToRowCta)
local reportCtaActivated = require(UserList.Analytics.reportCtaActivated)
local reportViewCta = require(UserList.Analytics.reportViewCta)
local NavigationCommands = require(Parent.RobloxAppNavigation).NavigationCommands
local AppPage = require(Parent.RobloxAppEnums).AppPage
local DataStatus = DataHydration.DataStatus
local ButtonTypes = Enums.ButtonTypes
local ButtonVariant = Foundation.Enums.ButtonVariant
local mapServerActionsToRowCta = require(UserList.Cta.mapServerActionsToRowCta)

require(UserList.Common.Types)

local u104 = {isLoading = true}

local function buildJoinCta(a1, a2, a3) -- Line: 55; types: a2: table, a3: function
    local v1 = table.clone(a1)
    v1.onActivated = a3
    v1.isDisabled = not a2.isInExperience
    v1.isLoading = a2.isLoading

    return v1
end

return function(a1, a2, a3, a4, a5, a6, a7)
    -- Line: 67
    -- upvalues: useDispatch (val), useLocalUserId (val), React (val), AppPage (val)
    -- upvalues: FFlagGameJoinCardSourceAttribution (val), FFlagSignalsNavP3Dispatch (val), NavigationCommands (val)
    -- upvalues: NavigateDown (val), Enums (val), FFlagUserListViewCtaAnalytics (val), FFlagUserRowCtaAnalytics (val)
    -- upvalues: reportViewCta (val), ButtonTypes (val), ButtonVariant (val), FFlagUserListRowViewCta (val)
    -- upvalues: mapClientActionsToRowCta (val), FFlagUserListCanonicalCtaAnalytics (val), DataStatus (val), u104 (val)
    -- upvalues: mapServerActionsToRowCta (val), FFlagUserListCtaAnalyticsEnabled (val), reportCtaActivated (val)
    -- upvalues: FFlagUserListSurfaceExtensions (val)
    -- types: a2: string?, a4: string, a6: table?, a7: number?
    local u8 = useDispatch()
    local u10 = useLocalUserId()
    local v1 = {u8}
    local u16 = React.useCallback(
        function(a1, a2)
            -- Line: 81
            -- upvalues: AppPage (upval), FFlagGameJoinCardSourceAttribution (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u8 (val), NavigateDown (upval)
            -- types: a1: string
            local v1 = {
                name = AppPage.GameJoinCard,
                userId = a1,
                joinSource = if not FFlagGameJoinCardSourceAttribution then nil else a2,
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u8(NavigateDown(v1))
        end,
        v1
    )
    local v2 = {u8, a4}
    local u23 = React.useCallback(
        function()
            -- Line: 94
            -- upvalues: AppPage (upval), a4 (val), Enums (upval), FFlagSignalsNavP3Dispatch (upval)
            -- upvalues: NavigationCommands (upval), u8 (val), NavigateDown (upval)
            local v1 = {
                name = AppPage.ProfilePlatform,
                detail = a4,
                extraProps = {profileType = Enums.EntityType.User},
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u8(NavigateDown(v1))
        end,
        v2
    )

    return React.useMemo(
        function()
            -- Line: 108
            -- upvalues: a5 (val), a4 (val), u10 (val), u23 (val), FFlagUserListViewCtaAnalytics (upval)
            -- upvalues: FFlagUserRowCtaAnalytics (upval), reportViewCta (upval), ButtonTypes (upval)
            -- upvalues: ButtonVariant (upval), FFlagUserListRowViewCta (upval), mapClientActionsToRowCta (upval)
            -- upvalues: a3 (val), FFlagUserListCanonicalCtaAnalytics (upval), a7 (val), a2 (val), DataStatus (upval)
            -- upvalues: u104 (upval), mapServerActionsToRowCta (upval), a1 (val), a6 (val)
            -- upvalues: FFlagUserListCtaAnalyticsEnabled (upval), reportCtaActivated (upval)
            -- upvalues: FFlagUserListSurfaceExtensions (upval), u16 (val), FFlagGameJoinCardSourceAttribution (upval)
            local v1, v2

            if a5 and a5.showSelfProfileCta and a4 == u10 then
                v1 = u23

                if FFlagUserListViewCtaAnalytics and not FFlagUserRowCtaAnalytics then
                    local analytics = a5.analytics

                    function v1() -- Line: 116; upvalues: reportViewCta (upval), analytics (val), u23 (upval)
                        reportViewCta(analytics)
                        u23()
                    end
                end

                return {
                    isSelfProfileCta = if not FFlagUserRowCtaAnalytics then nil else true,
                    primaryCta = {
                        type = ButtonTypes.View,
                        onActivated = v1,
                        variant = ButtonVariant.Standard,
                        minWidth = a5.primaryCtaMinWidth,
                        maxWidth = a5.primaryCtaMaxWidth,
                    },
                }
            end

            if FFlagUserListRowViewCta then
                v1 = mapClientActionsToRowCta
                v2 = a4 == u10
                v1 = v1(a3, a4, v2, a5, if not FFlagUserListCanonicalCtaAnalytics then nil else a7)

                if v1 ~= nil then
                    return v1
                end
            end

            if a2 ~= nil and a2 ~= DataStatus.NotReady then
                v1 = mapServerActionsToRowCta(a1, a3, a4, a5, if not FFlagUserListCanonicalCtaAnalytics then nil else a7)
                local primaryCta = v1.primaryCta

                if primaryCta and primaryCta.type == ButtonTypes.Join and a6 then
                    local v3 = {}
                    v2 = table.clone(primaryCta)

                    function v2.onActivated()
                        -- Line: 162
                        -- upvalues: FFlagUserListCtaAnalyticsEnabled (upval), FFlagUserRowCtaAnalytics (upval)
                        -- upvalues: a5 (upval), ButtonTypes (upval), a4 (upval)
                        -- upvalues: FFlagUserListCanonicalCtaAnalytics (upval), reportCtaActivated (upval), a7 (upval)
                        -- upvalues: FFlagUserListSurfaceExtensions (upval), u16 (upval)
                        -- upvalues: FFlagGameJoinCardSourceAttribution (upval)
                        if FFlagUserListCtaAnalyticsEnabled and not FFlagUserRowCtaAnalytics then
                            local onCtaActivated = if not a5 then nil else a5.onCtaActivated

                            if onCtaActivated ~= nil then
                                onCtaActivated({buttonType = ButtonTypes.Join, userId = a4})
                            end
                        end

                        local analytics = if not a5 then nil else a5.analytics

                        if FFlagUserListCanonicalCtaAnalytics and not FFlagUserRowCtaAnalytics then
                            reportCtaActivated(analytics, ButtonTypes.Join, a4, a7)
                        end

                        if FFlagUserListSurfaceExtensions and a5 and a5.join then
                            a5.join.onActivated(a4)
                            return
                        end

                        u16(a4, if not FFlagGameJoinCardSourceAttribution then nil else analytics)
                    end

                    v2.isDisabled = not a6.isInExperience
                    v2.isLoading = a6.isLoading
                    v3.primaryCta = v2
                    v3.secondaryCta = v1.secondaryCta

                    return v3
                end

                return v1
            end

            return u104
        end,
        {
            a1,
            a2,
            a3,
            a4,
            a5,
            a6,
            u16,
            u10,
            u23,
            if not FFlagUserListCanonicalCtaAnalytics then nil else a7,
        }
    )
end