-- Script path: game:GetService("CorePackages").Packages._Index.UGCValidation.UGCValidation.util.createAnimationSchema
-- Decompile time: 1.40 ms

local Parent_2 = script.Parent.Parent
local Constants = require(Parent_2.Constants)

local function createAnimationEntry(a1, a2) -- Line: 4; types: a1: boolean?, a2: boolean?
    local v1 = {ClassName = "Animation"}

    if a1 then
        v1._optional = true
    end

    if a2 then
        v1._children = {{Name = "Weight", ClassName = "NumberValue", _optional = true}}
    end

    return v1
end

local function createStringValueWithAnimations(a1, a2, a3)
    -- Line: 23
    -- upvalues: createAnimationEntry (val)
    -- types: a1: string, a2: number, a3: boolean?
    local v1 = {}
    table.insert(v1, (createAnimationEntry(false, a3)))

    if a2 > 1 then
        table.insert(v1, (createAnimationEntry(true, a3)))
    end

    return {ClassName = "StringValue", Name = a1, _children = v1}
end

return function(a1) -- Line: 42; upvalues: Constants (val), createStringValueWithAnimations (val)
    local v1 = Constants.ANIMATION_ASSET_INFO[a1]
    assert(v1, (("No ANIMATION_ASSET_INFO for %*"):format(a1)))

    local v2 = {}

    if a1 ~= Enum.AssetType.IdleAnimation then
        local v3

        for i, j in v1.stringValueNames do
            v3 = {}
            table.insert(
                v3,
                {ClassName = "Animation"}
            )

            table.insert(
                v2,
                {ClassName = "StringValue", Name = j, _children = v3}
            )
        end
    else
        table.insert(v2, (createStringValueWithAnimations("idle", 2, true)))
    end

    return {Name = "R15Anim", ClassName = "Folder", _children = v2}
end