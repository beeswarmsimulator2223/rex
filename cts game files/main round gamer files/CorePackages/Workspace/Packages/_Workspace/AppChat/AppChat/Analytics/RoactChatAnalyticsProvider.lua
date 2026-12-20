-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Analytics.RoactChatAnalyticsProvider
-- Decompile time: 4.07 ms

local Parent = script.Parent.Parent.Parent
local RbxAnalyticsService = game:GetService("RbxAnalyticsService")
local SocialLuaAnalytics = require(Parent.SocialLuaAnalytics)
local AnalyticsFactory = SocialLuaAnalytics.Analytics.AnalyticsFactory
local DefaultAnalyticsService = SocialLuaAnalytics.Analytics.DefaultAnalyticsService
local EventStreamActionList = require(script.Parent.EventStreamActionList)
local DiagActionList = require(script.Parent.DiagActionList)
local React = require(Parent.React)
local GetFFlagIsSquadEnabled = require(Parent.SharedFlags).GetFFlagIsSquadEnabled
local RoactChatAnalyticsContext = require(script.Parent.RoactChatAnalyticsContext)
local Logger = require(script.Parent.Logger)
local ChatEntryPointNames = require(Parent.SocialCommon).Enums.ChatEntryPointNames
local useSelector = (require(Parent.RoactUtils)).Hooks.RoactRodux.useSelector

return function(a1)
    -- Line: 27
    -- upvalues: ChatEntryPointNames (val), Logger (val), GetFFlagIsSquadEnabled (val), useSelector (val)
    -- upvalues: RbxAnalyticsService (val), React (val), AnalyticsFactory (val), EventStreamActionList (val)
    -- upvalues: DiagActionList (val), DefaultAnalyticsService (val), RoactChatAnalyticsContext (val)
    -- types: a1: table
    local entryPoint = a1.entryPoint

    if not entryPoint or not ChatEntryPointNames[entryPoint] then
        Logger:warning("entryPoint=" .. (tostring(entryPoint)) .. " is not a reigstered value.")

        entryPoint = ChatEntryPointNames.Unknown
    end

    local u22 = if not GetFFlagIsSquadEnabled() then
        nil
    else
        useSelector(function(a1) -- Line: 36
            local Squad = a1.Squad
                and a1.Squad.Squad and a1.Squad.Squad.currentSquad

            if Squad and Squad.squadId then
                return Squad.squadId
            end

            return nil
        end)
    local PlaySessionId = RbxAnalyticsService:GetPlaySessionId()

    return (React.createElement(
        RoactChatAnalyticsContext.Provider,
        {
            value = React.useMemo(
                function()
                    -- Line: 44
                    -- upvalues: AnalyticsFactory (upval), EventStreamActionList (upval), DiagActionList (upval)
                    -- upvalues: DefaultAnalyticsService (upval), GetFFlagIsSquadEnabled (upval), u22 (val)
                    -- upvalues: entryPoint (ref), PlaySessionId (val)
                    return AnalyticsFactory.setUpAnalyticsFactory({
                        eventLists = {EventStream = EventStreamActionList, Diag = DiagActionList},
                        analyticsImpl = {
                            EventStream = DefaultAnalyticsService.EventStream,
                            Diag = DefaultAnalyticsService.Diag,
                        },
                        staticInfoForAllEvents = {
                            channelsApiEnabled = true,
                            squadId = if not GetFFlagIsSquadEnabled() then nil else u22,
                            entryPoint = entryPoint,
                            playSessionId = PlaySessionId,
                        },
                    })()
                end,
                {u22, entryPoint, PlaySessionId}
            ),
        },
        a1.children
    ))
end