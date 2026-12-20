-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.ProfileQRCode.ProfileQRCode.Components.ProfileQRCodeTopBar.ProfileQRCodeTopBar
-- Decompile time: 8.56 ms

local ProfileQRCode = script:FindFirstAncestor("ProfileQRCode")
local Parent = ProfileQRCode.Parent
local AppStorageService = game:GetService("AppStorageService")
local CoreGui = game:GetService("CoreGui")
local UserInputService = game:GetService("UserInputService")
local IXPService = game:GetService("IXPService")
local Localization = require(Parent.Localization)
local React = require(Parent.React)
local RoactUtils = require(Parent.RoactUtils)
local SocialCommon = require(Parent.SocialCommon)
local UIBlox = require(Parent.UIBlox)
local UniversalAppPolicy = require(Parent.UniversalAppPolicy)
local AppUserLayers = require(Parent.ExperimentLayers).AppUserLayers
local FocusNavigationUtils = require(Parent.FocusNavigationUtils)
local HeaderBar = UIBlox.App.Bar.HeaderBar
local IconButton = UIBlox.App.Button.IconButton
local IconSize = UIBlox.App.ImageSet.Enum.IconSize
local Images = UIBlox.App.ImageSet.Images
local TooltipOrientation = UIBlox.App.Dialog.Enum.TooltipOrientation
local withTooltip = UIBlox.App.Dialog.TooltipV2.withTooltip
local makeBackButton = require(Parent.AppHeaderBar).makeBackButton
local ExternalEventConnection = RoactUtils.ExternalEventConnection
local InputUtilities = SocialCommon.Utils.InputUtilities
local EventNames = require(ProfileQRCode.Analytics.EventNames)
local TextKeys = require(ProfileQRCode.Common.TextKeys)
local useAnalytics = require(ProfileQRCode.Analytics.useAnalytics)
local useAppPolicy = UniversalAppPolicy.useAppPolicy
local useLocalization = Localization.Hooks.useLocalization
local useLastInputMode = FocusNavigationUtils.useLastInputMode
local FFlagProfileQRCodeFixFocusNavigation = require(ProfileQRCode.Flags.FFlagProfileQRCodeFixFocusNavigation)
local FFlagProfileQRCodeGamepadBackFix = require(ProfileQRCode.Flags.FFlagProfileQRCodeGamepadBackFix)

local function getTooltipWasShown(a1) -- Line: 43; upvalues: AppStorageService (val)
    local u4 = a1 or AppStorageService
    assert(u4 ~= nil, "AppStorageService is not nil")

    local success, err = pcall(function() -- Line: 47; upvalues: u4 (ref)
        return u4:GetItem("QrCodeScannerTooltipSeen")
    end)

    if success and err ~= nil then
        return err == "true"
    end

    return false
end

local function setTooltipWasShown(a1, a2) -- Line: 58; upvalues: AppStorageService (val); types: a2: boolean
    local u5 = a1 or AppStorageService
    assert(u5 ~= nil, "AppStorageService is not nil")

    pcall(function() -- Line: 62; upvalues: u5 (ref), a2 (val)
        u5:SetItem("QrCodeScannerTooltipSeen", (tostring(a2)))
        u5:Flush()
    end)
end

return function(a1)
    -- Line: 76
    -- upvalues: FFlagProfileQRCodeFixFocusNavigation (val), useLastInputMode (val), useAnalytics (val)
    -- upvalues: useLocalization (val), TextKeys (val), useAppPolicy (val), React (val), AppStorageService (val)
    -- upvalues: EventNames (val), InputUtilities (val), IXPService (val), AppUserLayers (val), CoreGui (val)
    -- upvalues: TooltipOrientation (val), withTooltip (val), IconButton (val), Images (val), IconSize (val)
    -- upvalues: ExternalEventConnection (val), UserInputService (val), makeBackButton (val), HeaderBar (val)
    -- upvalues: FFlagProfileQRCodeGamepadBackFix (val)
    -- types: a1: table
    local v1 = if not FFlagProfileQRCodeFixFocusNavigation then nil else useLastInputMode() == "Focus"
    local u8 = useAnalytics()
    local v2 = useLocalization({
        title = TextKeys.Title,
        tooltipBodyText = TextKeys.TooltipText,
        tooltipHeaderText = TextKeys.TooltipTitle,
    })
    local v3 = useAppPolicy(function(a1) -- Line: 85
        return a1.getFriendCodeQrCodeScannerEnabled()
    end)
    local u24, u25 = React.useState(false)

    React.useEffect(
        function() -- Line: 90; upvalues: a1 (val), AppStorageService (upval), u25 (val), u8 (val), EventNames (upval)
            local v1
            local u5 = a1.appStorageService or AppStorageService

            assert(u5 ~= nil, "AppStorageService is not nil")

            local success, err = pcall(function() -- Line: 47; upvalues: u5 (ref)
                return u5:GetItem("QrCodeScannerTooltipSeen")
            end)
            u25(not (if not success then false else if err ~= nil then err == "true" else false))

            if not v1 then
                u8.fireEvent(EventNames.QRCodeScannerTooltipShown)
            end
        end,
        {}
    )

    local v4 = {u24}
    local u38 = React.useCallback(
        function(a1_2)
            -- Line: 98
            -- upvalues: InputUtilities (upval), u24 (val), u25 (val), a1 (val), AppStorageService (upval)
            -- types: a1_2: userdata
            if InputUtilities.isActivationInput(a1_2) and u24 then
                u25(false)

                local u14 = a1.appStorageService or AppStorageService
                assert(u14 ~= nil, "AppStorageService is not nil")

                local u21 = true
                pcall(function() -- Line: 62; upvalues: u14 (ref), u21 (val)
                    u14:SetItem("QrCodeScannerTooltipSeen", (tostring(u21)))
                    u14:Flush()
                end)
            end
        end,
        v4
    )
    local useCallback_2 = React.useCallback
    local v5 = {a1.openQrCodeScanner}
    local u44 = useCallback_2(
        function()
            -- Line: 107
            -- upvalues: IXPService (upval), AppUserLayers (upval), u8 (val), EventNames (upval), a1 (val)
            IXPService:LogUserLayerExposure(AppUserLayers.ProfileQRCodeScannerLayer)
            u8.fireEvent(EventNames.QRCodeScannerOpened)
            a1.openQrCodeScanner()
        end,
        v5
    )
    local tooltipBodyText = v2.tooltipBodyText
    local tooltipHeaderText = v2.tooltipHeaderText
    local v6 = {u44, v3, u24, tooltipBodyText, tooltipHeaderText}
    local v7 = React.useCallback(
        function()
            -- Line: 116
            -- upvalues: tooltipBodyText (val), tooltipHeaderText (val), u24 (val), CoreGui (upval)
            -- upvalues: TooltipOrientation (upval), withTooltip (upval), React (upval), IconButton (upval)
            -- upvalues: Images (upval), IconSize (upval), u44 (val), ExternalEventConnection (upval)
            -- upvalues: UserInputService (upval), u38 (val)
            return withTooltip(
                {bodyText = tooltipBodyText, headerText = tooltipHeaderText},
                {
                    DisplayOrder = 10,
                    active = u24,
                    guiTarget = CoreGui,
                    preferredOrientation = TooltipOrientation.Bottom,
                },
                function(a1)
                    -- Line: 129
                    -- upvalues: React (upval), IconButton (upval), Images (upval), IconSize (upval), u44 (upval)
                    -- upvalues: ExternalEventConnection (upval), UserInputService (upval), u38 (upval)
                    return React.createElement(
                        IconButton,
                        {
                            icon = Images["icons/actions/scan"],
                            iconSize = IconSize.Medium,
                            onActivated = u44,
                            size = UDim2.fromOffset(0, 0),
                            onAbsolutePositionChanged = a1,
                            [React.Change.AbsoluteSize] = a1,
                        },
                        {
                            InputBeganConnection = React.createElement(
                                ExternalEventConnection,
                                {event = UserInputService.InputBegan, callback = u38}
                            ),
                        }
                    )
                end
            )
        end,
        v6
    )
    local v8 = makeBackButton(a1.onClose)
    local createElement = React.createElement
    local v9 = {
        BackgroundTransparency = 1,
        ZIndex = 2,
        Size = UDim2.new(1, 0, 0, 56),
        LayoutOrder = a1.layoutOrder,
    }
    local v10 = {}
    local createElement_2 = React.createElement
    local v11 = {isSecondary = true, backgroundTransparency = 1, barHeight = 56, title = v2.title}
    v11.renderLeft = if FFlagProfileQRCodeGamepadBackFix then
        v8
    else
        if not FFlagProfileQRCodeFixFocusNavigation then
            if FFlagProfileQRCodeFixFocusNavigation then nil else v8
        else
            if not v1 then v8 else if FFlagProfileQRCodeFixFocusNavigation then nil else v8
    v11.renderRight = if not v3 then nil else v7
    v10.headerBar = createElement_2(HeaderBar, v11)

    return createElement("Frame", v9, v10)
end