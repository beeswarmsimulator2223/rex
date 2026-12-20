-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserSearch.UserSearch.Components.UserSearchScreen.UserSearchScreen
-- Decompile time: 10.50 ms

local HttpService = game:GetService("HttpService")
local UserSearch = script:FindFirstAncestor("UserSearch")
local Parent = UserSearch.Parent
local React = require(Parent.React)
local AppPage = (require(Parent.RobloxAppEnums)).AppPage
local useStyle = require(Parent.UIBlox).Core.Style.useStyle
local FullscreenPageWithSafeArea = require(Parent.AppBlox).FullscreenPageWithSafeArea
local useNavigation = require(Parent.Navigation).useNavigation
local useLocalization = require(Parent.Localization).Hooks.useLocalization
local SocialPersonalizationSurfaceKeys = (require(Parent.SocialCommon)).Enums.SocialPersonalizationSurfaceKeys
local UserSearchHeaderBar = require(UserSearch.Components.UserSearchHeaderBar)
local Analytics = require(UserSearch.Analytics)
local FFlagUserSearchResultsHeaderEnabled = (require(Parent.SharedFlags)).FFlagUserSearchResultsHeaderEnabled
local EventNames = Analytics.EventNames
local useUserSearchAnalytics = Analytics.useUserSearchAnalytics
local Friends_AddFriends_Search = SocialPersonalizationSurfaceKeys.Friends_AddFriends_Search

return function(a1)
    -- Line: 42
    -- upvalues: useNavigation (val), useStyle (val), FFlagUserSearchResultsHeaderEnabled (val), useLocalization (val)
    -- upvalues: Friends_AddFriends_Search (val), React (val), HttpService (val), useUserSearchAnalytics (val)
    -- upvalues: EventNames (val), AppPage (val), FullscreenPageWithSafeArea (val), UserSearchHeaderBar (val)
    -- types: a1: table
    local personalizationSettingsSurfaceKey
    local renderUserSearchResults = a1.renderUserSearchResults
    local u3 = useNavigation()
    local v1 = useStyle()
    local Tokens = v1.Tokens
    local searchKeyword = u3.getParam("searchKeyword")
    local shouldShowUserSearchLandingPage = u3.getParam("shouldShowUserSearchLandingPage")
    local entryPoint = u3.getParam("entryPoint")
    local v2 = if not FFlagUserSearchResultsHeaderEnabled then
        nil
    else
        useLocalization({resultsHeaderTitle = "Feature.PlayerSearchResults.Heading.SearchResults"})
    local resultsHeaderTitle = if not FFlagUserSearchResultsHeaderEnabled then
        nil
    else
        v2.resultsHeaderTitle

    if not FFlagUserSearchResultsHeaderEnabled then
        personalizationSettingsSurfaceKey = nil
    else
        personalizationSettingsSurfaceKey = u3.getParam("personalizationSettingsSurfaceKey")

        if not personalizationSettingsSurfaceKey then
            personalizationSettingsSurfaceKey = Friends_AddFriends_Search
        end
    end

    local u40 = React.useRef(HttpService:GenerateGUID(false))
    local u47 = useUserSearchAnalytics({currentPage = entryPoint, userSearchSessionId = u40.current})

    React.useEffect(
        function() -- Line: 72; upvalues: shouldShowUserSearchLandingPage (val), u47 (val), EventNames (upval)
            if shouldShowUserSearchLandingPage then
                u47.fireAnalyticsEvent(EventNames.UserSearchBarOpen)
            end
        end,
        {}
    )

    return React.createElement(
        FullscreenPageWithSafeArea,
        {
            includeStatusBar = true,
            BackgroundColor3 = v1.Theme.BackgroundDefault.Color,
            BackgroundTransparency = v1.Theme.BackgroundDefault.Transparency,
            buttonRef = a1.containerRef,
        },
        {
            UserSearchHeaderBar = React.createElement(
                UserSearchHeaderBar,
                {
                    searchKeyword = searchKeyword,
                    focusOnSearchInput = shouldShowUserSearchLandingPage,
                    onSubmitSearch = React.useCallback(
                        function(a1)
                            -- Line: 78
                            -- upvalues: u3 (val), AppPage (upval), entryPoint (val)
                            -- upvalues: FFlagUserSearchResultsHeaderEnabled (upval)
                            -- upvalues: personalizationSettingsSurfaceKey (val), u47 (val), EventNames (upval)
                            u3.replace(
                                AppPage.UserSearch,
                                {
                                    searchKeyword = a1,
                                    entryPoint = entryPoint,
                                    personalizationSettingsSurfaceKey = if not FFlagUserSearchResultsHeaderEnabled then
                                        nil
                                    else
                                        personalizationSettingsSurfaceKey,
                                }
                            )

                            u47.fireAnalyticsEvent(
                                EventNames.UserSearchBarSubmit,
                                {kwd = a1}
                            )
                        end,
                        {
                            entryPoint,
                            if not FFlagUserSearchResultsHeaderEnabled then
                                nil
                            else
                                personalizationSettingsSurfaceKey,
                        }
                    ),
                    onBackClick = React.useCallback(
                        function() -- Line: 90; upvalues: u3 (val), u47 (val), EventNames (upval)
                            u3.pop()
                            u47.fireAnalyticsEvent(EventNames.UserSearchBarCancel)
                        end,
                        {}
                    ),
                    headerHeight = Tokens.Size.Size_1200,
                }
            ),
            PageContent = React.createElement(
                "Frame",
                {
                    BackgroundTransparency = 1,
                    Position = UDim2.new(0, 0, 0, Tokens.Size.Size_1200),
                    Size = UDim2.new(1, 0, 1, -Tokens.Size.Size_1200),
                },
                {
                    UserSearchPage = React.useMemo(
                        function()
                            -- Line: 97
                            -- upvalues: renderUserSearchResults (val), searchKeyword (val)
                            -- upvalues: shouldShowUserSearchLandingPage (val), u40 (val)
                            -- upvalues: FFlagUserSearchResultsHeaderEnabled (upval), resultsHeaderTitle (val)
                            -- upvalues: personalizationSettingsSurfaceKey (val)
                            return renderUserSearchResults({
                                searchKeyword = searchKeyword,
                                shouldShowUserSearchLandingPage = shouldShowUserSearchLandingPage,
                                searchUuid = u40.current,
                                resultsHeaderTitle = if not FFlagUserSearchResultsHeaderEnabled then nil else resultsHeaderTitle,
                                personalizationSettingsSurfaceKey = if not FFlagUserSearchResultsHeaderEnabled then
                                    nil
                                else
                                    personalizationSettingsSurfaceKey,
                            })
                        end,
                        {
                            searchKeyword,
                            shouldShowUserSearchLandingPage,
                            u40,
                            if not FFlagUserSearchResultsHeaderEnabled then nil else resultsHeaderTitle,
                            if not FFlagUserSearchResultsHeaderEnabled then
                                nil
                            else
                                personalizationSettingsSurfaceKey,
                        }
                    ),
                }
            ),
        }
    )
end