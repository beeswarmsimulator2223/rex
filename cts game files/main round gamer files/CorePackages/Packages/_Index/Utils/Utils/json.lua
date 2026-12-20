-- Script path: game:GetService("CorePackages").Packages._Index.Utils.Utils.json
-- Decompile time: 0.56 ms

local HttpService = game:GetService("HttpService")
return {
    stringify = function(a1, ...) -- Line: 20; upvalues: HttpService (val)
        if 0 < (select("#", ...)) then
            warn("JSON.stringify doesn't currently support more than 1 argument. All additional arguments will be ignored.")
        end

        return HttpService:JSONEncode(a1)
    end,
    parse = function(a1, ...) -- Line: 28; upvalues: HttpService (val); types: a1: string
        if 0 < (select("#", ...)) then
            warn("JSON.parse doesn't currently support more than 1 argument. All additional arguments will be ignored.")
        end

        return HttpService:JSONDecode(a1)
    end,
}