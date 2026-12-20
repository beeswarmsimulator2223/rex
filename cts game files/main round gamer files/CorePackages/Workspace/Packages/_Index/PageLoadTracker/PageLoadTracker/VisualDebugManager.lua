-- Script path: game:GetService("CorePackages").Workspace.Packages._Index.PageLoadTracker.PageLoadTracker.VisualDebugManager
-- Decompile time: 4.30 ms

local TweenService = game:GetService("TweenService")
local PageLoadConfig = require(script.Parent.PageLoadConfig)
local u10 = {}
u10.__index = u10

local function getRandomHighlightColor() -- Line: 8
    return Color3.new(math.random() * 0.6 + 0.4, math.random() * 0.6 + 0.4, math.random() * 0.6 + 0.4)
end

function u10.new() -- Line: 15; upvalues: u10 (val)
    local v1 = {originalProperties = {}}
    setmetatable(v1, u10)

    return v1
end

function u10.highlightComponent(a1, a2)
    -- Line: 30
    -- upvalues: PageLoadConfig (val), getRandomHighlightColor (val), TweenService (val)
    -- types: a1: table, a2: userdata
    if a1.originalProperties[a2]
        or a2.BackgroundColor3 == PageLoadConfig.VISUAL_DEBUG.HIGHLIGHT_COLOR then
        return
    end

    local BackgroundColor3 = a2.BackgroundColor3
    local BackgroundTransparency = a2.BackgroundTransparency
    local BorderColor3 = a2.BorderColor3
    local BorderSizePixel = a2.BorderSizePixel
    a1.originalProperties[a2] = {
        backgroundColor = BackgroundColor3,
        backgroundTransparency = BackgroundTransparency,
        borderColor = BorderColor3,
        borderSize = BorderSizePixel,
    }
    local HIGHLIGHT_COLOR = PageLoadConfig.VISUAL_DEBUG.HIGHLIGHT_COLOR or getRandomHighlightColor()
    a2.BackgroundColor3 = HIGHLIGHT_COLOR

    if not (BackgroundTransparency >= 0.95) then
        a2.BackgroundTransparency = math.max(0.3, BackgroundTransparency - PageLoadConfig.VISUAL_DEBUG.TRANSPARENCY_REDUCTION)
    else
        a2.BackgroundTransparency = 0.5
    end

    a2.BorderColor3 = PageLoadConfig.VISUAL_DEBUG.BORDER_COLOR
    a2.BorderSizePixel = math.max(PageLoadConfig.VISUAL_DEBUG.MIN_BORDER_SIZE, BorderSizePixel)

    task.delay(
        PageLoadConfig.VISUAL_DEBUG.HIGHLIGHT_DURATION,
        function() -- Line: 61; upvalues: a2 (val), a1 (val), PageLoadConfig (upval), TweenService (upval)
            if a2.Parent and a1.originalProperties[a2] then
                local v1 = a1.originalProperties[a2]
                local v2 = TweenInfo.new(PageLoadConfig.VISUAL_DEBUG.FADE_DURATION, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                local v3 = TweenService:Create(
                    a2,
                    v2,
                    {
                        BackgroundColor3 = PageLoadConfig.VISUAL_DEBUG.END_COLOR,
                        BackgroundTransparency = v1.backgroundTransparency * 0.9,
                        BorderSizePixel = v1.borderSize,
                    }
                )

                v3.Completed:Connect(function() -- Line: 76; upvalues: a1 (upval), a2 (upval)
                    a1.originalProperties[a2] = nil
                end)

                v3:Play()
            end
        end
    )
end

function u10:clearAllHighlights() -- Line: 85
    for i, j in self.originalProperties do
        if i.Parent then
            i.BackgroundColor3 = j.backgroundColor
            i.BackgroundTransparency = j.backgroundTransparency
            i.BorderColor3 = j.borderColor
            i.BorderSizePixel = j.borderSize
        end
    end

    self.originalProperties = {}
end

function u10.destroy(a1) -- Line: 97
    a1:clearAllHighlights()
end

return u10