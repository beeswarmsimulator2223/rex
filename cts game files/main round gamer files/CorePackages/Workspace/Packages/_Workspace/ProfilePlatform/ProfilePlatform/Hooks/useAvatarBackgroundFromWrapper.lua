-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.ProfilePlatform.ProfilePlatform.Hooks.useAvatarBackgroundFromWrapper
-- Decompile time: 8.55 ms

local ProfilePlatform = script:FindFirstAncestor("ProfilePlatform")
local Parent = ProfilePlatform.Parent
local React = require(Parent.React)
local Enums = require(ProfilePlatform.Common.Enums)
local insertServiceLoadAsset = require(ProfilePlatform.Utils.insertServiceLoadAsset)
local useProfileJsonComponent = require(ProfilePlatform.Hooks.useProfileJsonComponent)

local function parseAssetId(a1) -- Line: 14; types: a1: table?
    if a1 == nil then
        return nil
    end

    local assetId = a1.assetId

    if type(assetId) == "number" and assetId > 0 then
        return assetId
    end

    if type(assetId) == "string" then
        local v1 = tonumber(assetId)

        if v1 and v1 > 0 then
            return v1
        end
    end

    return nil
end

local function findInnerImageId(a1) -- Line: 37
    local ImageId_2, Value_2

    if type(a1) == "table" then
        local ImageId = a1.ImageId

        if type(ImageId) == "table" then
            local Value = ImageId.Value

            if type(Value) == "number" and Value > 0 then
                return Value
            end
        end

        return nil
    end

    if typeof(a1) ~= "Instance" then
        return nil
    end

    for i, v in ipairs(a1:GetDescendants()) do
        ImageId_2 = v:FindFirstChild("ImageId")

        if ImageId_2 ~= nil then
            if not ImageId_2:IsA("IntValue") and not ImageId_2:IsA("NumberValue") then
                continue
            end

            Value_2 = ImageId_2.Value

            if type(Value_2) == "number" and Value_2 > 0 then
                return Value_2
            end
        end
    end

    return nil
end

return function()
    -- Line: 73
    -- upvalues: useProfileJsonComponent (val), Enums (val), React (val), insertServiceLoadAsset (val)
    -- upvalues: findInnerImageId (val)
    local u21
    local v1 = useProfileJsonComponent(Enums.Components.ProfileBackground)

    if v1 ~= nil then
        local v2
        local assetId = v1.assetId

        if type(assetId) ~= "number" then
            if type(assetId) ~= "string" then
                u21 = nil
            else
                v2 = tonumber(assetId)
                u21 = if not v2 then nil else if not (v2 > 0) then nil else v2
            end
        elseif assetId > 0 then
            u21 = assetId
        elseif type(assetId) ~= "string" then
            u21 = nil
        else
            v2 = tonumber(assetId)
            u21 = if not v2 then nil else if not (v2 > 0) then nil else v2
        end
    else
        u21 = nil
    end

    local v3, u26 = React.useState(nil)
    local v4 = {u21, u26}

    React.useEffect(
        function()
            -- Line: 81
            -- upvalues: u21 (val), u26 (val), insertServiceLoadAsset (upval), findInnerImageId (upval)
            if u21 == nil then
                u26(nil)
                return nil
            end

            local u5 = false
            task.spawn(function()
                -- Line: 88
                -- upvalues: insertServiceLoadAsset (upval), u21 (upval), u5 (ref), findInnerImageId (upval)
                -- upvalues: u26 (upval)
                local success, err = pcall(function()
                    -- Line: 89
                    -- upvalues: insertServiceLoadAsset (upval), u21 (upval)
                    return insertServiceLoadAsset(u21)
                end)

                if success and not u5 and err ~= nil then
                    local v1 = findInnerImageId(err)

                    if u5 then
                        return
                    end

                    if v1 == nil then
                        u26(nil)
                        return
                    end

                    u26("rbxassetid://" .. tostring(v1))
                end
            end)

            return function() -- Line: 109; upvalues: u5 (ref)
                u5 = true
            end
        end,
        v4
    )

    return v3
end