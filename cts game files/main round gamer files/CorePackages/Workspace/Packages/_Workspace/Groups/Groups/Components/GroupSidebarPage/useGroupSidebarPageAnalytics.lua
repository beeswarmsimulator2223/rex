-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Groups.Groups.Components.GroupSidebarPage.useGroupSidebarPageAnalytics
-- Decompile time: 4.72 ms

local Groups = script:FindFirstAncestor("Groups")
local Parent = Groups.Parent
local React = require(Parent.React)
local Navigation = require(Parent.Navigation)
local Signals = require(Parent.Signals)
local SignalsReact = require(Parent.SignalsReact)
local AppAttention = require(Parent.AppAttention)
local GetAppAttentionStore = require(Parent.AppAttention.GetAppAttentionStore)
local GroupSidebarContext = require(Groups.Contexts.GroupSidebarContext)
local useGroupsWrapperContext = require(Groups.Contexts.useGroupsWrapperContext)
local useGroupSidebarAnalytics = require(Groups.Hooks.useGroupSidebarAnalytics)
local u39 = Signals.createComputed(function() -- Line: 14
    return true
end)

return function(a1)
    -- Line: 26
    -- upvalues: React (val), GroupSidebarContext (val), useGroupSidebarAnalytics (val), useGroupsWrapperContext (val)
    -- upvalues: SignalsReact (val), u39 (val), Navigation (val), GetAppAttentionStore (val), AppAttention (val)
    -- types: a1: boolean
    local v1
    local u4 = React.useContext(GroupSidebarContext)

    assert(u4, "Community sidebar analytics requires its page provider")

    local v2 = useGroupSidebarAnalytics()
    local u14 = React.useRef(v2)
    u14.current = v2
    local v3 = SignalsReact.useSignalState((useGroupsWrapperContext()).getIsFocused or u39)
    local u36 = React.useRef({onTop = v3, focused = Navigation.useEarlyIsFocused() == true, loaded = a1})
    u36.current.onTop = v3
    u36.current.focused = v1
    u36.current.loaded = a1
    local v4 = {u4}
    local u49 = React.useCallback(
        function() -- Line: 43; upvalues: u36 (val), GetAppAttentionStore (upval), u14 (val), u4 (val)
            local current = u36.current
            local onTop = not GetAppAttentionStore(false).getIsAway(false) and current.onTop

            if not onTop then
                u14.current.sessionEnded()
            else
                u14.current.sessionStarted()
            end

            local focused = onTop and current.focused and current.loaded
            u4.setPageActive(focused)

            if focused then
                u14.current.pageShown()
            end
        end,
        v4
    )
    local v5 = {u4}

    React.useEffect(
        function() -- Line: 58; upvalues: u14 (val), u4 (val)
            local current = u14.current
            return function() -- Line: 60; upvalues: u4 (upval), current (val)
                u4.setPageActive(false)
                current.sessionEnded()
            end
        end,
        v5
    )

    React.useEffect(
        u49,
        {v3, v1, a1, u49}
    )

    v5 = {u49}
    React.useEffect(
        function() -- Line: 69; upvalues: AppAttention (upval), GetAppAttentionStore (upval), u49 (val)
            return AppAttention.observeAway(
                (GetAppAttentionStore(false)).getIsAway,
                {onLeave = u49, onReturn = u49}
            )
        end,
        v5
    )
end