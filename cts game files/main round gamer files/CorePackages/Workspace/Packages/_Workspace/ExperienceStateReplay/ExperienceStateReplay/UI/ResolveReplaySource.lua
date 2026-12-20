-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExperienceStateReplay.ExperienceStateReplay.UI.ResolveReplaySource
-- Decompile time: 1.09 ms

return {
    resolve = function(a1) -- Line: 12; types: a1: string
        if string.sub(a1, 1, 4) == "RWS;" then
            return {kind = "rws", dir = string.sub(a1, 5)}
        end

        if string.sub(a1, 1, 5) ~= "FILE;" then
            return {kind = "guid", guid = a1}
        end

        local v1 = string.sub(a1, 6)
        local v2, v3 = string.match(v1, "^(.*);(%-?%d+)$")
        local v4 = if not v3 then nil else tonumber(v3)

        if v2 ~= nil and v4 ~= nil then
            return {kind = "file", dir = v2, sliceCount = v4}
        end

        return {kind = "file", dir = v2 or v1}
    end,
}