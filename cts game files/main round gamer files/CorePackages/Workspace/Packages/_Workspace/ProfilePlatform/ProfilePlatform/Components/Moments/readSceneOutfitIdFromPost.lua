-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Components.Moments.readSceneOutfitIdFromPost
-- Decompile time: 1.98 ms

local readSceneOutfitIdFromText = require(script.Parent.readSceneOutfitIdFromText)
return function(a1) -- Line: 9; upvalues: readSceneOutfitIdFromText (val)
    local content, content_2, rbxm_data
    local tracks = a1.tracks or {}
    local v1 = nil
    local v2 = nil

    for i, j in tracks, v1, v2 do
        for k, n in j.slots or {} do
            content = n.content

            if content ~= nil and content.type == "visual" then
                content_2 = content.value.content

                if content_2 ~= nil and content_2.type == "scene" then
                    rbxm_data = content_2.value.rbxm_data

                    if typeof(rbxm_data) == "buffer" and 0 < (buffer.len(rbxm_data)) then
                        return readSceneOutfitIdFromText(buffer.tostring(rbxm_data))
                    end
                end
            end
        end
    end

    return nil
end