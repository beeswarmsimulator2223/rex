-- Script path: game:GetService("CorePackages").Packages._Index.Thumbnailing.Thumbnailing.MakeupCameraUtility
-- Decompile time: 0.93 ms

local v1 = {}

local function makeCameraCFrame(a1, a2) -- Line: 7; types: a1: vector, a2: vector
    return CFrame.lookAt(a1, a1 + a2)
end

local u5 = CFrame.lookAt(Vector3.new(0, 0.09362129867076874, -15.755899429321289), (Vector3.new(0, 0.09362129867076874, -14.755899429321289)))
local u6 = {}
u6[76] = (CFrame.lookAt(Vector3.new(4.592892646789551, 0.3791741728782654, -7.37427282333374), (Vector3.new(4.046112537384033, 0.3595225214958191, -6.537227153778076))))
u6[77] = (CFrame.lookAt(Vector3.new(4.593966007232666, 0.2791934013366699, -7.375917911529541), (Vector3.new(4.047185897827148, 0.25954174995422363, -6.538872241973877))))
u6[88] = u5
u6[89] = (CFrame.lookAt(Vector3.new(0, -0.2991415858268738, -6.413480281829834), (Vector3.new(0, -0.2991415858268738, -5.413480281829834))))
u6[90] = (CFrame.lookAt(Vector3.new(0, 0.10852961242198944, -9.357427597045898), (Vector3.new(0, 0.10852961242198944, -8.357427597045898))))

function v1.SetupCamera(a1, a2, a3)
    -- Line: 26
    -- upvalues: u6 (val), u5 (val)
    -- types: a1: userdata, a2: userdata, a3: number?
    a1.CFrame = a2 * ((if not a3 then nil else u6[a3]) or u5)
    a1.Focus = a2
    a1.FieldOfView = 5
end

return v1