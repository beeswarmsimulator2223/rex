-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.BuildExperience.BuildExperience.Components.SuggestedContentRatingCard.useSuggestedContentRatingAttention
-- Decompile time: 5.92 ms

local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local Parent = script:FindFirstAncestor("BuildExperience").Parent
local BuildContentRating = require(Parent.DataHydration.BuildContentRating)
local DataHydration = require(Parent.DataHydration)
local React = require(Parent.React)
local SignalsReact = require(Parent.SignalsReact)

return function(a1, a2, a3)
    -- Line: 17
    -- upvalues: BuildContentRating (val), AppLifecycleObserverService (val), React (val), DataHydration (val)
    -- upvalues: SignalsReact (val)
    -- types: a1: number?, a2: boolean?
    local u6 = BuildContentRating.getBuildContentRatingStore(false)
    local u9 = if a1 == nil then nil else if not (a1 > 0) then nil else a1
    local u13 = a2 ~= false
    local u18 = a3

    if not u18 then
        u18 = AppLifecycleObserverService
    end

    local v1, u23 = React.useState(nil)
    local v2 = {u6, u9}
    local u37 = React.useCallback(
        function() -- Line: 32; upvalues: u9 (val), u6 (val), DataHydration (upval), u23 (val)
            if u9 ~= nil
                and (u6.getRating(u9).status(false)) == DataHydration.DataStatus.Ready then
                u23(u9)
            end
        end,
        v2
    )
    local u41 = React.useRef(false)
    local v3 = {u18}

    React.useEffect(
        function() -- Line: 43; upvalues: u18 (val), u41 (val)
            local u5 = u18.OnHide:Connect(function() -- Line: 44; upvalues: u41 (upval)
                u41.current = true
            end)
            local u11 = u18.OnUnhide:Connect(function() -- Line: 47; upvalues: u41 (upval)
                u41.current = false
            end)

            return function() -- Line: 50; upvalues: u5 (val), u11 (val)
                u5:Disconnect()
                u11:Disconnect()
            end
        end,
        v3
    )

    v3 = {u6, u9, u13, u18, u37}
    React.useEffect(
        function() -- Line: 59; upvalues: u9 (val), u13 (val), u41 (val), u6 (val), u18 (val), u37 (val)
            local u0 = u9

            if u0 ~= nil and u13 then
                local u8 = if not u41.current then u6.observeInChat(u0) else nil
                local u9_2 = nil
                local u16 = u18.OnHide:Connect(function() -- Line: 66; upvalues: u8 (ref)
                    if u8 ~= nil then
                        u8()

                        u8 = nil
                    end
                end)
                local u23 = u18.OnUnhide:Connect(function()
                    -- Line: 74
                    -- upvalues: u8 (ref), u6 (upval), u0 (val), u9_2 (ref), u37 (upval)
                    if u8 == nil then
                        u8 = u6.observeInChat(u0)
                    end

                    if u9_2 ~= nil then
                        u9_2()
                    end

                    u9_2 = u6.refresh(u0, u37)
                end)

                return function() -- Line: 83; upvalues: u16 (val), u23 (val), u8 (ref), u9_2 (ref)
                    u16:Disconnect()
                    u23:Disconnect()

                    if u8 ~= nil then
                        u8()
                    end

                    if u9_2 ~= nil then
                        u9_2()
                    end
                end
            end

            return nil
        end,
        v3
    )

    local u64 = React.useRef(nil)
    local v4 = {u6, u9}

    React.useEffect(
        function() -- Line: 97; upvalues: u23 (val), u64 (val), u9 (val), u6 (val)
            u23(nil)

            u64.current = if u9 == nil then nil else u6.getRating(u9).data(false)
        end,
        v4
    )

    v4 = {u6, u9, u13, u37}
    React.useEffect(
        function() -- Line: 103; upvalues: u9 (val), u13 (val), u41 (val), u6 (val), u37 (val)
            if u9 ~= nil and u13 and not u41.current then
                return u6.refresh(u9, u37)
            end

            return nil
        end,
        v4
    )

    v4 = {u6, u9}
    local u87 = React.useMemo(
        function() -- Line: 111; upvalues: u6 (val), u9 (val)
            return u6.getRating(if u9 == nil then 0 else u9)
        end,
        v4
    )
    local u91 = SignalsReact.useSignalState(u87.data)
    local v5 = {u91, u87, u37}

    React.useEffect(
        function() -- Line: 118; upvalues: u91 (val), u64 (val), u87 (val), u37 (val)
            if u91 ~= nil and u91 ~= u64.current and (u87.data(false)) == u91 then
                u37()
            end
        end,
        v5
    )

    v4 = SignalsReact.useSignalState(u6.getIsForbidden)
    local v6 = false

    if u9 ~= nil then
        v6 = false

        if v1 == u9 then
            v6 = false

            if v4[u9] ~= true then
                v6 = false

                if u91 ~= nil then
                    v6 = false

                    if u91.state == "ready" then
                        v6 = not u91.viewed
                    end
                end
            end
        end
    end

    return v6
end