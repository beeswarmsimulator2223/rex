-- Script path: game:GetService("CorePackages").Packages._Index.ServiceContractsProto.ServiceContractsProto.roblox.apppageplatform.shared.v1beta1.hydration_stream_mode
-- Decompile time: 0.73 ms

require(script.Parent.Parent.Parent.Parent.Parent.proto)
require(script.Parent.Parent.Parent.Parent.Parent.proto.typeRegistry)

local v1 = {
    HydrationStreamMode = {
        fromNumber = function(a1) -- Line: 23; types: a1: number
            if a1 == 0 then
                return "HYDRATION_STREAM_MODE_INVALID"
            end

            if a1 == 1 then
                return "HYDRATION_STREAM_MODE_SINGLE"
            end

            if a1 == 2 then
                return "HYDRATION_STREAM_MODE_STRUCTURE_THEN_HYDRATION"
            end

            if a1 == 3 then
                return "HYDRATION_STREAM_MODE_ABOVE_FOLD"
            end

            return nil
        end,
        toNumber = function(a1) -- Line: 37
            if a1 == "HYDRATION_STREAM_MODE_INVALID" then
                return 0
            end

            if a1 == "HYDRATION_STREAM_MODE_SINGLE" then
                return 1
            end

            if a1 == "HYDRATION_STREAM_MODE_STRUCTURE_THEN_HYDRATION" then
                return 2
            end

            if a1 == "HYDRATION_STREAM_MODE_ABOVE_FOLD" then
                return 3
            end

            return a1
        end,
        fromName = function(a1) -- Line: 51; types: a1: string
            if a1 == "HYDRATION_STREAM_MODE_INVALID" then
                return "HYDRATION_STREAM_MODE_INVALID"
            end

            if a1 == "HYDRATION_STREAM_MODE_SINGLE" then
                return "HYDRATION_STREAM_MODE_SINGLE"
            end

            if a1 == "HYDRATION_STREAM_MODE_STRUCTURE_THEN_HYDRATION" then
                return "HYDRATION_STREAM_MODE_STRUCTURE_THEN_HYDRATION"
            end

            if a1 == "HYDRATION_STREAM_MODE_ABOVE_FOLD" then
                return "HYDRATION_STREAM_MODE_ABOVE_FOLD"
            end

            return nil
        end,
    },
}

return {HydrationStreamMode = v1.HydrationStreamMode}