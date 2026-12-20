-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiCoreSystem.SduiCoreSystem.ClientBinding.SduiDataBinderTransformUtils
-- Decompile time: 1.10 ms

local LocalizationService = game:GetService("LocalizationService")
return {
    snakeToCamel = function(a1) -- Line: 16; types: a1: string
        return a1:gsub(
            "_(%l)",
            function(a1) -- Line: 17
                return a1:upper()
            end
        )
    end,
    protobufTimestampToLocalTimeString = function(a1) -- Line: 25; upvalues: LocalizationService (val); types: a1: table?
        if a1 == nil then
            return nil
        end

        if a1.seconds then
            return (DateTime.fromUnixTimestamp(a1.seconds)):FormatLocalTime("ll", LocalizationService.RobloxLocaleId)
        end

        return (tostring(a1))
    end,
}