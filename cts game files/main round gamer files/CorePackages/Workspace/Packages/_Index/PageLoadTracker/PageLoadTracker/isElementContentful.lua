-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageLoadTracker.PageLoadTracker.isElementContentful
-- Decompile time: 0.82 ms

local u0 = {
    ImageLabel = true,
    ImageButton = true,
    TextLabel = true,
    TextBox = true,
    TextButton = true,
    VideoFrame = true,
    ViewportFrame = true,
}

function isElementContentful(a1) -- Line: 11; upvalues: u0 (val); types: a1: userdata
    if a1.Visible and a1.BackgroundTransparency ~= 1 then
        return u0[a1.ClassName]
    end

    return false
end

return isElementContentful