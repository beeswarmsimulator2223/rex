-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.AvatarExperienceCommon.AvatarExperienceCommon.Backgrounds.assetSource
-- Decompile time: 4.75 ms

local InsertService = game:GetService("InsertService")
local Parent = (script:FindFirstAncestor("AvatarExperienceCommon")).Parent
local Promise = require(Parent.Promise)

require(script.Parent.types)

return {
    create = function(a1) -- Line: 19; upvalues: Promise (val)
        return function(a1_2) -- Line: 20; upvalues: Promise (upval), a1 (val); types: a1_2: number
            return Promise.new(function(a1_3, a2) -- Line: 21; upvalues: a1 (upval), a1_2 (val)
                task.spawn(function() -- Line: 22; upvalues: a1 (upval), a1_2 (upval), a2 (val), a1_3 (val)
                    local success, err = pcall(function() -- Line: 23; upvalues: a1 (upval), a1_2 (upval)
                        return a1:LoadAsset(a1_2)
                    end)

                    if success and err then
                        local AvatarBackground = err:FindFirstChild("AvatarBackground")
                        local ImageId = AvatarBackground and AvatarBackground:FindFirstChild("ImageId")
                        local Color = AvatarBackground and AvatarBackground:FindFirstChild("Color")

                        if AvatarBackground and ImageId and Color then
                            local Value = ImageId.Value
                            local Value_2 = Color.Value

                            err:Destroy()

                            return a1_3({imageId = Value, backgroundColor = Value_2})
                        end

                        err:Destroy()

                        return a2((("asset %* missing AvatarBackground/ImageId/Color"):format(a1_2)))
                    end

                    return a2((("loadAsset failed for asset %*: %*"):format(a1_2, (tostring(err)))))
                end)
            end)
        end
    end,
    default = function(a1) -- Line: 20; upvalues: Promise (val), InsertService (val); types: a1: number
        return Promise.new(function(a1_2, a2) -- Line: 21; upvalues: InsertService (upval), a1 (val)
            task.spawn(function() -- Line: 22; upvalues: InsertService (upval), a1 (upval), a2 (val), a1_2 (val)
                local success, err = pcall(function() -- Line: 23; upvalues: InsertService (upval), a1 (upval)
                    return InsertService:LoadAsset(a1)
                end)

                if success and err then
                    local AvatarBackground = err:FindFirstChild("AvatarBackground")
                    local ImageId = AvatarBackground and AvatarBackground:FindFirstChild("ImageId")
                    local Color = AvatarBackground and AvatarBackground:FindFirstChild("Color")

                    if AvatarBackground and ImageId and Color then
                        local Value = ImageId.Value
                        local Value_2 = Color.Value

                        err:Destroy()

                        return a1_2({imageId = Value, backgroundColor = Value_2})
                    end

                    err:Destroy()

                    return a2((("asset %* missing AvatarBackground/ImageId/Color"):format(a1)))
                end

                return a2((("loadAsset failed for asset %*: %*"):format(a1, (tostring(err)))))
            end)
        end)
    end,
}