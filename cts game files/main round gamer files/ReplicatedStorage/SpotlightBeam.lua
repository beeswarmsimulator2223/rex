-- Script path: game:GetService("ReplicatedStorage").SpotlightBeam
-- Decompile time: 8.66 ms

local v1 = {}
local u1 = {
    Length = 40,
    Direction = Vector3.new(0, -1, 0),
    HazeWidth0 = 26,
    HazeWidth1 = 26,
    HazeAlpha = 0.55,
    CoreWidth0 = 18,
    CoreWidth1 = 18,
    CoreAlpha = 0.15,
    FadeTail = true,
    AddSpotLight = true,
    Brightness = 3,
    LightRange = 45,
    SpotAngle = 45,
}
u1.Color = Color3.fromRGB(255, 244, 214)

local function makeTransparency(a1, a2) -- Line: 29; types: a1: number, a2: boolean
    if not a2 then
        return NumberSequence.new(a1)
    end

    return NumberSequence.new({
        NumberSequenceKeypoint.new(0, a1),
        NumberSequenceKeypoint.new(0.55, (math.clamp(a1 + (1 - a1) * 0.35, 0, 1))),
        (NumberSequenceKeypoint.new(1, 1)),
    })
end

local function configureBeam(a1, a2, a3) -- Line: 40; types: a1: userdata, a2: string, a3: userdata
    a1.Texture = a2
    a1.TextureMode = Enum.TextureMode.Stretch
    a1.TextureSpeed = 0
    a1.TextureLength = 1
    a1.Color = ColorSequence.new(a3)
    a1.LightEmission = 1
    a1.LightInfluence = 0
    a1.FaceCamera = true
    a1.Segments = 1
    a1.CurveSize0 = 0
    a1.CurveSize1 = 0
    a1.Enabled = true
end

function v1.create(a1, a2) -- Line: 55; upvalues: u1 (val), makeTransparency (val); types: a1: userdata, a2: table?
    local v1 = table.clone(u1)
    local _pairs = pairs

    for k, v in _pairs(
        a2 or {}
    ) do
        v1[k] = v
    end

    local Unit = v1.Direction.Unit
    local Attachment = Instance.new("Attachment")
    Attachment.Name = "BeamStart"
    Attachment.Position = Vector3.new(0, 0, 0)
    Attachment.Parent = a1
    local Attachment_2 = Instance.new("Attachment")
    Attachment_2.Name = "BeamEnd"
    Attachment_2.Position = Unit * v1.Length
    Attachment_2.Parent = a1
    local Beam = Instance.new("Beam")
    Beam.Name = "BeamHaze"
    Beam.Attachment0 = Attachment
    Beam.Attachment1 = Attachment_2
    Beam.Width0 = v1.HazeWidth0
    Beam.Width1 = v1.HazeWidth1
    Beam.ZOffset = 0
    local Color = v1.Color
    Beam.Texture = "rbxassetid://110933270760954"
    Beam.TextureMode = Enum.TextureMode.Stretch
    Beam.TextureSpeed = 0
    Beam.TextureLength = 1
    Beam.Color = ColorSequence.new(Color)
    Beam.LightEmission = 1
    Beam.LightInfluence = 0
    Beam.FaceCamera = true
    Beam.Segments = 1
    Beam.CurveSize0 = 0
    Beam.CurveSize1 = 0
    Beam.Enabled = true
    Beam.Transparency = makeTransparency(v1.HazeAlpha, v1.FadeTail)
    Beam.Parent = a1
    local Beam_2 = Instance.new("Beam")
    Beam_2.Name = "BeamCore"
    Beam_2.Attachment0 = Attachment
    Beam_2.Attachment1 = Attachment_2
    Beam_2.Width0 = v1.CoreWidth0
    Beam_2.Width1 = v1.CoreWidth1
    Beam_2.ZOffset = 0.01
    local Color_2 = v1.Color
    Beam_2.Texture = "rbxassetid://79843534770838"
    Beam_2.TextureMode = Enum.TextureMode.Stretch
    Beam_2.TextureSpeed = 0
    Beam_2.TextureLength = 1
    Beam_2.Color = ColorSequence.new(Color_2)
    Beam_2.LightEmission = 1
    Beam_2.LightInfluence = 0
    Beam_2.FaceCamera = true
    Beam_2.Segments = 1
    Beam_2.CurveSize0 = 0
    Beam_2.CurveSize1 = 0
    Beam_2.Enabled = true
    Beam_2.Transparency = makeTransparency(v1.CoreAlpha, v1.FadeTail)
    Beam_2.Parent = a1
    local u92 = nil

    if v1.AddSpotLight then
        u92 = Instance.new("SpotLight")
        u92.Name = "BeamLight"
        u92.Color = v1.Color
        u92.Brightness = v1.Brightness
        u92.Range = v1.LightRange
        u92.Angle = v1.SpotAngle
        u92.Face = Enum.NormalId.Bottom
        u92.Shadows = true
        u92.Parent = a1
    end

    return {
        Start = Attachment,
        End = Attachment_2,
        Haze = Beam,
        Core = Beam_2,
        Light = u92,
        SetColor = function(a1, a2) -- Line: 115; upvalues: Beam (val), Beam_2 (val), u92 (ref); types: a2: userdata
            Beam.Color = ColorSequence.new(a2)
            Beam_2.Color = ColorSequence.new(a2)

            if u92 then
                u92.Color = a2
            end
        end,
        SetEnabled = function(a1, a2) -- Line: 121; upvalues: Beam (val), Beam_2 (val), u92 (ref); types: a2: boolean
            Beam.Enabled = a2
            Beam_2.Enabled = a2

            if u92 then
                u92.Enabled = a2
            end
        end,
        SetLength = function(a1, a2) -- Line: 127; upvalues: Attachment_2 (val), Unit (val); types: a2: number
            Attachment_2.Position = Unit * a2
        end,
        Destroy = function() -- Line: 131; upvalues: Beam (val), Beam_2 (val), u92 (ref), Attachment (val), Attachment_2 (val)
            Beam:Destroy()
            Beam_2:Destroy()

            if u92 then
                u92:Destroy()
            end

            Attachment:Destroy()
            Attachment_2:Destroy()
        end,
    }
end

function v1.addFloorPool(a1, a2, a3) -- Line: 141; types: a1: userdata, a2: number?, a3: userdata?
    local Decal = Instance.new("Decal")
    Decal.Name = "LightPool"
    Decal.Texture = "rbxassetid://94867450817512"
    Decal.Face = Enum.NormalId.Top
    Decal.Color3 = a3 or Color3.fromRGB(255, 244, 214)
    Decal.Transparency = 0.35
    Decal.Parent = a1

    return Decal
end

return v1