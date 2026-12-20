-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.GenericAbuseReporting.GenericAbuseReporting.Bedui.Utils.getPlaceMediaAssetIds
-- Decompile time: 2.12 ms

local Parent = script:FindFirstAncestor("GenericAbuseReporting").Parent
local Promise = require(Parent.Promise)
local Url = require(Parent.Http).Url
local u18 = game:DefineFastFlag("RemoveDuplicatesPlaceMediaAssets", false)

return function(a1, a2) -- Line: 9; upvalues: Url (val), u18 (val), Promise (val); types: a2: string
    local v1 = string.format("%sv2/games/%s/media", Url.GAME_URL, a2)
    local u8 = {}
    local u9 = {}

    return ((a1(v1, "GET")):andThen(function(a1) -- Line: 16; upvalues: u18 (upval), u9 (val), u8 (val)
        if a1 and a1.responseBody and a1.responseBody.data then
            local v1

            for i, v in ipairs(a1.responseBody.data) do
                if v.imageId then
                    if not u18 then
                        table.insert(u8, (tostring(v.imageId)))
                    else
                        v1 = tostring(v.imageId)

                        if not u9[v1] then
                            u9[v1] = true
                            table.insert(u8, v1)
                        end
                    end
                end
            end
        end
    end)):finally(function() -- Line: 33; upvalues: Promise (upval), u8 (val)
        return Promise.resolve(u8)
    end)
end