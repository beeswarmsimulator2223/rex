-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SocialServerDrivenUi.SocialServerDrivenUi.Components.SduiUserSearchTile
-- Decompile time: 6.09 ms

local Parent = script:FindFirstAncestor("SocialServerDrivenUi").Parent
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SduiCoreSystem = require(Parent.SduiCoreSystem)
local UserSearch = require(Parent.UserSearch)
local UserSearchTile = UserSearch.UserSearchTile
local Analytics = UserSearch.Analytics.Analytics
local NavigateDown = require(Parent.NavigationRodux).Thunks.NavigateDown
local SharedFlags = require(Parent.SharedFlags)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local UnifiedLogging = require(Parent.UnifiedLogging)
local findAnalyticsFieldInAncestors = SduiCoreSystem.findAnalyticsFieldInAncestors
local calculateRowPositionFields = UnifiedLogging.calculateRowPositionFields
local useDispatch = RoactUtils.Hooks.RoactRodux.useDispatch
local FFlagSignalsNavP3Dispatch = SharedFlags.FFlagSignalsNavP3Dispatch
local FFlagLuaAppSearchPeopleUnifiedSchemaFields = SharedFlags.FFlagLuaAppSearchPeopleUnifiedSchemaFields
local NavigationCommands = if not FFlagSignalsNavP3Dispatch then
    nil
else
    require(Parent.RobloxAppNavigation).NavigationCommands

return React.memo(function(a1)
    -- Line: 45
    -- upvalues: useDispatch (val), findAnalyticsFieldInAncestors (val), React (val), Analytics (val)
    -- upvalues: calculateRowPositionFields (val), AppPage (val), FFlagSignalsNavP3Dispatch (val)
    -- upvalues: NavigationCommands (val), NavigateDown (val), UserSearchTile (val), SharedFlags (val)
    -- upvalues: FFlagLuaAppSearchPeopleUnifiedSchemaFields (val)
    -- types: a1: table
    local u2 = useDispatch()
    local userId = a1.userId
    local v1 = findAnalyticsFieldInAncestors("searchQuery", a1.analyticsContext) or ""
    local u12 = findAnalyticsFieldInAncestors("userSearchSessionId", a1.analyticsContext)
    local u16 = findAnalyticsFieldInAncestors("collectionId", a1.analyticsContext)
    local u20 = findAnalyticsFieldInAncestors("collectionPosition", a1.analyticsContext)
    local appPage = if not a1.sduiContext then nil else a1.sduiContext.appPage
    local v2 = {u12, u20, u16, appPage}
    local v3 = React.useMemo(
        function() -- Line: 56; upvalues: Analytics (upval), u12 (val), u20 (val), u16 (val), appPage (val)
            return Analytics({
                infoForAllEvents = {
                    userSearchSessionId = u12,
                    sortPosition = u20,
                    sortId = u16,
                    pageContext = appPage,
                },
            }).fireAnalyticsEvent
        end,
        v2
    )
    local v4 = if not a1.analyticsContext then
        nil
    else
        if not a1.analyticsContext.getCollectionData then
            nil
        else
            a1.analyticsContext.getCollectionData()
    v2 = calculateRowPositionFields(a1.index, if not v4 then nil else v4.itemsPerRow, if not v4 then nil else v4.startRowNumber)
    local v5 = {u2, u12}
    local v6 = React.useCallback(
        function(a1)
            -- Line: 76
            -- upvalues: AppPage (upval), u12 (val), FFlagSignalsNavP3Dispatch (upval), NavigationCommands (upval)
            -- upvalues: u2 (val), NavigateDown (upval)
            local v1 = {
                name = AppPage.ProfilePlatform,
                detail = a1.userId,
                extraProps = {
                    profileType = "User",
                    profilePeekViewProps = {
                        resetPeekView = false,
                        source = "PlayerSearch",
                        contextualInfoType = a1.contextualInfoType,
                        contextualInfoDisplay = a1.contextualInfoDisplay,
                        analyticsProps = if not u12 then nil else {userSearchSessionId = u12},
                    },
                },
            }

            if FFlagSignalsNavP3Dispatch then
                NavigationCommands.down(NavigationCommands.fromLegacyPage(v1))
                return
            end

            u2(NavigateDown(v1))
        end,
        v5
    )

    if userId ~= nil and userId ~= "" then
        return React.createElement(
            UserSearchTile,
            {
                subpage = "UserSearchFeedItem",
                shouldUseCompactTiles = true,
                user = {
                    id = userId,
                    name = a1.name or "",
                    displayName = a1.displayName or "",
                    previousUsernames = if not SharedFlags.FFlagUserSearchUsePreviousUsernameMatch then
                        a1.previousUsernames or {}
                    else
                        nil,
                    isPreviousUsernameMatch = if not SharedFlags.FFlagUserSearchUsePreviousUsernameMatch then
                        nil
                    else
                        a1.isPreviousUsernameMatch,
                },
                index = a1.index or 0,
                size = UDim2.fromScale(1, 1),
                searchParameters = {searchKeyword = v1},
                luaAppNavigation = {navigateToUserInfo = v6},
                fireAnalyticsEvent = v3,
                rowInSort = v2.rowInSort,
                positionInRow = if not FFlagLuaAppSearchPeopleUnifiedSchemaFields then nil else v2.positionInRow,
                feedRowNumber = if not FFlagLuaAppSearchPeopleUnifiedSchemaFields then nil else v2.rowOnPage,
            }
        )
    end

    return nil
end)