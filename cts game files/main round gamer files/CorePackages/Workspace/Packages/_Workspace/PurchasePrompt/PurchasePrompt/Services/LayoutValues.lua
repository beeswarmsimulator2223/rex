-- Script path: game:GetService("CorePackages").Workspace.Packages._Workspace.PurchasePrompt.PurchasePrompt.Services.LayoutValues
-- Decompile time: 11.71 ms

local Parent = script.Parent.Parent
local createSignal = require(Parent.Misc.createSignal)
local strict = require(Parent.strict)

local function makeImageData(a1, a2) -- Line: 7
    return {Path = "rbxasset://textures/" .. a1, SliceCenter = a2}
end

local u11 = {}

function u11.__tostring() -- Line: 15
    return "Service(LayoutValues)"
end

function u11.new(a1) -- Line: 19; upvalues: u11 (val), createSignal (val)
    local v1 = {}
    local v2 = {__index = u11}

    setmetatable(v1, v2)

    v1.signal = createSignal()
    v1.layout = v1:generate(a1)

    return v1
end

function u11.update(a1, a2) -- Line: 31
    a1.layout = a1:generate(a2)
    a1.signal:fire(a1.layout)
end

function u11.generate(a1, a2) -- Line: 36; upvalues: strict (val)
    local v1
    local v2 = 44 * (if not a2 then 1 else 3)
    local v3 = 30 * v1
    local v4 = 6 * v1
    local v5 = 16 * v1
    local v6 = 18 * v1
    local v7 = 210 * v1
    local v8 = 106 * v1
    local v9 = 96 * v1
    local v10 = 20 * v1
    local v11 = 25 * v1
    local v12 = 2 * v1
    local v13 = 64 * v1
    local v14 = 64 * v1
    local v15 = 3 * v1
    local v16 = 2 * v1
    local v17 = v13 + 2 * v12
    local v18 = v14 + 2 * v12
    local v19 = v17 + 2 * v11
    local v20 = v18 + 2 * v11
    local v21 = {
        AdditionalDetailsLabel = UDim2.new(1, 0, 0, v3),
        ItemPreview = UDim2.new(0, v13, 0, v14),
        ItemPreviewWhiteFrame = UDim2.new(0, v17, 0, v18),
        ItemPreviewContainerFrame = UDim2.new(0, v19, 0, v20),
        HorizontalPadding = v11,
        ProductDescription = UDim2.new(0, v7, 0, v8),
        ProductDescriptionPaddingTop = v6,
        RobuxIconContainerFrame = UDim2.new(0, v5 + v4, 0, v5 + 2 * v4),
        RobuxIcon = UDim2.new(0, v5, 0, v5),
    }
    v21.PriceTextLabel = UDim2.new(0, v7 - (v5 + v4), 0, v5)
    v21.PurchasingAnimation = UDim2.new(0, v9, 0, v10)
    v21.ButtonIconPadding = v15
    v21.ButtonIconYOffset = v16
    v21.ButtonHeight = v2
    v21.Dialog = UDim2.new(0, v19 + v7, 0, math.max(v20, v8) + v3 + v2)
    local v22 = {
        Default = 18 * v1,
        ProductDescription = 18 * v1,
        Button = 24 * v1,
        AdditionalDetails = 14 * v1,
        Purchasing = 36 * v1,
    }
    local v23 = {PriceLabel = Color3.new(1, 1, 1)}
    local v24 = {
        PromptBackground = a2
            and {
                Path = "rbxasset://textures/ui/PurchasePrompt/PurchasePromptBG@2x.png",
                SliceCenter = Rect.new(17, 17, 19, 19),
            }
            or {
                Path = "rbxasset://textures/ui/PurchasePrompt/PurchasePromptBG.png",
                SliceCenter = Rect.new(8, 9, 10, 10),
            },
    }
    v24.InProgressBackground = a2
        and {
            Path = "rbxasset://textures/ui/PurchasePrompt/LoadingBG@2x.png",
            SliceCenter = Rect.new(17, 17, 19, 19),
        }
        or {
            Path = "rbxasset://textures/ui/PurchasePrompt/LoadingBG.png",
            SliceCenter = Rect.new(9, 9, 11, 11),
        }
    v24.ButtonUpLeft = a2
        and {
            Path = "rbxasset://textures/ui/PurchasePrompt/LeftButton@2x.png",
            SliceCenter = Rect.new(18, 5, 20, 7),
        }
        or {
            Path = "rbxasset://textures/ui/PurchasePrompt/LeftButton.png",
            SliceCenter = Rect.new(8, 3, 10, 4),
        }
    v24.ButtonDownLeft = a2
        and {
            Path = "rbxasset://textures/ui/PurchasePrompt/LeftButtonDown@2x.png",
            SliceCenter = Rect.new(18, 5, 20, 7),
        }
        or {
            Path = "rbxasset://textures/ui/PurchasePrompt/LeftButtonDown.png",
            SliceCenter = Rect.new(8, 3, 10, 4),
        }
    v24.ButtonUpRight = a2
        and {
            Path = "rbxasset://textures/ui/PurchasePrompt/RightButton@2x.png",
            SliceCenter = Rect.new(3, 5, 5, 7),
        }
        or {
            Path = "rbxasset://textures/ui/PurchasePrompt/RightButton.png",
            SliceCenter = Rect.new(2, 3, 3, 4),
        }
    v24.ButtonDownRight = a2
        and {
            Path = "rbxasset://textures/ui/PurchasePrompt/RightButtonDown@2x.png",
            SliceCenter = Rect.new(3, 5, 5, 7),
        }
        or {
            Path = "rbxasset://textures/ui/PurchasePrompt/RightButtonDown.png",
            SliceCenter = Rect.new(2, 3, 3, 4),
        }
    v24.ButtonUp = a2
        and {
            Path = "rbxasset://textures/ui/PurchasePrompt/SingleButton@2x.png",
            SliceCenter = Rect.new(18, 5, 20, 7),
        }
        or {
            Path = "rbxasset://textures/ui/PurchasePrompt/SingleButton.png",
            SliceCenter = Rect.new(8, 3, 10, 4),
        }
    v24.ButtonDown = a2
        and {
            Path = "rbxasset://textures/ui/PurchasePrompt/SingleButtonDown@2x.png",
            SliceCenter = Rect.new(18, 5, 20, 7),
        }
        or {
            Path = "rbxasset://textures/ui/PurchasePrompt/SingleButtonDown.png",
            SliceCenter = Rect.new(8, 3, 10, 4),
        }
    v24.PremiumIcon = {Path = "rbxasset://textures/ui/PurchasePrompt/Premium.png"}
    v24.RobuxIcon = a2 and {Path = "rbxasset://textures/ui/common/robux_small@2x.png"}
        or {Path = "rbxasset://textures/ui/common/robux_small.png"}
    v24.ErrorIcon = a2 and {Path = "rbxasset://textures/ui/ErrorIcon.png"}
        or {Path = "rbxasset://textures/ui/ErrorIcon.png"}
    v24.ButtonA = a2 and {Path = "rbxasset://textures/ui/Settings/Help/AButtonDark@2x.png"}
        or {Path = "rbxasset://textures/ui/Settings/Help/AButtonDark.png"}
    v24.ButtonB = a2 and {Path = "rbxasset://textures/ui/Settings/Help/BButtonDark@2x.png"}
        or {Path = "rbxasset://textures/ui/Settings/Help/BButtonDark.png"}

    return (strict(
        {
            Size = strict(v21, "LayoutValues.Size"),
            TextSize = strict(v22, "LayoutValues.TextSize"),
            TextColor = strict(v23, "LayoutValues.TextColor"),
            Image = strict(v24, "LayoutValues.Image"),
        },
        "LayoutValues"
    ))
end

return u11