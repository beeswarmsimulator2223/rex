-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.AuthSignup.AuthSignup.Thunks.SignUp
-- Decompile time: 8.40 ms

local AuthSignup = script:FindFirstAncestor("AuthSignup")
local Parent = AuthSignup.Parent
local HttpService = game:GetService("HttpService")
local MemStorageService = game:GetService("MemStorageService")
local Promise = require(Parent.Promise)
local SignUpRequests = require(AuthSignup.Requests.SignUpRequests)
local SignUpV2ErrorCodes = require(AuthSignup.Enums.SignUpV2ErrorCodes)
local AppSignupCounterNames = require(AuthSignup.Enums.AppSignupCounterNames)
local NotificationType = require(Parent.RobloxAppEnums).NotificationType
local AuthCommon = require(Parent.AuthCommon)
local AuthMemStorageKeys = AuthCommon.Enums.AuthMemStorageKeys
local reportEphemeralCounter = AuthCommon.Analytics.reportEphemeralCounter
local shouldSkipLegacyPasswordSaveEvent = AuthCommon.Utils.shouldSkipLegacyPasswordSaveEvent
local StatusCodes = require(Parent.Http).StatusCodes
local Logger = require(Parent.Loggers).Logger
local SharedFlags = require(Parent.SharedFlags)
local FFlagDisableMemStorageServicePasswordEvent = SharedFlags.FFlagDisableMemStorageServicePasswordEvent
local FFlagLuaAppSkipDuplicateIosPasswordSavePrompt = SharedFlags.FFlagLuaAppSkipDuplicateIosPasswordSavePrompt
local CredentialsProtocol = require(Parent.CredentialsProtocol)
local Constants = CredentialsProtocol.Constants
local default = CredentialsProtocol.CredentialsProtocol.default

local function signUpRequest(a1, a2) -- Line: 32; upvalues: SignUpRequests (val)
    return SignUpRequests.signUpV2(
        a1,
        a2,
        {}
    )
end

return function(a1, a2, a3, a4, a5, a6, a7, a8, a9)
    -- Line: 37
    -- upvalues: SignUpRequests (val), NotificationType (val), reportEphemeralCounter (val), AppSignupCounterNames (val)
    -- upvalues: FFlagLuaAppSkipDuplicateIosPasswordSavePrompt (val), shouldSkipLegacyPasswordSaveEvent (val)
    -- upvalues: FFlagDisableMemStorageServicePasswordEvent (val), MemStorageService (val), AuthMemStorageKeys (val)
    -- upvalues: HttpService (val), default (val), Constants (val), Logger (val), Promise (val)
    -- upvalues: SignUpV2ErrorCodes (val), StatusCodes (val)
    -- types: a9: string?
    return (SignUpRequests.signUpV2(
        a1,
        a6,
        {}
    )):andThen(
        function(a1)
            -- Line: 48
            -- upvalues: a3 (val), NotificationType (upval), reportEphemeralCounter (upval)
            -- upvalues: AppSignupCounterNames (upval), a6 (val), FFlagLuaAppSkipDuplicateIosPasswordSavePrompt (upval)
            -- upvalues: shouldSkipLegacyPasswordSaveEvent (upval), a7 (val)
            -- upvalues: FFlagDisableMemStorageServicePasswordEvent (upval), MemStorageService (upval)
            -- upvalues: AuthMemStorageKeys (upval), HttpService (upval), default (upval), Constants (upval)
            -- upvalues: Logger (upval), Promise (upval)
            local v1
            a3:BroadcastNotification("", NotificationType.DID_SIGN_UP)
            reportEphemeralCounter(AppSignupCounterNames.Success, 1)

            local username = a6.username
                and a6.password and 0 < (string.len(a6.password))
            local v2 = FFlagLuaAppSkipDuplicateIosPasswordSavePrompt

            if v2 then
                v2 = shouldSkipLegacyPasswordSaveEvent
                v1 = false

                if a7 == true then
                    v1 = username == true
                end

                v2 = v2(v1)
            end

            if not FFlagDisableMemStorageServicePasswordEvent and username and not v2 then
                MemStorageService:Fire(
                    AuthMemStorageKeys.AuthenticatedCredentials,
                    (HttpService:JSONEncode({authType = "signup", cvalue = a6.username, password = a6.password}))
                )
            end

            if a7 and a6.password then
                v1 = #a6.password

                if v1 > 0 then
                    v1 = {username = a6.username, password = a6.password}
                    local v3 = HttpService:JSONEncode(v1)

                    ;(default:registerCredentials(default.CredentialsTypes.password, v3, Constants.Defaults.PASSWORD_REGISTRATION_CREDENTIALSPROTOCOL_TIMEOUT)):andThen(
                        function(a1) -- Line: 90; upvalues: HttpService (upval), Logger (upval)
                            local v1 = if not a1 then {} else HttpService:JSONDecode(a1)

                            if v1 and v1.errorCode == nil then
                                Logger:info("Successfully registered password.")
                                return
                            end

                            Logger:warning("Error registering password: " .. (tostring(v1.errorMsg)))
                        end,
                        function(a1) -- Line: 98; upvalues: Logger (upval)
                            Logger:warning("Error registering password: " .. (tostring(a1)))
                        end
                    ):await()
                end
            end

            return Promise.resolve(a1)
        end,
        function(a1)
            -- Line: 105
            -- upvalues: HttpService (upval), reportEphemeralCounter (upval), AppSignupCounterNames (upval)
            -- upvalues: SignUpV2ErrorCodes (upval), StatusCodes (upval), Promise (upval)
            local success, err = pcall(function() -- Line: 106; upvalues: HttpService (upval), a1 (val)
                return HttpService:JSONDecode(a1.Body)
            end)

            if not success then
                return Promise.reject()
            end

            local errors = err.errors and err.errors[1] and err.errors[1].code
            reportEphemeralCounter(AppSignupCounterNames.Failure, 1)

            if errors == SignUpV2ErrorCodes.Captcha then
                reportEphemeralCounter(AppSignupCounterNames.FailureCaptcha, 1)
            elseif errors == SignUpV2ErrorCodes.TooManyAttempts then
                reportEphemeralCounter(AppSignupCounterNames.FailureThrottled, 1)
            elseif errors == SignUpV2ErrorCodes.InvalidBirthdate then
                reportEphemeralCounter(AppSignupCounterNames.FailureBirthdayInvalid, 1)
            elseif errors == SignUpV2ErrorCodes.InvalidUsername then
                reportEphemeralCounter(AppSignupCounterNames.FailureUsernameInvalid, 1)
            elseif errors == SignUpV2ErrorCodes.UsernameAlreadyTaken then
                reportEphemeralCounter(AppSignupCounterNames.FailureUsernameTaken, 1)
            elseif errors == SignUpV2ErrorCodes.InvalidPassword then
                reportEphemeralCounter(AppSignupCounterNames.FailurePasswordInvalid, 1)
            elseif errors == SignUpV2ErrorCodes.UsernameAndPasswordTheSame then
                reportEphemeralCounter(AppSignupCounterNames.FailurePasswordMatchesUsername, 1)
            elseif errors == SignUpV2ErrorCodes.UnavailableInRegion then
                reportEphemeralCounter(AppSignupCounterNames.FailureUnavailableInRegion, 1)
            elseif errors == SignUpV2ErrorCodes.PasswordTooSimple then
                reportEphemeralCounter(AppSignupCounterNames.FailurePasswordTooSimple, 1)
            elseif a1.HttpError ~= Enum.HttpError.OK then
                if a1.HttpError ~= Enum.HttpError.OK then
                    if a1.HttpError ~= Enum.HttpError.OK then
                        if a1.HttpError ~= Enum.HttpError.OK
                            or a1.StatusCode ~= StatusCodes.NOT_FOUND then
                            reportEphemeralCounter(AppSignupCounterNames.FailureUnknownError, 1)
                        else
                            reportEphemeralCounter(AppSignupCounterNames.FailureNotFound, 1)
                        end
                    elseif a1.StatusCode == StatusCodes.BAD_REQUEST then
                        reportEphemeralCounter(AppSignupCounterNames.FailureBadRequest, 1)
                    elseif a1.HttpError ~= Enum.HttpError.OK
                        or a1.StatusCode ~= StatusCodes.NOT_FOUND then
                        reportEphemeralCounter(AppSignupCounterNames.FailureUnknownError, 1)
                    else
                        reportEphemeralCounter(AppSignupCounterNames.FailureNotFound, 1)
                    end
                elseif a1.StatusCode == StatusCodes.INTERNAL_SERVER_ERROR then
                    reportEphemeralCounter(AppSignupCounterNames.FailureInternalServerError, 1)
                elseif a1.HttpError ~= Enum.HttpError.OK then
                    if a1.HttpError ~= Enum.HttpError.OK
                        or a1.StatusCode ~= StatusCodes.NOT_FOUND then
                        reportEphemeralCounter(AppSignupCounterNames.FailureUnknownError, 1)
                    else
                        reportEphemeralCounter(AppSignupCounterNames.FailureNotFound, 1)
                    end
                elseif a1.StatusCode == StatusCodes.BAD_REQUEST then
                    reportEphemeralCounter(AppSignupCounterNames.FailureBadRequest, 1)
                elseif a1.HttpError ~= Enum.HttpError.OK
                    or a1.StatusCode ~= StatusCodes.NOT_FOUND then
                    reportEphemeralCounter(AppSignupCounterNames.FailureUnknownError, 1)
                else
                    reportEphemeralCounter(AppSignupCounterNames.FailureNotFound, 1)
                end
            elseif a1.StatusCode == StatusCodes.TOO_MANY_REQUESTS then
                reportEphemeralCounter(AppSignupCounterNames.FailureThrottled, 1)
            elseif a1.HttpError ~= Enum.HttpError.OK then
                if a1.HttpError ~= Enum.HttpError.OK then
                    if a1.HttpError ~= Enum.HttpError.OK
                        or a1.StatusCode ~= StatusCodes.NOT_FOUND then
                        reportEphemeralCounter(AppSignupCounterNames.FailureUnknownError, 1)
                    else
                        reportEphemeralCounter(AppSignupCounterNames.FailureNotFound, 1)
                    end
                elseif a1.StatusCode == StatusCodes.BAD_REQUEST then
                    reportEphemeralCounter(AppSignupCounterNames.FailureBadRequest, 1)
                elseif a1.HttpError ~= Enum.HttpError.OK
                    or a1.StatusCode ~= StatusCodes.NOT_FOUND then
                    reportEphemeralCounter(AppSignupCounterNames.FailureUnknownError, 1)
                else
                    reportEphemeralCounter(AppSignupCounterNames.FailureNotFound, 1)
                end
            elseif a1.StatusCode == StatusCodes.INTERNAL_SERVER_ERROR then
                reportEphemeralCounter(AppSignupCounterNames.FailureInternalServerError, 1)
            elseif a1.HttpError ~= Enum.HttpError.OK then
                if a1.HttpError ~= Enum.HttpError.OK
                    or a1.StatusCode ~= StatusCodes.NOT_FOUND then
                    reportEphemeralCounter(AppSignupCounterNames.FailureUnknownError, 1)
                else
                    reportEphemeralCounter(AppSignupCounterNames.FailureNotFound, 1)
                end
            elseif a1.StatusCode == StatusCodes.BAD_REQUEST then
                reportEphemeralCounter(AppSignupCounterNames.FailureBadRequest, 1)
            elseif a1.HttpError ~= Enum.HttpError.OK
                or a1.StatusCode ~= StatusCodes.NOT_FOUND then
                reportEphemeralCounter(AppSignupCounterNames.FailureUnknownError, 1)
            else
                reportEphemeralCounter(AppSignupCounterNames.FailureNotFound, 1)
            end

            return Promise.reject(errors)
        end
    )
end