-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProgressLoading.ProgressLoading.TiltLoadingScreen.Hooks.useDeferredLoadingLifecycle
-- Decompile time: 8.12 ms

local ProgressLoading = script:FindFirstAncestor("ProgressLoading")
local Parent = ProgressLoading.Parent
local React = require(Parent.React)
local RunService = game:GetService("RunService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local LoadingScreenMilestones = require(ProgressLoading.LoadingScreenMilestones.LoadingScreenMilestones)
local Constants = require(ProgressLoading.LoadingScreenMilestones.Constants)
local FFlagLoadingScreenMilestones = (require(Parent.SharedFlags)).FFlagLoadingScreenMilestones

return function(a1, a2, a3, a4)
    -- Line: 11
    -- upvalues: React (val), Constants (val), RunService (val), FFlagLoadingScreenMilestones (val)
    -- upvalues: LoadingScreenMilestones (val), UserGameSettings (val)
    -- types: a1: boolean, a2: userdata?, a3: function?, a4: number?
    local v1, u8 = React.useState(nil)
    local u12 = React.useRef(nil)
    local u16 = React.useRef(a3)
    u16.current = a3
    local u20 = React.useRef(a4)
    u20.current = a4
    local u24 = React.useRef(false)
    local v2 = React.useCallback(
        function(a1, a2)
            -- Line: 24
            -- upvalues: u24 (val), u12 (val), Constants (upval), u16 (val)
            -- types: a1: boolean?, a2: boolean?
            if u24.current then
                return
            end

            u24.current = true

            if u12.current then
                u12.current.abort(Constants.AbortReason.Cancelled)
            end

            if u16.current then
                u16.current(a1, a2)
            end
        end,
        {}
    )
    local v3 = {a1, a2}

    React.useEffect(
        function()
            -- Line: 37
            -- upvalues: a1 (val), RunService (upval), FFlagLoadingScreenMilestones (upval)
            -- upvalues: LoadingScreenMilestones (upval), Constants (upval), u20 (val), UserGameSettings (upval)
            -- upvalues: u12 (val), u8 (val), a2 (val), u24 (val)
            if not a1 then
                return
            end

            RunService:SetRobloxGuiFocused(true)

            local u24_2 = nil
            local u7 = {}
            local u37 = nil

            if FFlagLoadingScreenMilestones then
                u24_2 = LoadingScreenMilestones.start({
                    holdEnabled = false,
                    page = Constants.Page.TiltLoadingScreen,
                    host = Constants.Host.DeferredJoin,
                    destinationUniverseId = u20.current,
                    reducedMotion = UserGameSettings.ReducedMotion,
                })
                u12.current = u24_2

                u8(u24_2)

                if u24_2 then
                    u24_2.record(Constants.Milestone.ScreenVisible)
                end

                if u24_2 and a2 then
                    local function onLoadingStateChanged()
                        -- Line: 59
                        -- upvalues: u24 (upval), a2 (upval), u24_2 (ref), Constants (upval)
                        if u24.current then
                            return
                        end

                        local PrefetchDownloadStatus = a2:GetPrefetchDownloadStatus()

                        if PrefetchDownloadStatus ~= Enum.PrefetchDownloadStatus.InProgress
                            and not a2.PregameLoadingScreenOnly then
                            if PrefetchDownloadStatus ~= Enum.PrefetchDownloadStatus.Completed then
                                u24_2.abort(Constants.AbortReason.Unmounted)
                                return
                            end

                            u24_2.dismissRequested(Constants.DismissSource.NormalReady)
                            u24_2.record(Constants.Milestone.DismissStarted)
                            u24_2.record(Constants.Milestone.ScreenHidden)
                            u24_2.complete()
                        end
                    end

                    u37 = onLoadingStateChanged

                    table.insert(u7, (a2.PrefetchDownloadStatusChanged:Connect(onLoadingStateChanged)))
                    table.insert(u7, ((a2:GetPropertyChangedSignal("PregameLoadingScreenOnly")):Connect(onLoadingStateChanged)))
                    onLoadingStateChanged()
                end
            end

            return function()
                -- Line: 85
                -- upvalues: u7 (val), u24_2 (ref), u37 (ref), Constants (upval), RunService (upval)
                for i, j in u7 do
                    j:Disconnect()
                end

                if u24_2 then
                    if u37 then
                        u37()
                    end

                    u24_2.abort(Constants.AbortReason.Unmounted)
                end

                RunService:SetRobloxGuiFocused(false)
            end
        end,
        v3
    )

    return v1, v2
end