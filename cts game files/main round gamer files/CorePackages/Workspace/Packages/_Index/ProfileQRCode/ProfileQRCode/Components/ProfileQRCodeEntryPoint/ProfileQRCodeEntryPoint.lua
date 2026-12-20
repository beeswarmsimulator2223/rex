-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.ProfileQRCodeEntryPoint.ProfileQRCodeEntryPoint
-- Decompile time: 1.58 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local AnalyticsService = require(ProfileQRCode.Analytics.AnalyticsService)
local Analytics = require(ProfileQRCode.Analytics)
local React = require(Parent.React)
local useLocalUserId = require(Parent.RobloxAppHooks).useLocalUserId
local ProfileQRCodePage = require(ProfileQRCode.Components.ProfileQRCodePage.ProfileQRCodePage)

return function(a1)
    -- Line: 22
    -- upvalues: Analytics (val), AnalyticsService (val), useLocalUserId (val), React (val), ProfileQRCodePage (val)
    -- types: a1: table
    return React.createElement(
        Analytics.Context.Provider,
        {
            value = {
                fireEvent = Analytics.setupFireEvent({
                    analytics = if not a1.analyticsService then AnalyticsService else a1.analyticsService,
                    infoForAllEvents = {uid = useLocalUserId(), source = a1.source},
                }),
            },
        },
        {
            Window = React.createElement(
                ProfileQRCodePage,
                {
                    appStorageService = a1.appStorageService,
                    robloxEventReceiver = a1.robloxEventReceiver,
                    onClose = a1.onClose,
                    openQrCodeScanner = a1.openQrCodeScanner,
                }
            ),
        }
    )
end