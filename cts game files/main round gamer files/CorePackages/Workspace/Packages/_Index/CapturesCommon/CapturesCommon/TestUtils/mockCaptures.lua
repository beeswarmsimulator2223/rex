-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.CapturesCommon.CapturesCommon.TestUtils.mockCaptures
-- Decompile time: 1.58 ms

local Parent_2 = script.Parent.Parent
local Parent = Parent_2.Parent
local Dash = require(Parent.Dash)
local CaptureType = require(Parent_2.Enums.CaptureType)

require(Parent_2.Types)

local v1 = {
    contentId = "rbxasset://textures/AvatarEditorImages/AvatarEditor.png",
    filePath = "c://some/path/to/2231221_1818_1234598400000.png",
    type = CaptureType.Screenshot,
}
local v2 = {
    contentId = "rbxasset://textures/AvatarEditorImages/AvatarEditor_LightTheme.png",
    filePath = "c://some/path/to/2231221_14375697_1653030000000.png",
    type = CaptureType.Screenshot,
}
local v3 = {
    SourceUniverseId = 1,
    SourcePlaceId = 1,
    LocalId = "123",
    CaptureType = Enum.CaptureType.Screenshot,
    CaptureTime = DateTime.fromUnixTimestampMillis(1653030000000),
}
local v4 = {
    SourceUniverseId = 2,
    SourcePlaceId = 2,
    LocalId = "321",
    TimeLength = 10,
    CaptureType = Enum.CaptureType.Video,
    CaptureTime = DateTime.fromUnixTimestampMillis(1653030000000),
}
local u28 = {v1, v2}
local u31 = {v3, v4}

return function(a1, a2) -- Line: 52; upvalues: Dash (val), u31 (val), u28 (val); types: a1: number, a2: boolean?
    local v1, v2, v3
    local v4 = {}

    if a2 then
        for j = 1, a1 do
            table.insert(
                v4,
                (Dash.joinDeep(
                    u31[j % #u31 + 1],
                    {}
                ))
            )
        end

        return v4
    end

    for i = 1, a1 do
        v2 = Dash.joinDeep(
            u28[i % #u28 + 1],
            {}
        )
        v3 = string.sub(v2.contentId, 21)
        v1 = #u28
        v2.contentId = "rbxasset://textures/" .. (("/./"):rep((math.floor(i / v1)))) .. v3

        table.insert(v4, v2)
    end

    return v4
end