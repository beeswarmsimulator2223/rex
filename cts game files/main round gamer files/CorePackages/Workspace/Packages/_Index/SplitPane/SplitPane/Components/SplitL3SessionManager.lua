-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Components.SplitL3SessionManager
-- Decompile time: 4.34 ms

local Parent = script:FindFirstAncestor("SplitPane").Parent
local React = require(Parent.React)
local RoactServices_3 = (require(Parent.RoactServices)).RoactServices
local AppSessionService = (require(Parent.RoactServiceTags)).AppSessionService
local SignalsReact = require(Parent.SignalsReact)
local SplitL3SessionHelper = require(script.Parent.Parent.Utils.SplitL3SessionHelper)
local SplitL3Store = require(script.Parent.Parent.Stores.SplitL3Store)
local SplitPaneStore = require(script.Parent.Parent.Stores.SplitPaneStore)
local SplitPaneContext = require(script.Parent.Parent.Context.SplitPaneContext)

local function SplitL3SessionManagerActive(a1)
    -- Line: 13
    -- upvalues: SplitL3Store (val), SignalsReact (val), React (val), SplitL3SessionHelper (val)
    local v1 = SplitL3Store.getStore()
    local v2 = SignalsReact.useSignalState(v1.getSplitL2SessionVersion)
    local u11 = SignalsReact.useSignalState(v1.getPendingSplitSubPaneTag)
    local u15 = SignalsReact.useSignalState(v1.getPendingSplitSubPaneDetail)
    local sessionService = a1.sessionService
    local v3 = {v2, u11, u15, sessionService}

    React.useLayoutEffect(
        function() -- Line: 20; upvalues: sessionService (val), SplitL3SessionHelper (upval), u11 (val), u15 (val)
            if sessionService == nil then
                return
            end

            SplitL3SessionHelper.applySplitSubPaneSession(sessionService, u11, u15)
        end,
        v3
    )

    v3 = {sessionService}
    React.useEffect(
        function() -- Line: 27; upvalues: sessionService (val), SplitL3Store (upval), SplitL3SessionHelper (upval)
            if sessionService ~= nil and sessionService.SessionChangedSignal ~= nil then
                local u8 = sessionService.SessionChangedSignal:connect(function()
                    -- Line: 31
                    -- upvalues: SplitL3Store (upval), SplitL3SessionHelper (upval), sessionService (upval)
                    local v1 = SplitL3Store.getStore()
                    SplitL3SessionHelper.applySplitSubPaneSession(sessionService, v1.getPendingSplitSubPaneTag(false), v1.getPendingSplitSubPaneDetail(false))
                end)
                return function()
                    -- Line: 39
                    -- upvalues: u8 (val), SplitL3SessionHelper (upval), sessionService (upval)
                    u8:disconnect()
                    SplitL3SessionHelper.applySplitSubPaneSession(sessionService, nil)
                end
            end
        end,
        v3
    )

    return nil
end

return RoactServices_3.connect({sessionService = AppSessionService})(function(a1)
    -- Line: 48
    -- upvalues: SignalsReact (val), SplitPaneStore (val), React (val), SplitPaneContext (val)
    -- upvalues: SplitL3SessionHelper (val), SplitL3SessionManagerActive (val)
    local sessionService = a1.sessionService
    local u8 = SignalsReact.useSignalState(SplitPaneStore.getStore().getIsBreakpointEnabled)
    local resolveEligibility = React.useContext(SplitPaneContext).resolveEligibility
    local v1 = {u8, sessionService}

    React.useLayoutEffect(
        function() -- Line: 54; upvalues: u8 (val), sessionService (val), SplitL3SessionHelper (upval)
            if u8 or sessionService == nil then
                return
            end

            SplitL3SessionHelper.applySplitSubPaneSession(sessionService, nil)
        end,
        v1
    )

    local useLayoutEffect_2 = React.useLayoutEffect
    v1 = {a1.connectRouteSignal, resolveEligibility}

    useLayoutEffect_2(
        function() -- Line: 64; upvalues: a1 (val), SplitL3SessionHelper (upval), resolveEligibility (val)
            if a1.connectRouteSignal == nil then
                return
            end

            return SplitL3SessionHelper.subscribeToRouteSignal(a1.connectRouteSignal, resolveEligibility)
        end,
        v1
    )

    if not u8 then
        return nil
    end

    return React.createElement(
        SplitL3SessionManagerActive,
        {sessionService = sessionService}
    )
end)