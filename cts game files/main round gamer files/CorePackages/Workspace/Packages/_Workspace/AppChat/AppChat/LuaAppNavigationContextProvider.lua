-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.LuaAppNavigationContextProvider
-- Decompile time: 5.16 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local LuaAppNavigationContext = require(script.Parent.LuaAppNavigationContext)
local EnumScreens = require(script.Parent.EnumScreens)
local u27 = (require(Parent.Loggers)).Logger:new(script.Name)
local EventNames = require(AppChat.Analytics.EventNames)
local useAnalytics = require(AppChat.Analytics.useAnalytics)
local OpenUnfilteredThreadsLearnMoreLink = require(AppChat.Conversations.Thunks.OpenUnfilteredThreadsLearnMoreLink)
local ChatPlacementContext = require(AppChat.Contexts.ChatPlacementContext)
local useChatPlacementContext = ChatPlacementContext.useChatPlacementContext
local isPlacementInExperience = ChatPlacementContext.isPlacementInExperience

function generateNavigateToGroups(a1, a2)
    -- Line: 23
    -- upvalues: EnumScreens (val), u27 (val)
    -- types: a1: table, a2: function?
    return function() -- Line: 24; upvalues: a2 (val), a1 (val), EnumScreens (upval), u27 (upval)
        if a2 then
            a2()
        end

        if a1 == nil then
            return
        end

        local v1 = a1[EnumScreens.Groups]

        if not v1 then
            u27:warning("Groups page was not set in navigateToLuaAppPages")
            return
        end

        u27:info("Navigate To Groups from App Chat")
        v1()
    end
end

local function generateNavigateToUnfilteredThreadsLearnMore(a1, a2)
    -- Line: 43
    -- upvalues: EnumScreens (val), OpenUnfilteredThreadsLearnMoreLink (val)
    -- types: a2: boolean?
    return function(a1_2)
        -- Line: 44
        -- upvalues: a1 (val), a2 (val), EnumScreens (upval), OpenUnfilteredThreadsLearnMoreLink (upval)
        -- types: a1_2: function
        if not a1 then
            return
        end

        if not a2 then
            a1(OpenUnfilteredThreadsLearnMoreLink())
            return
        end

        if a1_2 then
            a1_2(
                EnumScreens.LearnMorePartialModal,
                {},
                true
            )
        end
    end
end

function LuaAppNavigationContextProvider(a1)
    -- Line: 58
    -- upvalues: React (val), useChatPlacementContext (val), isPlacementInExperience (val), useAnalytics (val)
    -- upvalues: EventNames (val), LuaAppNavigationContext (val), EnumScreens (val)
    -- upvalues: OpenUnfilteredThreadsLearnMoreLink (val)
    -- types: a1: table
    local v1 = React.useRef(function() -- Line: 59
    end)
    local u10 = isPlacementInExperience(useChatPlacementContext().chatPlacement)
    local u12 = useAnalytics()

    if u12 then
        function v1.current() -- Line: 66; upvalues: u12 (val), EventNames (upval)
            u12.fireAnalyticsEvent(EventNames.ChatLandingGroupsBtnClicked)
        end
    end

    local createElement = React.createElement
    local Provider = LuaAppNavigationContext.Provider
    local v2 = {}
    local v3 = {
        navigateToGroups = generateNavigateToGroups(a1.navigateToLuaAppPages, v1.current),
    }
    local dispatch = a1.dispatch

    function v3.navigateToUnfilteredThreadsLearnMore(a1)
        -- Line: 44
        -- upvalues: dispatch (val), u10 (val), EnumScreens (upval), OpenUnfilteredThreadsLearnMoreLink (upval)
        -- types: a1: function
        if not dispatch then
            return
        end

        if not u10 then
            dispatch(OpenUnfilteredThreadsLearnMoreLink())
            return
        end

        if a1 then
            a1(
                EnumScreens.LearnMorePartialModal,
                {},
                true
            )
        end
    end

    v2.value = v3

    return createElement(Provider, v2, a1.children)
end

return LuaAppNavigationContextProvider