-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.Http.Http.Models.Thumbnail
-- Decompile time: 1.51 ms

local u0 = {}

function u0.new() -- Line: 12
    return {}
end

function u0.fromThumbnailData(a1, a2) -- Line: 18; upvalues: u0 (val)
    local v1 = u0.new()
    v1.universeId = tostring(a1.targetId)
    v1.state = a1.state
    v1.url = a1.imageUrl
    v1.size = a2

    return v1
end

function u0.isCompleteThumbnailData(a1) -- Line: 29
    local v1 = false

    if type(a1) == "table" then
        v1 = false

        if type(a1.targetId) == "number" then
            v1 = false

            if type(a1.state) == "string" then
                v1 = true

                if type(a1.imageUrl) ~= "string" then
                    v1 = a1.imageUrl == nil
                end
            end
        end
    end

    return v1
end

function u0.checkStateIsFinal(a1) -- Line: 36
    return a1 ~= "Pending"
end

return u0