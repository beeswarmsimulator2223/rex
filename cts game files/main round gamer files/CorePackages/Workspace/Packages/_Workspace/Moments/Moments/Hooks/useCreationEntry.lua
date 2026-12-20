-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Moments.Moments.Hooks.useCreationEntry
-- Decompile time: 9.59 ms

local Moments = script:FindFirstAncestor("Moments")
local Parent = Moments.Parent
local React = require(Parent.React)
local AppTabBarRodux = require(Parent.AppTabBarRodux)
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local MomentsCommon = require(Parent.MomentsCommon)
local SetTabBarVisible = AppTabBarRodux.Actions.SetTabBarVisible
local Analytics = MomentsCommon.Analytics
local FunnelEventNames = Analytics.FunnelEventNames
local createGalleryCaptureSource = require(Moments.Capture.createGalleryCaptureSource)
local isStudio = require(Parent.MomentsCommon.isStudio)
local hasGalleryApi = require(Moments.Capture.hasGalleryApi)
local logCreationEntryResolved = require(Moments.Analytics.logCreationEntryResolved)
local FFlagMomentsCreationEntryOutcome = require(Moments.Flags.FFlagMomentsCreationEntryOutcome)
local FFlagMomentsCreationGalleryExitAnalytics = MomentsCommon.Flags.FFlagMomentsCreationGalleryExitAnalytics

return function(a1)
    -- Line: 56
    -- upvalues: React (val), useDispatch (val), isStudio (val), hasGalleryApi (val)
    -- upvalues: FFlagMomentsCreationEntryOutcome (val), Analytics (val), FunnelEventNames (val)
    -- upvalues: logCreationEntryResolved (val), createGalleryCaptureSource (val)
    -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (val), SetTabBarVisible (val)
    -- types: a1: table?
    local u4, u5 = React.useState(false)
    local v1, u10 = React.useState(false)
    local u14 = React.useRef(nil)
    local u18 = React.useRef(false)
    local u20 = useDispatch()
    local u24 = true

    if a1 ~= nil then
        u24 = a1.manageTabBarVisibility ~= false
    end

    local v2 = isStudio()
    local v3 = hasGalleryApi()
    local u30 = v2

    if not u30 then
        u30 = not v3
    end

    local v4 = {u30}
    local v5 = React.useCallback(
        function()
            -- Line: 73
            -- upvalues: FFlagMomentsCreationEntryOutcome (upval), Analytics (upval), FunnelEventNames (upval)
            -- upvalues: u30 (val), u5 (val), logCreationEntryResolved (upval), u18 (val), u14 (val)
            -- upvalues: createGalleryCaptureSource (upval), u10 (val), FFlagMomentsCreationGalleryExitAnalytics (upval)
            local u8 = if not FFlagMomentsCreationEntryOutcome then
                nil
            else
                Analytics.SessionManager.getSessionId(FunnelEventNames.FunnelTypes.CreationFlow)

            if u30 then
                u5(true)

                if FFlagMomentsCreationEntryOutcome then
                    logCreationEntryResolved.log(logCreationEntryResolved.Outcome.GalleryUnavailable, u8)
                end

                return
            end

            if u18.current then
                if FFlagMomentsCreationEntryOutcome then
                    logCreationEntryResolved.log(logCreationEntryResolved.Outcome.RequestInFlight, u8)
                end

                return
            end

            u18.current = true
            task.spawn(function()
                -- Line: 98
                -- upvalues: u14 (upval), createGalleryCaptureSource (upval), u18 (upval), u10 (upval), u5 (upval)
                -- upvalues: FFlagMomentsCreationEntryOutcome (upval), logCreationEntryResolved (upval), u8 (val)
                -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (upval)
                u14.current = createGalleryCaptureSource(
                    nil,
                    function(a1, a2, a3, a4)
                        -- Line: 101
                        -- upvalues: u18 (upval), u10 (upval), u5 (upval), FFlagMomentsCreationEntryOutcome (upval)
                        -- upvalues: logCreationEntryResolved (upval), u8 (upval)
                        -- upvalues: FFlagMomentsCreationGalleryExitAnalytics (upval)
                        u18.current = false

                        if not a2 or #a1 ~= 0 then
                            u5(true)
                        else
                            u10(true)
                        end

                        if FFlagMomentsCreationEntryOutcome then
                            local log = logCreationEntryResolved.log
                            local v1 = logCreationEntryResolved.resolveGalleryOutcome(a2, #a1, a3)
                            local v2 = if not FFlagMomentsCreationGalleryExitAnalytics
                                or not a2 or a4 == nil then
                                nil
                            else
                                {eligible = #a1, total = a4}

                            log(v1, u8, v2)
                        end
                    end
                )
            end)
        end,
        v4
    )
    local v6 = {u4, u20, u24}

    React.useEffect(
        function() -- Line: 124; upvalues: u24 (val), u4 (val), u20 (val), SetTabBarVisible (upval)
            if u24 and u4 then
                u20(SetTabBarVisible(false))
            end

            return function() -- Line: 128; upvalues: u24 (upval), u4 (upval), u20 (upval), SetTabBarVisible (upval)
                if u24 and u4 then
                    u20(SetTabBarVisible(true))
                end
            end
        end,
        v6
    )

    local v7 = React.useCallback(
        function() -- Line: 135; upvalues: u14 (val), u5 (val)
            u14.current = nil
            u5(false)
        end,
        {}
    )
    v4 = React.useCallback(
        function() -- Line: 140; upvalues: u14 (val), u10 (val)
            u14.current = nil
            u10(false)
        end,
        {}
    )

    return {
        isCreating = u4,
        showFtux = if not u30 then v1 else false,
        captureSource = if not u30 then u14.current else nil,
        onCreatePressed = v5,
        onExitCreation = v7,
        onExitFtux = v4,
    }
end