-- Script path: game:GetService("CorePackages").Packages._Index.SocialLibraries.SocialLibraries.__tests__.RhodiumHelpers.typeTextIntoElement
-- Decompile time: 0.83 ms

return function(a1, a2) -- Line: 2
    local v1 = #a2

    for i = 1, v1 do
        a1:sendText((a2:sub(i, i)))
    end

    wait(0)
end