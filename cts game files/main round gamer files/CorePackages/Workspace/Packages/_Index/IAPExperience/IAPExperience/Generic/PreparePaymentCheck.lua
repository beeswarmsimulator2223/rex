-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.IAPExperience.IAPExperience.Generic.PreparePaymentCheck
-- Decompile time: 3.53 ms

local Parent_3 = script.Parent
local Parent = Parent_3.Parent
local Parent_2 = Parent.Parent
local UserInputService = game:GetService("UserInputService")
local PaymentPlatform = require(Parent.Enums.PaymentPlatform)
local Url = require(Parent_2.Http).Url
local HttpRbxApiService = game:GetService("HttpRbxApiService")
local HttpService = game:GetService("HttpService")
local IsVRAppBuild = require(Parent_2.AppCommonLib).IsVRAppBuild
local isTenFootInterface = require(Parent_2.AppCommonLib).isTenFootInterface
local getBlockingConsolePreparePaymentCheck = require(Parent.Flags.getBlockingConsolePreparePaymentCheck)
local getIsQuestPlatform = require(Parent.Utility.getIsQuestPlatform)
local default = require(Parent_2.LoggingProtocol).default
local PreparePaymentCheckCounter = require(Parent_3.Events.PreparePaymentCheckCounter)
local u56 = game:DefineFastFlag("UsePlaystationPaymentsProtocolCommonFunctions", false)

function GetPaymentMethod(a1) -- Line: 19; upvalues: PaymentPlatform (val), getIsQuestPlatform (val)
    if a1 == Enum.Platform.PS4 then
        return "PlaystationStore"
    end

    if a1 ~= PaymentPlatform.Maquettes and not getIsQuestPlatform() then
        if a1 == Enum.Platform.XBoxOne then
            return "XboxStore"
        end

        return ""
    end

    return "QuestStore"
end

function IsPreparePaymentSuccessful(a1, a2)
    -- Line: 30
    -- upvalues: HttpService (val), HttpRbxApiService (val), Url (val), default (val), PreparePaymentCheckCounter (val)
    -- types: a1: string, a2: string
    local u6 = HttpService:JSONEncode({paymentMethod = a1, providerProductId = a2})
    local success, err = pcall(function() -- Line: 37; upvalues: HttpRbxApiService (upval), Url (upval), u6 (val)
        return HttpRbxApiService:PostAsyncFullUrl(Url.APIS_URL .. "payments-gateway/v1/prepare-payment", u6)
    end)

    if not success then
        default:logRobloxTelemetryCounter(
            PreparePaymentCheckCounter,
            1,
            {result = "Error", paymentMethod = a1}
        )
        return true
    end

    if HttpService:JSONDecode(err).isSuccess then
        default:logRobloxTelemetryCounter(
            PreparePaymentCheckCounter,
            1,
            {result = "Success", paymentMethod = a1}
        )
        return true
    end

    default:logRobloxTelemetryCounter(
        PreparePaymentCheckCounter,
        1,
        {result = "Failed", paymentMethod = a1}
    )

    return false
end

function ConsolePreparePaymentCheck(a1) -- Line: 65; upvalues: UserInputService (val), u56 (val); types: a1: string
    local Platform = UserInputService:GetPlatform()
    local v1 = GetPaymentMethod(Platform)

    if not u56 then
        if v1 ~= "" and Platform ~= Enum.Platform.XBoxOne then
            return IsPreparePaymentSuccessful(v1, a1)
        end

        return true
    end

    if Platform ~= Enum.Platform.PS4 and Platform ~= Enum.Platform.PS5 then
        if v1 ~= "" and Platform ~= Enum.Platform.XBoxOne then
            return IsPreparePaymentSuccessful(v1, a1)
        end

        return true
    end

    return true
end

return function(a1)
    -- Line: 84
    -- upvalues: IsVRAppBuild (val), isTenFootInterface (val), getBlockingConsolePreparePaymentCheck (val)
    -- types: a1: string
    if not IsVRAppBuild() and not isTenFootInterface() then
        return true
    end

    local v1 = ConsolePreparePaymentCheck(a1)

    if not getBlockingConsolePreparePaymentCheck() then
        v1 = true
    end

    return v1
end