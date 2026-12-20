-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.QRCodeView.QRCodeView
-- Decompile time: 3.55 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local React = require(Parent.React)
local useGetProfileShareUrl = require(ProfileQRCode.Networking.useGetProfileShareUrl)
local useAnalytics = require(ProfileQRCode.Analytics.useAnalytics)
local useShortUrl = require(ProfileQRCode.Rodux.useShortUrl)
local useHasLoadedSuccessfully = require(script.Parent.useHasLoadedSuccessfully)
local useLoadingState = require(ProfileQRCode.Networking.useLoadingState)
local useRefreshQrSession = require(ProfileQRCode.Networking.useRefreshQrSession)
local NetworkStatus = require(ProfileQRCode.Networking.configuredRoduxNetworking).Enum.NetworkStatus
local QRCodeFailedView = require(script.Parent.QRCodeFailedView)
local QRCodeSucceededView = require(script.Parent.QRCodeSucceededView)
local QRCodeLoadingView = require(script.Parent.QRCodeLoadingView)
local useEffectOnce = require(Parent.RoactUtils).Hooks.useEffectOnce
local EventNames = require(ProfileQRCode.Analytics.EventNames)
local useHasFailedToLoad = require(script.Parent.useHasFailedToLoad)

return function(a1)
    -- Line: 30
    -- upvalues: useAnalytics (val), useLoadingState (val), useGetProfileShareUrl (val), useRefreshQrSession (val)
    -- upvalues: useShortUrl (val), NetworkStatus (val), React (val), EventNames (val), useEffectOnce (val)
    -- upvalues: useHasLoadedSuccessfully (val), useHasFailedToLoad (val), QRCodeSucceededView (val)
    -- upvalues: QRCodeFailedView (val), QRCodeLoadingView (val)
    -- types: a1: table
    local v1
    local u2 = useAnalytics()
    local v2 = useLoadingState()
    local v3 = useGetProfileShareUrl()
    local u8 = useRefreshQrSession()
    local v4 = useShortUrl()
    local v5 = v2 == NetworkStatus.Failed

    React.useEffect(
        function() -- Line: 40; upvalues: u8 (val), u2 (val), EventNames (upval)
            (u8()):andThen(function(a1) -- Line: 41; upvalues: u2 (upval), EventNames (upval)
                local responseBody = a1 and a1.responseBody or {}
                local responseCode = a1 and a1.responseCode

                u2.fireEvent(
                    EventNames.RefreshQrSession,
                    {success = responseBody.Success, responseCode = responseCode}
                )
            end)
        end,
        {}
    )

    useEffectOnce(v3, not (v4 ~= nil))
    useHasLoadedSuccessfully(u2, v1)
    useHasFailedToLoad(u2, v5)

    return React.createElement(
        "Frame",
        {
            BackgroundTransparency = 1,
            Size = UDim2.new(0, 304, 0, if not a1.isSmallScreen then 304 else 280),
            LayoutOrder = a1.layoutOrder,
        },
        {
            View = if v1 then
                React.createElement(
                    QRCodeSucceededView,
                    {
                        qrCodeLength = 200,
                        padding = 24,
                        url = v4,
                        isSmallScreen = a1.isSmallScreen,
                    }
                )
            else
                if not v5 then
                    React.createElement(QRCodeLoadingView)
                else
                    React.createElement(
                        QRCodeFailedView,
                        {padding = 24, onActivated = v3}
                    ),
        }
    )
end