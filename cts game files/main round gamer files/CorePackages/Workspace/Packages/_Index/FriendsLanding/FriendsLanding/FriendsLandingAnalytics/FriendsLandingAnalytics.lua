-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.FriendsLanding.FriendsLanding.FriendsLandingAnalytics.FriendsLandingAnalytics
-- Decompile time: 8.80 ms

local FriendsLanding = script:FindFirstAncestor("FriendsLanding")
local Parent = FriendsLanding.Parent
local dependencies = require(FriendsLanding.dependencies)
local EnumScreens = require(FriendsLanding.EnumScreens)
local AppPage = require(Parent.RobloxAppEnums).AppPage
local llama = dependencies.llama
local tutils = dependencies.tutils
local ButtonClickEvents = require(script.Parent.ButtonClickEvents)
local ImpressionEvents = require(script.Parent.ImpressionEvents)
local NavigatedFromPagesEnum = require(script.Parent.NavigatedFromPagesEnum)
local ShowMoreSectionTypeEnum = require(FriendsLanding.Enums.ShowMoreSectionTypeEnum)
local Logger = require(script.Parent.Logger)
local u42 = {}
u42.__index = u42
u42.DiagCounters = {
    UserLoadedPage = game:DefineFastString("FriendsLandingUserLoadedPageCounter", "FriendsLandingUserLoadedPage"),
    ShowMoreButtonPressedFriends = game:DefineFastString("ShowMoreButtonPressedFriends", "ShowMoreButtonPressedFriends"),
    ShowMoreButtonPressedFriendRequests = game:DefineFastString("ShowMoreButtonPressedFriendRequests", "ShowMoreButtonPressedFriendRequests"),
}
local v1 = {}
v1[EnumScreens.AddFriends] = (game:DefineFastString("FriendsLandingNavigationAddFriendsCounter", "FriendsLandingNavigationAddFriends"))
v1[EnumScreens.ViewUserProfile] = (game:DefineFastString("FriendsLandingNavigationViewUserProfileCounter", "FriendsLandingNavigationViewUserProfile"))
v1[EnumScreens.GameDetailsPeekView] = (game:DefineFastString("FriendsLandingNavigationGameDetailsPeekViewCounter", "FriendsLandingNavigationGameDetailsPeekView"))
v1[EnumScreens.SearchFriends] = (game:DefineFastString("FriendsLandingSearchFriendsCounter", "FriendsLandingSearchFriends"))
u42.Navigation = v1
u42.Navigation[AppPage.Home] = (game:DefineFastString("AddFriendsHomeEntryCounter", "AddFriendsHomeEntry"))
u42.Navigation.ViewUserProfileAddFriends = game:DefineFastString("FriendsLandingViewUserProfileAddFriendsCounter", "FriendsLandingViewUserProfileAddFriends")
u42.Navigation.ConnectWithFriends = game:DefineFastString("AddFriendsConnectWithFriendsCounter", "AddFriendsConnectWithFriends")
u42.DiagStats = {
    LoadingPageTime = game:DefineFastString("FriendsLandingLoadingPageTimeStats", "FriendsLandingLoadingPageTime"),
    MountingPageTime = game:DefineFastString("FriendsLandingMountingPageTimeStats", "FriendsLandingMountingPageTime"),
}
u42.BASE_CONTEXT = "friendsLanding"

function u42.new(a1, a2, a3) -- Line: 71; upvalues: u42 (val)
    assert(a2, "FriendsLanding must be passed the ID of the local user")

    local v1 = {
        _diagImpl = a1.Diag,
        _eventStreamImpl = a1.EventStream,
        localUserId = a2,
        _getLoadingTimeInfo = a3,
        _reportedPagePerformanceOnce = {},
    }
    setmetatable(v1, u42)

    return v1
end

function u42.navigate(a1, a2) -- Line: 87; upvalues: Logger (val), u42 (val)
    Logger:info("navigate to {}", a2)

    local v1 = u42.Navigation[a2]

    if v1 then
        a1._diagImpl:reportCounter(v1, 1)
        return
    end

    Logger:error("Error from navigate: Invalid destination '{}'", a2)
end

function u42.buttonClick(a1, a2, a3)
    -- Line: 97
    -- upvalues: ButtonClickEvents (val), Logger (val), llama (val), ShowMoreSectionTypeEnum (val), u42 (val)
    assert(ButtonClickEvents.isEnumValue(a2), "invalid button name used")
    Logger:info("eventName: buttonClick btn: {}{}", a2, (a1:_toStringAdditionalArgs(a3)))

    local BASE_CONTEXT = a1.BASE_CONTEXT

    if a3 and a3.contextOverride then
        BASE_CONTEXT = a3.contextOverride
    end

    local v1 = llama.Dictionary.join(
        a3 or {},
        {btn = a2:rawValue(), uid = a1.localUserId, contextOverride = llama.None}
    )
    a1._eventStreamImpl:setRBXEventStream(BASE_CONTEXT, "buttonClick", v1)

    local ShowMoreButtonPressedFriendRequests = nil

    if a2 == ButtonClickEvents.LoadMoreUsers then
        if v1.sectionType == ShowMoreSectionTypeEnum.FriendRequests then
            ShowMoreButtonPressedFriendRequests = u42.DiagCounters.ShowMoreButtonPressedFriendRequests
        elseif v1.sectionType == ShowMoreSectionTypeEnum.Friends then
            ShowMoreButtonPressedFriendRequests = u42.DiagCounters.ShowMoreButtonPressedFriends
        end
    end

    if ShowMoreButtonPressedFriendRequests then
        a1._diagImpl:reportCounter(ShowMoreButtonPressedFriendRequests, 1)
    end
end

function u42._toStringAdditionalArgs(a1, a2) -- Line: 127; upvalues: tutils (val)
    if not a2 then
        return ""
    end

    return (string.gsub(" args: " .. tutils.toString(a2), "%s+", " "))
end

function u42.pageLoaded(a1) -- Line: 136; upvalues: Logger (val), u42 (val)
    Logger:info("pageLoaded")
    a1._diagImpl:reportCounter(u42.DiagCounters.UserLoadedPage, 1)
end

function u42.pageLoadedWithArgs(a1, a2, a3) -- Line: 142
    a1._eventStreamImpl:setRBXEventStream(a2 or a1.BASE_CONTEXT, "luaPageLoad", a3)
end

function u42:_pagePerformanceReport(a2, a3, a4) -- Line: 147; upvalues: NavigatedFromPagesEnum (val), Logger (val)
    local v1 = a4 or os.clock()
    local v2 = self._getLoadingTimeInfo and self._getLoadingTimeInfo() or {}
    local startPage = v2.startPage
    local startTime = v2.startTime

    if NavigatedFromPagesEnum.fromRawValue(startPage) and type(startTime) == "number" then
        local v3 = (v1 - startTime) * 1000
        local v4 = NavigatedFromPagesEnum[startPage].rawValue()
        local v5 = a2 .. "_" .. v4
        local v6 = {startPage = v4, loadingTime = v3, uid = self.localUserId}

        Logger:info("pageLoaded in " .. v3 .. "ms")
        self._diagImpl:reportStats(v5, v3)
        self._eventStreamImpl:setRBXEventStream(self.BASE_CONTEXT, a3, v6)

        return
    end

    Logger:warning("Cannot report loading time: incorrect startPage or startTime")
end

function u42:_reportPagePerformanceOnceCheck(a2) -- Line: 173
    if self._reportedPagePerformanceOnce[a2] then
        return true
    end

    self._reportedPagePerformanceOnce[a2] = true

    return false
end

function u42.pageMountingTimeReport(a1, a2) -- Line: 181; upvalues: u42 (val)
    if a1:_reportPagePerformanceOnceCheck("pageMountingTime") then
        return
    end

    a1:_pagePerformanceReport(u42.DiagStats.MountingPageTime, "pageMountingTime", a2)
end

function u42.pageLoadingTimeReport(a1, a2) -- Line: 189; upvalues: u42 (val)
    if a1:_reportPagePerformanceOnceCheck("pageLoadingTime") then
        return
    end

    a1:_pagePerformanceReport(u42.DiagStats.LoadingPageTime, "pageLoadingTime", a2)
end

function u42.reportAddFriendsEntrypoint(a1, a2, a3) -- Line: 197; upvalues: u42 (val), AppPage (val)
    assert(u42.Navigation[a2] ~= nil, "invalid screen")

    if a2 == AppPage.Home then
        a1._eventStreamImpl:setRBXEventStream(
            "addUniversalFriends",
            "buttonClick",
            {
                btn = "LegacyAddFriendsButton",
                absolutePosition = 1,
                showContactImporterModal = if not a3 then nil else a3.showContactImporterModal,
            }
        )
    end

    a1._diagImpl:reportCounter(u42.Navigation[a2], 1)
end

function u42.impressionEvent(a1, a2, a3) -- Line: 209; upvalues: ImpressionEvents (val)
    assert(ImpressionEvents.isEnumValue(a2), "invalid impression name used")
    a1._eventStreamImpl:setRBXEventStream("addUniversalFriends", a2:rawValue(), a3)
    a1._diagImpl:reportCounter(a2:rawValue(), 1)
end

return u42