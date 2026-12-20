-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.CapturesInExperience.CapturesInExperience.Utils.findMatchingCapture
-- Decompile time: 1.88 ms

local Parent_2 = script.Parent.Parent
require(Parent_2.Types)

local function getLocalId(a1) -- Line: 5
    if a1 and a1.LocalId then
        return a1.LocalId
    end

    return nil
end

return function(a1, a2) -- Line: 12; types: a1: table
    local LocalId, videoCapture

    if (if not a2 then nil else if not a2.LocalId then nil else a2.LocalId) == nil then
        return nil
    end

    local v1 = nil
    local v2 = nil

    for i, j in a1, v1, v2 do
        if j.LocalId == LocalId then
            return j
        end

        if j.videoCapture then
            videoCapture = j.videoCapture

            if (if not videoCapture then
                nil
            else
                if not videoCapture.LocalId then nil else videoCapture.LocalId)
                == LocalId then
                return j.videoCapture
            end
        end
    end

    return nil
end