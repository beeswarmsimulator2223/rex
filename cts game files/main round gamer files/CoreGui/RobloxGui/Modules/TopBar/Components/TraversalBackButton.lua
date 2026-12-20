-- Script path: game:GetService("CoreGui").RobloxGui.Modules.TopBar.Components.TraversalBackButton
-- Decompile time: 11.75 ms

local CorePackages = game:GetService("CorePackages")
local TeleportService = game:GetService("TeleportService")
local UserGameSettings = UserSettings():GetService("UserGameSettings")
local Foundation = require(CorePackages.Packages.Foundation)
local React = require(CorePackages.Packages.React)
local ReactOtter = require(CorePackages.Packages.ReactOtter)
local SignalsReact = require(CorePackages.Packages.SignalsReact)
local CoreScriptsCommon = require(CorePackages.Workspace.Packages.CoreScriptsCommon)
local CoreScriptsRoactCommon = require(CorePackages.Workspace.Packages.CoreScriptsRoactCommon)
local DataHydration = require(CorePackages.Workspace.Packages.DataHydration)
local Localization = require(CorePackages.Workspace.Packages.Localization)
local View = Foundation.View
local useTokens = Foundation.Hooks.useTokens
local SettingsShowSignal = CoreScriptsCommon.SettingsShowSignal
local Traversal = CoreScriptsRoactCommon.Traversal
local DataHydrationTypes = DataHydration.DataHydrationTypes
local getGameInfoStore = DataHydration.Game.getGameInfoStore
local Constants = Traversal.Constants
local TeleportBackButton = Traversal.TeleportBackButton
local TraversalTelemetry = Traversal.TraversalTelemetry
local useHistoryItems = Traversal.useHistoryItems
local useLocalization = Localization.Hooks.useLocalization
local FFlagUseTeleportTraversalHistory = Traversal.Flags.FFlagUseTeleportTraversalHistory
local FFlagUseLocalTraversalHistory = Traversal.Flags.FFlagUseLocalTraversalHistory
local FFlagAddTraversalBackButtonAnimation = Traversal.Flags.FFlagAddTraversalBackButtonAnimation
local u77 = game:DefineFastFlag("FixTraversalBackButtonAnimation", false)

return React.memo(function(a1)
    -- Line: 36
    -- upvalues: useTokens (val), React (val), TeleportService (val), Constants (val), SettingsShowSignal (val)
    -- upvalues: TraversalTelemetry (val), useLocalization (val), getGameInfoStore (val), DataHydrationTypes (val)
    -- upvalues: SignalsReact (val), u77 (val), FFlagAddTraversalBackButtonAnimation (val), ReactOtter (val)
    -- upvalues: UserGameSettings (val), View (val), TeleportBackButton (val)
    -- types: a1: table
    local u2 = useTokens()
    local u6 = React.useRef(nil)
    local ThirdPartyTeleportInfo, ThirdPartyTeleportInfo_2 = TeleportService:GetThirdPartyTeleportInfo(false)

    if not (ThirdPartyTeleportInfo <= Constants.NO_UNIVERSE_ID)
        and not (ThirdPartyTeleportInfo_2 <= Constants.NO_PLACE_ID) then
        local u20, u21 = React.useState(false)
        React.useEffect(
            function() -- Line: 46; upvalues: SettingsShowSignal (upval), u21 (val)
                local u4 = SettingsShowSignal:connect(function(a1) -- Line: 47; upvalues: u21 (upval)
                    u21(a1)
                end)
                return function() -- Line: 50; upvalues: u4 (val)
                    u4:Disconnect()
                end
            end,
            {}
        )

        local v1 = {u20, ThirdPartyTeleportInfo}
        React.useEffect(
            function() -- Line: 55; upvalues: u20 (val), TraversalTelemetry (upval), ThirdPartyTeleportInfo (val)
                if u20 then
                    TraversalTelemetry.sendBackButtonActionEvent({
                        integration_id = "back_button",
                        event_type = "impression",
                        destination_universe_id = ThirdPartyTeleportInfo,
                    })
                end
            end,
            v1
        )

        local u36 = useLocalization({defaultBackButtonText = "CoreScripts.TopBar.Traversal.BackButtonDefault"})
        local v2 = {ThirdPartyTeleportInfo, getGameInfoStore}
        local u47 = SignalsReact.useSignalState(
            (React.useCallback(
                function(a1)
                    -- Line: 69
                    -- upvalues: getGameInfoStore (upval), ThirdPartyTeleportInfo (val), DataHydrationTypes (upval)
                    -- upvalues: u36 (val)
                    local v1 = getGameInfoStore(a1).getAndFetchGameInfo((tostring(ThirdPartyTeleportInfo)))
                    local v2 = v1.data(a1)
                    local v3 = v1.status(a1)

                    if v2 and v3 == DataHydrationTypes.DataStatus.Ready then
                        return v2.name
                    end

                    return u36.defaultBackButtonText
                end,
                v2
            ))
        )
        local u54 = nil

        if u77 then
            u54 = React.useRef(nil)
        end

        local u58 = u2.Size.Size_2500 * 2
        local u82 = nil
        local v3 = nil
        local v4 = nil
        local v5 = nil

        if FFlagAddTraversalBackButtonAnimation then
            local v6
            local u71 = React.useRef(nil)
            local u76 = React.useRef(nil)

            if u77 then
                u82 = React.useRef(nil)
            end

            local v7 = {u2}
            local u89 = React.useMemo(
                function() -- Line: 100; upvalues: u2 (val)
                    return {
                        duration = u2.Time.Time_300,
                        easingStyle = u2.Ease.StandardOut,
                    }
                end,
                v7
            )
            v6, v7 = ReactOtter.useAnimatedBinding(
                0,
                function(a1) -- Line: 106; upvalues: u71 (ref), u77 (upval), u82 (ref), u76 (ref); types: a1: number
                    u71.current = nil

                    if not u77 then
                        u76.current = nil
                        return
                    end

                    if not u82.current and u76.current and a1 == 1 then
                        u82.current = u76.current
                    end

                    if a1 ~= 0 then
                        return
                    end

                    u76.current = 0
                end
            )
            v3 = v6
            local u100 = v7
            local v8 = {u20, u89, u47}

            React.useEffect(
                function()
                    -- Line: 119
                    -- upvalues: u20 (val), u77 (upval), u54 (ref), u47 (val), u82 (ref), u6 (val), u100 (ref)
                    -- upvalues: ReactOtter (upval), u89 (val)
                    if not u20 then
                        u100(ReactOtter.ease(0, u89))
                    elseif not u77 or u54.current == u47 then
                        u100(ReactOtter.ease(1, u89))
                    else
                        u82.current = nil
                        u54.current = u47

                        if u6.current then
                            u100(ReactOtter.ease(0.99, u89))
                        end
                    end

                    if u77 and u54.current == nil then
                        u54.current = u47
                    end
                end,
                v8
            )

            v8 = {u20}
            v4 = React.useCallback(
                function(a1)
                    -- Line: 142
                    -- upvalues: u77 (upval), u82 (ref), u20 (val), u6 (val), u71 (ref), u76 (ref), u58 (val)
                    -- types: a1: number
                    if not u77 then
                        if u20 and u6.current then
                            local X_2 = u6.current.AbsoluteSize.X

                            if not u71.current then
                                u71.current = u6.current.AbsoluteSize.X
                            end

                            if u76.current and X_2 <= u76.current then
                                return UDim2.new(0, u76.current, 0, 0)
                            end

                            if u71.current and u71.current ~= X_2 then
                                u76.current = X_2
                            end
                        end

                        return UDim2.new(0, a1 * u58, 0, 0)
                    end

                    if u82.current then
                        return UDim2.new(0, a1 * u82.current, 0, 0)
                    end

                    if u20 and u6.current then
                        local X = u6.current.AbsoluteSize.X

                        if not u71.current then
                            u71.current = u6.current.AbsoluteSize.X
                        end

                        if u76.current and X <= u76.current then
                            return UDim2.new(0, if not u77 then u76.current else X, 0, 0)
                        end

                        if u71.current and u71.current ~= X then
                            u76.current = X
                        end

                        return UDim2.new(0, a1 * u58, 0, 0)
                    end

                    return UDim2.new(0, a1 * (u76.current or u58), 0, 0)
                end,
                v8
            )
            v8 = {u20}
            v5 = React.useCallback(
                function(a1) -- Line: 182; upvalues: u20 (val)
                    local v1 = true

                    if not (a1 > 0) then
                        v1 = u20
                    end

                    return v1
                end,
                v8
            )
        end

        if FFlagAddTraversalBackButtonAnimation and not UserGameSettings.ReducedMotion then
            return (React.createElement(
                View,
                {tag = "auto-y", ZIndex = -1, Visible = v3:map(v5), Size = v3:map(v4)},
                {
                    TraversalBackButton = React.createElement(
                        TeleportBackButton,
                        {text = u47, textLimitWidth = u58, ref = u6}
                    ),
                }
            ))
        end

        return u20
            and React.createElement(
                View,
                {tag = "auto-xy shrink"},
                {
                    TraversalBackButton = React.createElement(
                        TeleportBackButton,
                        {text = u47, textLimitWidth = u58, ref = u6}
                    ),
                }
            )
    end

    return nil
end)