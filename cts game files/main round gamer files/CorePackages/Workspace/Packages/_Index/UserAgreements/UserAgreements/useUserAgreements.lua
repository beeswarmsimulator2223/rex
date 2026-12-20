-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.UserAgreements.UserAgreements.useUserAgreements
-- Decompile time: 11.49 ms

local Parent = script:FindFirstAncestor("UserAgreements").Parent
local React = require(Parent.React)
local useSelector = require(Parent.RoactUtils).Hooks.RoactRodux.useSelector
local useDispatch = require(Parent.RoactUtils).Hooks.RoactRodux.useDispatch
local useSignalState = require(Parent.SignalsReact).useSignalState
local useRoactService = require(Parent.RobloxAppHooks).useRoactService
local RoactNetworking = require(Parent.RoactServiceTags).RoactNetworking
local RoactAnalytics = require(Parent.RoactServiceTags).RoactAnalytics
local AppAppLifecycleObserverService = require(Parent.RoactServiceTags).AppAppLifecycleObserverService
local LoginStatus = require(Parent.RobloxAppEnums).LoginStatus
local FFlagUseSignalsForAuthenticationStatus = require(Parent.SharedFlags).FFlagUseSignalsForAuthenticationStatus
local GetAuthenticationStatusStore = if not FFlagUseSignalsForAuthenticationStatus then
    nil
else
    require(Parent.AuthenticationStatus).GetAuthenticationStatusStore
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local FetchUpdatedUserAgreements = require(script.Parent.FetchUpdatedUserAgreements)
local useAppPolicy = require(Parent.UniversalAppPolicy).useAppPolicy
local GetFFlagUseUpdatedVNGAgreementsWorkflow = (require(Parent.SharedFlags)).GetFFlagUseUpdatedVNGAgreementsWorkflow

local function selectIsUserLoggedIn(a1) -- Line: 30; upvalues: LoginStatus (val)
    return a1.AuthenticationStatus.status == LoginStatus.LOGGED_IN
end

local function showOverlay(a1, a2, a3, a4) -- Line: 34; upvalues: SetCentralOverlay (val)
    a1(
        SetCentralOverlay(
            a2,
            {agreements = a3, agreementAccepted = a4},
            {DisableBackButtonClose = true}
        )
    )
end

local function shouldShowVngOverlay(a1) -- Line: 43
    for i, j in a1 do
        if j.action == "ConvertToVngUser" then
            return true
        end
    end

    return false
end

local function useFetchAndHandle()
    -- Line: 52
    -- upvalues: useRoactService (val), RoactNetworking (val), RoactAnalytics (val), useDispatch (val)
    -- upvalues: GetFFlagUseUpdatedVNGAgreementsWorkflow (val), useAppPolicy (val), SetCentralOverlay (val)
    -- upvalues: CentralOverlayType (val), React (val), FetchUpdatedUserAgreements (val), showOverlay (val)
    local u2 = useRoactService(RoactNetworking)
    local u5 = useRoactService(RoactAnalytics)
    local u7 = useDispatch()
    local u13 = if not GetFFlagUseUpdatedVNGAgreementsWorkflow() then
        nil
    else
        useAppPolicy(function(a1) -- Line: 57
            return a1.getVNGFormRequired()
        end)

    local function u18() -- Line: 62
    end

    if GetFFlagUseUpdatedVNGAgreementsWorkflow() and u13 then
        function u18() -- Line: 65; upvalues: u7 (val), SetCentralOverlay (upval), CentralOverlayType (upval)
            u7(
                SetCentralOverlay(
                    CentralOverlayType.VngContactInfoFormWebviewPopup,
                    {},
                    {DisableBackButtonClose = true}
                )
            )
        end
    end

    return (React.useCallback(
        function()
            -- Line: 72
            -- upvalues: u2 (val), u5 (val), u7 (val), GetFFlagUseUpdatedVNGAgreementsWorkflow (upval), u13 (val)
            -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), FetchUpdatedUserAgreements (upval)
            -- upvalues: u18 (ref), showOverlay (upval)
            if u2 and u5 and u7 then
                if GetFFlagUseUpdatedVNGAgreementsWorkflow() and u13 then
                    u7(
                        SetCentralOverlay(
                            CentralOverlayType.VngComplianceLoadingPopup,
                            {},
                            {DisableBackButtonClose = true}
                        )
                    )
                end

                ;(FetchUpdatedUserAgreements(u2, u5)):andThen(
                    function(a1)
                        -- Line: 84
                        -- upvalues: GetFFlagUseUpdatedVNGAgreementsWorkflow (upval), u18 (upval), showOverlay (upval)
                        -- upvalues: u7 (upval), CentralOverlayType (upval), SetCentralOverlay (upval)
                        if a1 and #a1 ~= 0 then
                            for i, j in a1 do
                                if j.action == "ConvertToVngUser" then
                                    if false then
                                        showOverlay(u7, CentralOverlayType.UserAgreementsUpdatedPopup, a1, nil)
                                        return
                                    end

                                    if GetFFlagUseUpdatedVNGAgreementsWorkflow() then
                                        showOverlay(u7, CentralOverlayType.VNGUserAgreementsPopup, a1, u18)
                                        return
                                    end

                                    showOverlay(
                                        u7,
                                        CentralOverlayType.VNGUserAgreementsPopup,
                                        a1,
                                        function(a1)
                                            -- Line: 96
                                            -- upvalues: u7 (upval), SetCentralOverlay (upval)
                                            -- upvalues: CentralOverlayType (upval)
                                            u7(
                                                SetCentralOverlay(
                                                    CentralOverlayType.VngContactInfoFormWebviewPopup,
                                                    {}
                                                )
                                            )
                                        end
                                    )

                                    return
                                end
                            end

                            if true then
                                showOverlay(u7, CentralOverlayType.UserAgreementsUpdatedPopup, a1, nil)
                                return
                            end

                            if GetFFlagUseUpdatedVNGAgreementsWorkflow() then
                                showOverlay(u7, CentralOverlayType.VNGUserAgreementsPopup, a1, u18)
                                return
                            end

                            showOverlay(
                                u7,
                                CentralOverlayType.VNGUserAgreementsPopup,
                                a1,
                                function(a1)
                                    -- Line: 96
                                    -- upvalues: u7 (upval), SetCentralOverlay (upval), CentralOverlayType (upval)
                                    u7(
                                        SetCentralOverlay(
                                            CentralOverlayType.VngContactInfoFormWebviewPopup,
                                            {}
                                        )
                                    )
                                end
                            )

                            return
                        end

                        if GetFFlagUseUpdatedVNGAgreementsWorkflow() then
                            u18()
                        end
                    end,
                    function(a1) -- Line: 103; upvalues: GetFFlagUseUpdatedVNGAgreementsWorkflow (upval), u18 (upval)
                        if GetFFlagUseUpdatedVNGAgreementsWorkflow() then
                            u18()
                        end
                    end
                )
            end
        end,
        {u2, u5, u7}
    ))
end

local function useFetchOnForegrounded()
    -- Line: 111
    -- upvalues: useRoactService (val), AppAppLifecycleObserverService (val)
    -- upvalues: FFlagUseSignalsForAuthenticationStatus (val), useSignalState (val), GetAuthenticationStatusStore (val)
    -- upvalues: LoginStatus (val), useSelector (val), selectIsUserLoggedIn (val), useFetchAndHandle (val), React (val)
    local u2 = useRoactService(AppAppLifecycleObserverService)
    local u13 = if not FFlagUseSignalsForAuthenticationStatus then
        useSelector(selectIsUserLoggedIn)
    else
        (useSignalState(GetAuthenticationStatusStore(false).getStatus)) == LoginStatus.LOGGED_IN
    local u18 = useFetchAndHandle()
    local v1 = {u2, u13, u18}

    React.useEffect(
        function() -- Line: 119; upvalues: u2 (val), u13 (val), u18 (val)
            if u2 and u13 then
                local u7 = u2.OnBecomeActive:Connect(u18)
                return function() -- Line: 125; upvalues: u7 (val)
                    u7:Disconnect()
                end
            end
        end,
        v1
    )
end

local function useFetchOnUserChanged()
    -- Line: 131
    -- upvalues: useFetchAndHandle (val), FFlagUseSignalsForAuthenticationStatus (val), useSignalState (val)
    -- upvalues: GetAuthenticationStatusStore (val), LoginStatus (val), useSelector (val), selectIsUserLoggedIn (val)
    -- upvalues: useAppPolicy (val), React (val)
    local u1 = useFetchAndHandle()
    local u12 = if not FFlagUseSignalsForAuthenticationStatus then
        useSelector(selectIsUserLoggedIn)
    else
        (useSignalState(GetAuthenticationStatusStore(false).getStatus)) == LoginStatus.LOGGED_IN
    local u18 = useAppPolicy(function(a1) -- Line: 137
        return a1.getCheckUserAgreementsUpdatedOnLogin()
    end)
    local u22, u23 = React.useState(false)
    local v1 = {u1, u12, u22, u18}

    React.useEffect(
        function() -- Line: 142; upvalues: u12 (val), u23 (val), u18 (val), u22 (val), u1 (val)
            if not u12 then
                u23(false)
                return
            end

            if u18 and not u22 then
                u23(true)
                u1()
            end
        end,
        v1
    )
end

return function() -- Line: 155; upvalues: useFetchOnUserChanged (val), useFetchOnForegrounded (val)
    useFetchOnUserChanged()
    useFetchOnForegrounded()
end