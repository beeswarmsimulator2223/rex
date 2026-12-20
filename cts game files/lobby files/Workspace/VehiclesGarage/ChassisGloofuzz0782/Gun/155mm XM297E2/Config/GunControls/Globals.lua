-- Script path: game:GetService("Workspace").VehiclesGarage.ChassisGloofuzz0782.Gun["155mm XM297E2"].Config.GunControls.Globals
-- Decompile time: 0.68 ms

return function(a1) -- Line: 1
    shared.GunCaliber = a1.gunCaliber
    shared.RecoilLength = script.Parent.Parent.RecoilLength.Value
    shared.GunWeight = script.Parent.Parent.GunWeight.Value
    shared.Accuracy = script.Parent.Parent.Accuracy.Value
    shared.zoomInCheck = Instance.new("BoolValue")
    shared.gunModel = script.Parent.Parent.Parent

    if not a1.recoilMount then
        shared.gunBrick = a1.gunBrick
    else
        shared.gunBrick = a1.recoilMount
    end

    shared.gunMount = script.Parent.Parent.Parent.Fixed.GunMount
    shared.overMap = false
    shared.clips = {}
    shared.randomRot = 1
end