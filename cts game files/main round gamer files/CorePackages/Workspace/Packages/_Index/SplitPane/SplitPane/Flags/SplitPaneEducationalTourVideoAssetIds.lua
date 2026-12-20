-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.SplitPane.SplitPane.Flags.SplitPaneEducationalTourVideoAssetIds
-- Decompile time: 20.93 ms

local function toVideoAssetId(a1, a2) -- Line: 3; types: a1: string, a2: string
    local v1 = string.match(a1, "^%s*(%d+)%s*$")
        or string.match(a1, "^%s*rbxassetid://(%d+)%s*$") or a2
    return "rbxassetid://" .. v1
end

local v1 = {}
local v2 = game:DefineFastString("SplitPaneTourStep1VideoAssetId", "106704716489493")
local v3 = string.match(v2, "^%s*(%d+)%s*$")
    or string.match(v2, "^%s*rbxassetid://(%d+)%s*$") or "106704716489493"
v1.step1Video = "rbxassetid://" .. v3
v2 = game:DefineFastString("SplitPaneTourStep1GamepadVideoAssetId", "99301012574407")
v3 = string.match(v2, "^%s*(%d+)%s*$")
    or string.match(v2, "^%s*rbxassetid://(%d+)%s*$") or "99301012574407"
v1.step1GamepadVideo = "rbxassetid://" .. v3
v2 = game:DefineFastString("SplitPaneTourStep1CollapsedVideoAssetId", "123698805466599")
v3 = string.match(v2, "^%s*(%d+)%s*$")
    or string.match(v2, "^%s*rbxassetid://(%d+)%s*$") or "123698805466599"
v1.step1CollapsedVideo = "rbxassetid://" .. v3
v2 = game:DefineFastString("SplitPaneTourStep1CollapsedGamepadVideoAssetId", "133523533509006")
v3 = string.match(v2, "^%s*(%d+)%s*$")
    or string.match(v2, "^%s*rbxassetid://(%d+)%s*$") or "133523533509006"
v1.step1CollapsedGamepadVideo = "rbxassetid://" .. v3
v2 = game:DefineFastString("SplitPaneTourStep2VideoAssetId", "91347423607736")
v3 = string.match(v2, "^%s*(%d+)%s*$")
    or string.match(v2, "^%s*rbxassetid://(%d+)%s*$") or "91347423607736"
v1.step2Video = "rbxassetid://" .. v3
v2 = game:DefineFastString("SplitPaneTourStep2GamepadVideoAssetId", "77203588287751")
v3 = string.match(v2, "^%s*(%d+)%s*$")
    or string.match(v2, "^%s*rbxassetid://(%d+)%s*$") or "77203588287751"
v1.step2GamepadVideo = "rbxassetid://" .. v3
v2 = game:DefineFastString("SplitPaneTourStep3VideoAssetId", "74337454749050")
v3 = string.match(v2, "^%s*(%d+)%s*$")
    or string.match(v2, "^%s*rbxassetid://(%d+)%s*$") or "74337454749050"
v1.step3Video = "rbxassetid://" .. v3
v2 = game:DefineFastString("SplitPaneTourStep3GamepadVideoAssetId", "139222920221400")
v3 = string.match(v2, "^%s*(%d+)%s*$")
    or string.match(v2, "^%s*rbxassetid://(%d+)%s*$") or "139222920221400"
v1.step3GamepadVideo = "rbxassetid://" .. v3

return v1