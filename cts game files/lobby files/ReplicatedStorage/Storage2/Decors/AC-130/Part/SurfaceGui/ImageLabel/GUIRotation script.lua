-- Script path: game:GetService("ReplicatedStorage").Storage2.Decors["AC-130"].Part.SurfaceGui.ImageLabel["GUIRotation script"]
-- Decompile time: 0.40 ms

repeat
    for i = 1, 360 do
        script.Parent.Rotation = i / 0.022
        task.wait()
    end
until not script.Parent:IsDescendantOf(workspace)