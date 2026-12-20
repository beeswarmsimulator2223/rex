-- Script path: game:GetService("CorePackages").Packages._Index.MomentScenes.MomentScenes.Builders.Snapshot3D.restoreFaceExpressions
-- Decompile time: 1.89 ms

local faceExpressionAttributes = require(script.Parent.faceExpressionAttributes)
local PREFIX = faceExpressionAttributes.PREFIX
local PROPERTIES = faceExpressionAttributes.PROPERTIES

local function restoreFaceControls(a1) -- Line: 27; upvalues: PROPERTIES (val), PREFIX (val); types: a1: userdata
    local Attribute

    for i, j in PROPERTIES do
        Attribute = a1:GetAttribute(PREFIX .. j)

        if typeof(Attribute) == "number"
            and Attribute == Attribute
            and math.abs(Attribute) ~= (1 / 0) then
            local u28 = math.clamp(Attribute, 0, 1)
            pcall(function() -- Line: 36; upvalues: a1 (val), j (val), u28 (val)
                a1[j] = u28
            end)
        end
    end
end

return function(a1) -- Line: 43; upvalues: restoreFaceControls (val); types: a1: userdata
    for i, j in a1:GetDescendants() do
        if j:IsA("FaceControls") then
            restoreFaceControls(j)
        end
    end
end