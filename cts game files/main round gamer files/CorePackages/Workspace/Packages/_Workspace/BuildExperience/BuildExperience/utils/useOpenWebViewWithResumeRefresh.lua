-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.utils.useOpenWebViewWithResumeRefresh
-- Decompile time: 3.16 ms

local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local Parent = script:FindFirstAncestor("BuildExperience").Parent
local React = require(Parent.React)
local useOpenWebView = require(Parent.WebViewUtils).useOpenWebView

return function(a1, a2, a3, a4)
    -- Line: 13
    -- upvalues: useOpenWebView (val), React (val), AppLifecycleObserverService (val)
    -- types: a1: string, a2: string, a3: function?, a4: table?
    local u5 = useOpenWebView()
    local u9 = React.useRef(false)
    local u13 = React.useRef(false)
    local v1 = {a3}
    local u19 = React.useCallback(
        function() -- Line: 22; upvalues: u9 (val), a3 (val)
            if not u9.current then
                return
            end

            u9.current = false

            if a3 ~= nil then
                a3()
            end
        end,
        v1
    )
    local v2 = {a3}
    local u25 = React.useCallback(
        function() -- Line: 31; upvalues: u13 (val), u9 (val), a3 (val)
            if not u13.current then
                return
            end

            u13.current = false
            u9.current = false

            if a3 ~= nil then
                a3()
            end
        end,
        v2
    )
    local v3 = {a4, u19, a3}

    React.useEffect(
        function()
            -- Line: 42
            -- upvalues: a3 (val), a4 (val), AppLifecycleObserverService (upval), u19 (val), u9 (val), u13 (val)
            if a3 == nil then
                return function() -- Line: 44
                end
            end

            local u9_2 = (a4 or AppLifecycleObserverService).OnUnhide:Connect(u19)

            return function() -- Line: 48; upvalues: u9 (upval), u13 (upval), u9_2 (val)
                u9.current = false
                u13.current = false

                u9_2:Disconnect()
            end
        end,
        v3
    )

    return React.useCallback(
        function() -- Line: 55; upvalues: u9 (val), a3 (val), u13 (val), u5 (val), a1 (val), a2 (val), u25 (val)
            u9.current = a3 ~= nil
            u13.current = a3 ~= nil

            u5(a1, a2, if a3 == nil then nil else u25)
        end,
        {u25, a3, u5, a2, a1}
    )
end