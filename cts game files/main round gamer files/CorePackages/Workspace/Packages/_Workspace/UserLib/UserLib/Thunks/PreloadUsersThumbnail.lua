-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.UserLib.UserLib.Thunks.PreloadUsersThumbnail
-- Decompile time: 19.22 ms

local UserLib = script:FindFirstAncestor("UserLib")
local Parent = UserLib.Parent
local Cryo = require(Parent.Cryo)
local PromiseUtilities = require(Parent.AppCommonLib).Utils.PromiseUtilities

require(UserLib.Utils)

local Promise = require(Parent.Promise)
local Constants = require(UserLib.Utils.Constants)
local getRbxthumbWithTypeSizeAndOptions = require(UserLib.Utils).getRbxthumbWithTypeSizeAndOptions

local function subdivideEntries(a1, a2) -- Line: 33; upvalues: Cryo (val)
    local v1 = {}
    local v2 = #a1

    for i = 1, v2, a2 do
        table.insert(v1, (Cryo.List.getRange(a1, i, i + a2 - 1)))
    end

    return v1
end

local function makePreloadAsyncPromise(a1, a2, a3)
    -- Line: 42
    -- upvalues: Promise (val), Constants (val), getRbxthumbWithTypeSizeAndOptions (val)
    -- types: a1: table, a2: table
    return (Promise.new(function(a1_2, a2_2)
        -- Line: 47
        -- upvalues: a1 (val), a2 (val), Constants (upval), getRbxthumbWithTypeSizeAndOptions (upval), a3 (val)
        local thumbnailType, v1, v2, v3, v4, v5, v6
        local v7 = {}
        local v8 = {}
        local v9 = nil
        local v10 = nil

        for i, j in a1, v9, v10 do
            v8[j] = {}
            v1 = nil
            v2 = nil

            for k, n in a2, v1, v2 do
                v3 = v8[j]
                thumbnailType = n.thumbnailType
                v5 = v8[j][n.thumbnailType] or {}
                v3[thumbnailType] = v5
                v3 = Constants.RbxThumbnailSizeToNumberSize[n.thumbnailSize]
                v4 = Constants.RbxAvatarThumbnailTypeFromEnumToRbxthumbType[n.thumbnailType]
                v5 = getRbxthumbWithTypeSizeAndOptions(j, v4, v3)
                v6 = v8[j][n.thumbnailType]
                v6[n.thumbnailSize] = v5

                table.insert(v7, v5)
            end
        end

        ;(a3 or game:GetService("ContentProvider")):PreloadAsync(v7)
        a1_2()
    end))
end

return function(a1, a2, a3)
    -- Line: 80
    -- upvalues: subdivideEntries (val), Promise (val), Constants (val), getRbxthumbWithTypeSizeAndOptions (val)
    -- upvalues: PromiseUtilities (val)
    -- types: a1: table, a2: table
    return function(a1_2)
        -- Line: 81
        -- upvalues: subdivideEntries (upval), a1 (val), a2 (val), a3 (val), Promise (upval), Constants (upval)
        -- upvalues: getRbxthumbWithTypeSizeAndOptions (upval), PromiseUtilities (upval)
        local v1 = {}

        for k, v in pairs((subdivideEntries(a1, 100))) do
            local u23 = a2
            local u24 = a3

            table.insert(
                v1,
                (Promise.new(function(a1, a2)
                    -- Line: 47
                    -- upvalues: v (val), u23 (val), Constants (upval), getRbxthumbWithTypeSizeAndOptions (upval)
                    -- upvalues: u24 (val)
                    local thumbnailType, v1, v2, v3, v4, v5, v6
                    local v7 = {}
                    local v8 = {}
                    local v9 = nil
                    local v10 = nil

                    for i, j in v, v9, v10 do
                        v8[j] = {}
                        v1 = nil
                        v2 = nil

                        for k, n in u23, v1, v2 do
                            v3 = v8[j]
                            thumbnailType = n.thumbnailType
                            v5 = v8[j][n.thumbnailType] or {}
                            v3[thumbnailType] = v5
                            v3 = Constants.RbxThumbnailSizeToNumberSize[n.thumbnailSize]
                            v4 = Constants.RbxAvatarThumbnailTypeFromEnumToRbxthumbType[n.thumbnailType]
                            v5 = getRbxthumbWithTypeSizeAndOptions(j, v4, v3)
                            v6 = v8[j][n.thumbnailType]
                            v6[n.thumbnailSize] = v5

                            table.insert(v7, v5)
                        end
                    end

                    ;(u24 or game:GetService("ContentProvider")):PreloadAsync(v7)
                    a1()
                end))
            )
        end

        return PromiseUtilities.Batch(v1)
    end
end