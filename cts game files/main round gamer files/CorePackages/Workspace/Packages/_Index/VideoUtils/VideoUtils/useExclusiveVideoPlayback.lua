-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.VideoUtils.VideoUtils.useExclusiveVideoPlayback
-- Decompile time: 5.68 ms

local AppLifecycleObserverService = game:GetService("AppLifecycleObserverService")
local Parent = (script:FindFirstAncestor("VideoUtils")).Parent
local React = require(Parent.React)
local EdpVideoBlockingConfig = require(script.Parent.EdpVideoBlockingConfig)
local VideoPlaybackCoordinator = require(script.Parent.VideoPlaybackCoordinator)
local useCanDevicePlayVideoPreview = require(script.Parent.useCanDevicePlayVideoPreview)
local u37 = true

if EdpVideoBlockingConfig.enableManufacturerDeny ~= true then
    u37 = true

    if EdpVideoBlockingConfig.enableDeviceDeny ~= true then
        u37 = true

        if EdpVideoBlockingConfig.enableMaxMemoryDeny ~= true then
            u37 = EdpVideoBlockingConfig.enableAvailableRamDeny == true
        end
    end
end

return function(a1, a2, a3, a4)
    -- Line: 25
    -- upvalues: useCanDevicePlayVideoPreview (val), EdpVideoBlockingConfig (val), React (val), u37 (val)
    -- upvalues: AppLifecycleObserverService (val), VideoPlaybackCoordinator (val)
    -- types: a1: boolean, a2: string, a3: boolean, a4: string?
    local u58
    local u8 = useCanDevicePlayVideoPreview(EdpVideoBlockingConfig, "", a2)
    local v1 = {a3, a1, u8}
    local v2 = React.useMemo(
        function() -- Line: 34; upvalues: u37 (upval), a3 (val), a1 (val), u8 (val)
            if u37 and a3 and a1 then
                return not u8()
            end

            return false
        end,
        v1
    )
    local v3, u21 = React.useState(true)

    React.useEffect(
        function() -- Line: 42; upvalues: AppLifecycleObserverService (upval), u21 (val)
            local u5 = AppLifecycleObserverService.OnHide:Connect(function() -- Line: 43; upvalues: u21 (upval)
                u21(false)
            end)
            local u11 = AppLifecycleObserverService.OnUnhide:Connect(function() -- Line: 46; upvalues: u21 (upval)
                u21(true)
            end)

            return function() -- Line: 50; upvalues: u5 (val), u11 (val)
                u5:Disconnect()
                u11:Disconnect()
            end
        end,
        {}
    )

    local v4, u31 = React.useState(nil)
    local u33 = a1

    if u33 then
        u33 = not v2
    end

    local v5 = {u33, a4}
    React.useEffect(
        function() -- Line: 60; upvalues: u33 (val), u31 (val), a4 (val)
            if not u33 then
                u31(nil)
                return
            end

            u31(function(a1) -- Line: 65; upvalues: a4 (upval); types: a1: string?
                if a1 == a4 then
                    return a1
                end

                return nil
            end)
        end,
        v5
    )

    v5 = {a4}
    local v6 = React.useCallback(
        function() -- Line: 71; upvalues: u31 (val), a4 (val)
            u31(a4)
        end,
        v5
    )
    local u53 = u33

    if u53 then
        u53 = v4 ~= a4
    end

    v5, u58 = React.useState(false)
    local v7 = {u53}

    React.useEffect(
        function() -- Line: 78; upvalues: u53 (val), u58 (val), VideoPlaybackCoordinator (upval)
            if u53 then
                return VideoPlaybackCoordinator.acquireExclusivePlayback("ExclusiveVideoPlayback", u58)
            end

            u58(false)

            return nil
        end,
        v7
    )

    local v8 = u53 and v5 and v3

    return v8, v6
end