-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.MediaGallery.MediaGallery.getImageUri
-- Decompile time: 0.73 ms

return function(a1) -- Line: 4; types: a1: string?
    if a1 ~= nil and a1 ~= "" then
        local v1 = string.find(a1, "http://www.roblox.com/asset/?id=", 1, true)

        if v1 and v1 == 1 then
            return (("rbxthumb://type=Asset&id=%*&w=768&h=432"):format((string.sub(a1, 33))))
        end

        if tonumber(a1) then
            return (("rbxthumb://type=Asset&id=%*&w=768&h=432"):format(a1))
        end

        return a1
    end

    return ""
end