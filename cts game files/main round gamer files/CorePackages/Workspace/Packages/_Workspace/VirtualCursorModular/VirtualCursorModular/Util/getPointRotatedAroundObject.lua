-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.VirtualCursorModular.VirtualCursorModular.Util.getPointRotatedAroundObject
-- Decompile time: 2.18 ms

return function(a1, a2) -- Line: 2; types: a1: userdata, a2: userdata
    local v1 = a2.AbsolutePosition + a2.AbsoluteSize / 2
    return Vector2.new((math.cos((math.rad(a2.AbsoluteRotation)))) * (a1 - v1).Magnitude + v1.X, (math.sin((math.rad(a2.AbsoluteRotation)))) * (a1 - v1).Magnitude + v1.Y)
end