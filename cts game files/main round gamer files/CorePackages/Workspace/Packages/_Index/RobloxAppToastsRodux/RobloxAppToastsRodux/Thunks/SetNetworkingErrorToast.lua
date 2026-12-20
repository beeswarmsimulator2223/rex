-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.RobloxAppToastsRodux.RobloxAppToastsRodux.Thunks.SetNetworkingErrorToast
-- Decompile time: 2.27 ms

local HttpService = game:GetService("HttpService")
local getLocalizedToastStringFromHttpError = require(script.Parent.getLocalizedToastStringFromHttpError)
local Parent = script:FindFirstAncestor("RobloxAppToastsRodux").Parent
local mutedError = require(Parent.Loggers).mutedError
local ToastRodux = require(Parent.ToastRodux)
local ToastType = ToastRodux.Enums.ToastType
local SetCurrentToastMessage = ToastRodux.Actions.SetCurrentToastMessage
local tutils = require(Parent.tutils)
local u35 = game:DefineFastFlag("LuaAppMutedSetNetworkingErrorToast", false)

local function getUserFacingMessage(a1)
    -- Line: 13
    -- upvalues: HttpService (val), u35 (val), mutedError (val), tutils (val)
    local userFacingMessage
    local success, err = pcall(HttpService.JSONDecode, HttpService, a1.Body)

    if not success then
        return nil
    end

    local errors = err.errors

    if not errors then
        if u35 then
            mutedError("No errors given in err.Body, err = " .. tutils.toString(a1))
        end

        return nil
    end

    for i, v in ipairs(errors) do
        userFacingMessage = v.userFacingMessage

        if userFacingMessage ~= nil then
            return userFacingMessage
        end
    end

    return nil
end

return function(a1)
    -- Line: 37
    -- upvalues: getUserFacingMessage (val), SetCurrentToastMessage (val), ToastType (val)
    -- upvalues: getLocalizedToastStringFromHttpError (val)
    local u4 = a1 or {}
    assert(u4, "not nil")

    return function(a1)
        -- Line: 41
        -- upvalues: getUserFacingMessage (upval), u4 (ref), SetCurrentToastMessage (upval), ToastType (upval)
        -- upvalues: getLocalizedToastStringFromHttpError (upval)
        local v1 = getUserFacingMessage(u4)

        if v1 then
            a1:dispatch(
                (SetCurrentToastMessage({
                    isLocalized = true,
                    toastType = ToastType.InformationMessage,
                    toastMessage = v1,
                }))
            )
            return
        end

        local v2 = getLocalizedToastStringFromHttpError(u4.HttpError, u4.StatusCode)

        if v2 ~= nil then
            a1:dispatch(
                (SetCurrentToastMessage({toastType = ToastType.NetworkingError, toastMessage = v2}))
            )
        end
    end
end