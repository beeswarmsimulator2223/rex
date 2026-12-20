-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AppChat.AppChat.Hooks.useChatSearchResultsTelemetry
-- Decompile time: 3.76 ms

local AppChat = script:FindFirstAncestor("AppChat")
local Parent = AppChat.Parent
local React = require(Parent.React)
local ChatLandingTelemetryEvents = require(AppChat.Components.ChatLanding.ChatLandingTelemetryEvents)
local ChatLandingTelemetryLayer = require(AppChat.Telemetry.Layers.ChatLandingTelemetryLayer)
local ChatSearchResultType = require(AppChat.Analytics.Enums.ChatSearchResultType)

require(AppChat.Hooks.useConversationSearch)

local useTelemetry = require(AppChat.Telemetry.useTelemetry)

return function(a1, a2)
    -- Line: 22
    -- upvalues: useTelemetry (val), ChatLandingTelemetryLayer (val), React (val), ChatLandingTelemetryEvents (val)
    -- upvalues: ChatSearchResultType (val)
    -- types: a2: number?
    local v1 = useTelemetry(ChatLandingTelemetryLayer.Context)
    local u9 = React.useRef(v1.emit)
    u9.current = v1.emit
    local u14 = React.useRef(nil)
    local u18 = React.useRef({query = "", startedAt = 0})
    local u22 = React.useRef({query = "", startedAt = 0})
    local debouncedQuery = a1.debouncedQuery

    if u22.current.query ~= debouncedQuery then
        u18.current = {
            query = debouncedQuery,
            startedAt = if debouncedQuery ~= "" then os.clock() else 0,
        }
    end

    local v2 = {debouncedQuery}
    React.useLayoutEffect(
        function() -- Line: 40; upvalues: u22 (val), u18 (val)
            u22.current = u18.current
        end,
        v2
    )

    local u50 = if a2 == nil then #a1.items else a2
    local hasError = a1.hasError
    local isActive = false

    if debouncedQuery ~= "" then
        isActive = a1.isActive

        if isActive then
            isActive = not a1.isAwaitingResults
        end
    end

    local v3 = {isActive, debouncedQuery, u50, hasError}
    React.useEffect(
        function()
            -- Line: 50
            -- upvalues: isActive (val), debouncedQuery (val), u14 (val), u9 (val), ChatLandingTelemetryEvents (upval)
            -- upvalues: u50 (val), hasError (val), ChatSearchResultType (upval), u22 (val)
            if not isActive then
                if debouncedQuery == "" then
                    u14.current = nil
                end

                return
            end

            if u14.current == debouncedQuery then
                return
            end

            u14.current = debouncedQuery
            local current = u9.current
            local SearchResultsRendered = ChatLandingTelemetryEvents.SearchResultsRendered
            local v1 = {searchResultCount = u50}
            local Error = if not hasError then
                if u50 ~= 0 then ChatSearchResultType.Results else ChatSearchResultType.NoResults
            else
                ChatSearchResultType.Error
            v1.searchResultType = Error
            v1.searchLatencyMs = math.round(((os.clock()) - u22.current.startedAt) * 1000)

            current(SearchResultsRendered, v1)
        end,
        v3
    )
end