-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ExpChat.ExpChat.shouldSuppressUnreadForTabMetadata
-- Decompile time: 0.90 ms

return function(a1) -- Line: 10; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        local v1 = true

        if string.sub(a1, 1, 18) ~= "Roblox.ChatEnabled" then
            v1 = true

            if string.sub(a1, 1, 14) ~= "Roblox.Welcome" then
                v1 = true

                if string.sub(a1, 1, 14) ~= "Roblox.Summary" then
                    v1 = string.sub(a1, 1, 22) == "Roblox.Whisper.Welcome"
                end
            end
        end

        return v1
    end

    return false
end