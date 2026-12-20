-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Captures.openCapturesGallery
-- Decompile time: 0.53 ms

return function(a1) -- Line: 10; types: a1: table
    local CapturesPage = a1.Instance.CapturesPage

    if not CapturesPage then
        return false
    end

    if not a1:GetVisibility() then
        a1:SetVisibility(true, false, CapturesPage)
    else
        a1:SwitchToPage(CapturesPage, true)
    end

    return true
end