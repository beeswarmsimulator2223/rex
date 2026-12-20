-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.SduiSharedUtilities.SduiSharedUtilities.SduiApiStorePostConfig
-- Decompile time: 1.15 ms

local HttpService = game:GetService("HttpService")
local u5 = {Json = "Json", Proto = "Proto"}
local u6 = {[u5.Json] = "application/json", [u5.Proto] = "application/x-protobuf"}

return {
    SduiApiStorePostConfigContentType = u5,
    getBodyFromPostConfig = function(a1) -- Line: 30; upvalues: u5 (val), HttpService (val); types: a1: table
        if a1.body then
            if a1.contentType == u5.Json then
                return HttpService:JSONEncode(a1.body)
            end

            if a1.contentType == u5.Proto then
                return buffer.tostring(a1.protoMessage.encode(a1.body))
            end
        end

        return nil
    end,
    getContentTypeHeaderFromPostConfig = function(a1) -- Line: 45; upvalues: u6 (val); types: a1: table
        if a1.contentType then
            return u6[a1.contentType]
        end

        return nil
    end,
}