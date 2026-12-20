-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthCommon.AuthCommon.Thunks.CrossDeviceLogin
-- Decompile time: 5.20 ms

local AuthCommon = script:FindFirstAncestor("AuthCommon")
local Parent = AuthCommon.Parent
local CentralOverlayType = require(Parent.RobloxAppEnums).CentralOverlayType
local SetCentralOverlay = require(Parent.CentralOverlay).Actions.SetCentralOverlay
local PostEnterLoginCode = require(AuthCommon.Http.Requests.PostEnterLoginCode)
local PostConfirmLoginCode = require(AuthCommon.Http.Requests.PostConfirmLoginCode)
local PostCreateLoginCode = require(AuthCommon.Http.Requests.PostCreateLoginCode)
local PostLoginCodeStatus = require(AuthCommon.Http.Requests.PostLoginCodeStatus)
local PostCancelLoginCode = require(AuthCommon.Http.Requests.PostCancelLoginCode)
local GetFFlagEnableCrossDeviceLoginUsingQRCodes = require(Parent.SharedFlags).GetFFlagEnableCrossDeviceLoginUsingQRCodes
local FFlagEnableCrossDeviceApproverDialog = require(AuthCommon.Flags.FFlagEnableCrossDeviceApproverDialog)

return {
    EnterCode = function(a1, a2) -- Line: 28; upvalues: PostEnterLoginCode (val), FFlagEnableCrossDeviceApproverDialog (val)
        return function(a1_2)
            -- Line: 29
            -- upvalues: PostEnterLoginCode (upval), a1 (val), a2 (val), FFlagEnableCrossDeviceApproverDialog (upval)
            return (PostEnterLoginCode(a1, a2)):andThen(function(a1)
                -- Line: 30
                -- upvalues: FFlagEnableCrossDeviceApproverDialog (upval)
                if not a1 or not a1.responseBody then
                    return nil
                end

                local v1 = {
                    DeviceInfo = string.format("%s\n%s", a1.responseBody.deviceInfo or "", a1.responseBody.location or ""),
                }

                if FFlagEnableCrossDeviceApproverDialog then
                    v1.Location = a1.responseBody.location or ""
                    v1.MapImagePath = a1.responseBody.mapImagePath or ""
                end

                return v1
            end)
        end
    end,
    FetchDeviceCode = function(a1) -- Line: 52; upvalues: PostCreateLoginCode (val), GetFFlagEnableCrossDeviceLoginUsingQRCodes (val)
        return function(a1_2)
            -- Line: 53
            -- upvalues: PostCreateLoginCode (upval), a1 (val), GetFFlagEnableCrossDeviceLoginUsingQRCodes (upval)
            return (PostCreateLoginCode(a1)):andThen(function(a1)
                -- Line: 54
                -- upvalues: GetFFlagEnableCrossDeviceLoginUsingQRCodes (upval)
                local responseBody = a1 and a1.responseBody

                if responseBody then
                    return {
                        DeviceCode = responseBody.code,
                        PrivateKey = responseBody.privateKey,
                        QrCodePath = if not GetFFlagEnableCrossDeviceLoginUsingQRCodes() then
                            nil
                        else
                            responseBody.imagePath,
                    }
                end

                return nil
            end)
        end
    end,
    GetLoginStatus = function(a1, a2, a3) -- Line: 69; upvalues: PostLoginCodeStatus (val)
        return function(a1_2) -- Line: 70; upvalues: PostLoginCodeStatus (upval), a1 (val), a2 (val), a3 (val)
            return (PostLoginCodeStatus(a1, a2, a3)):andThen(function(a1) -- Line: 71
                local responseBody = a1 and a1.responseBody

                if responseBody then
                    return {
                        Status = responseBody.status,
                        AccountName = responseBody.accountName,
                        AccountPictureUrl = responseBody.accountPictureUrl,
                        ExpirationTime = responseBody.expirationTime,
                    }
                end

                return nil
            end)
        end
    end,
    OpenLoginCodePrompt = function(a1) -- Line: 87; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
        return function(a1_2) -- Line: 88; upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val)
            a1_2:dispatch((SetCentralOverlay(CentralOverlayType.CrossDeviceCodePrompt, a1)))
        end
    end,
    ConfirmDeviceAccess = function(a1, a2) -- Line: 93; upvalues: PostConfirmLoginCode (val)
        return function(a1_2) -- Line: 94; upvalues: PostConfirmLoginCode (upval), a1 (val), a2 (val)
            return PostConfirmLoginCode(a1, a2)
        end
    end,
    CancelLoginCode = function(a1, a2) -- Line: 99; upvalues: PostCancelLoginCode (val)
        return function(a1_2) -- Line: 100; upvalues: PostCancelLoginCode (upval), a1 (val), a2 (val)
            return PostCancelLoginCode(a1, a2)
        end
    end,
    OpenConfirmationOverlay = function(a1, a2, a3, a4) -- Line: 105; upvalues: SetCentralOverlay (val), CentralOverlayType (val)
        return function(a1_2)
            -- Line: 106
            -- upvalues: SetCentralOverlay (upval), CentralOverlayType (upval), a1 (val), a2 (val), a3 (val), a4 (val)
            a1_2:dispatch(
                (SetCentralOverlay(
                    CentralOverlayType.CrossDeviceLoginConfirmation,
                    {
                        loginSuccess = a1,
                        closeCallback = a2,
                        retryCallback = a3,
                        deviceString = a4,
                    }
                ))
            )
        end
    end,
}