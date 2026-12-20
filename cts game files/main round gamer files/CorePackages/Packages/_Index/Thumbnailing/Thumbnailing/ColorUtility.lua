-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.ColorUtility
-- Decompile time: 0.44 ms

return {
    Color3FromString = function(a1) -- Line: 4
        local v1, v2
        local v3 = a1:split("/")
        v1, v3, v2 = unpack(v3)

        return (Color3.fromRGB(tonumber(v1), tonumber(v3), (tonumber(v2))))
    end,
}