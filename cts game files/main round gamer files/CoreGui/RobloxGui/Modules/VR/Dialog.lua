-- Script path: game:GetService("CoreGui").RobloxGui.Modules.VR.Dialog
-- Decompile time: 8.81 ms

game:GetService("CoreGui"):WaitForChild("RobloxGui")

local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local CorePackages = game:GetService("CorePackages")
local Create = (require(CorePackages.Workspace.Packages.AppCommonLib)).Create
local Panel3D = require(CorePackages.Workspace.Packages.VrCommon).Panel3D

Color3.new(0.2, 0.2, 0.2)

local Size36 = Enum.FontSize.Size36
Color3.new(1, 1, 1)

local u57 = (CFrame.new(0, 0, -7)) * CFrame.Angles(0, 3.141592653589793, 0)
Create("ImageLabel")({Name = "EmptySelectionImage", Image = "", BackgroundTransparency = 1, ImageTransparency = 1})

local Dialog = Panel3D.Get("Dialog")
Dialog:SetType(Panel3D.Type.Fixed)

Dialog.localCF = u57
Dialog:SetCanFade(true)

local u75 = 0
local u76 = {}
local u77 = false
local u78 = 0

local function positionDialogPanel(a1)
    -- Line: 46
    -- upvalues: u75 (ref), UserInputService (val), Dialog (val), u57 (val)
    u75 = a1
    Dialog.localCF = (CFrame.new((UserInputService:GetUserCFrame(Enum.UserCFrame.Head)).p))
        * CFrame.Angles(0, a1, 0)
        * u57
end

function Dialog.CalculateTransparency(a1)
    -- Line: 53
    -- upvalues: UserInputService (val), u78 (ref), u75 (ref), u77 (ref)
    local UserCFrame = UserInputService:GetUserCFrame(Enum.UserCFrame.Head)
    local v1 = UserCFrame.lookVector * Vector3.new(1, 0, 1)
    local v2 = math.asin(UserCFrame.lookVector.Y)
    local v3 = Vector3.new(math.cos(u78 + u75 + 1.5707963267948966), 0, -(math.sin(u78 + u75 + 1.5707963267948966)))

    if 0.767944870877505 < (math.abs(v2)) then
        u77 = true
    end

    return (math.min(math.max(0, ((math.acos((v1:Dot(v3)))) - 0.6544984694978736) / 0.11344640137963136), 1))
end

local function updatePanelPosition()
    -- Line: 69
    -- upvalues: UserInputService (val), u78 (ref), u77 (ref), u75 (ref), Dialog (val), u57 (val)
    local v1 = UserInputService:GetUserCFrame(Enum.UserCFrame.Head).lookVector
        * Vector3.new(1, 0, 1)
    local v2 = (math.atan2(-v1.Z, v1.X) - 1.5707963267948966) % 6.283185307179586
    local v3 = u78 + math.floor(v2 / 1.5707963267948966 + 0.5) * 1.5707963267948966

    if u77 then
        u77 = false
        u78 = v2
    end

    u75 = v3
    Dialog.localCF = (CFrame.new((UserInputService:GetUserCFrame(Enum.UserCFrame.Head)).p))
        * CFrame.Angles(0, v3, 0)
        * u57
end

function dialogPanelRenderUpdate()
    -- Line: 84
    -- upvalues: Dialog (val), u77 (ref), updatePanelPosition (val), u76 (ref)
    local v1

    if Dialog.transparency == 1 or u77 then
        updatePanelPosition()
    end

    local v2 = 1 - Dialog.transparency

    for k, v in pairs(u76) do
        v1 = 1 - v * v2

        if k:IsA("TextLabel") or k:IsA("TextButton") then
            k.TextTransparency = v1
        elseif k:IsA("ImageLabel") or k:IsA("ImageButton") then
            k.ImageTransparency = v1
        elseif k:IsA("Frame") then
            k.BackgroundTransparency = v1
        end
    end
end

local u83 = {}
local u84 = nil
local u85 = nil

local function updatePanel()
    -- Line: 107
    -- upvalues: u83 (val), u85 (ref), Dialog (val), u76 (ref), u84 (ref), u77 (ref), updatePanelPosition (val)
    local v1 = u83[1]

    if u85 and u85.content then
        u85.content.Parent = nil
    end

    if v1 and v1.content then
        local search
        v1.content.Parent = Dialog:GetGUI()
        u85 = v1
        local AbsoluteSize = v1.content.AbsoluteSize

        Dialog:ResizePixels(AbsoluteSize.X, AbsoluteSize.Y, 100)

        u77 = true
        updatePanelPosition()
        Dialog:SetVisible(true)

        u76 = {}

        function search(a1) -- Line: 131; upvalues: u76 (upval), search (val)
            if a1:IsA("ImageLabel") or a1:IsA("ImageButton") then
                u76[a1] = 1 - a1.ImageTransparency
            elseif a1:IsA("TextLabel") or a1:IsA("TextButton") then
                u76[a1] = 1 - a1.TextTransparency
            elseif a1:IsA("Frame") then
                u76[a1] = 1 - a1.BackgroundTransparency
            end

            for k, v in pairs(a1:GetChildren()) do
                search(v)
            end
        end

        search(Dialog:GetGUI())

        if u84 then
            u84:disconnect()

            u84 = nil
        end

        u84 = (Dialog:GetGUI()).DescendantAdded:connect(function(a1) -- Line: 148; upvalues: search (val)
            search(a1)
        end)

        return
    end

    Dialog:SetVisible(false)

    u76 = {}

    if not u84 then
        return
    end

    u84:disconnect()

    u84 = nil
end

local u87 = {}
u87.__index = u87

function u87.new(a1) -- Line: 160; upvalues: u87 (val)
    local v1 = setmetatable(
        {},
        u87
    )
    v1.content = a1

    return v1
end

function u87.SetContent(a1, a2) -- Line: 166
    if not a2 and a1.content then
        a1.content.Parent = nil
    end

    a1.content = a2
end

local u90 = false

function u87.Show(a1, a2) -- Line: 174; upvalues: u90 (ref), RunService (val), u83 (val), updatePanel (val)
    if not u90 then
        u90 = true
        RunService:BindToRenderStep("DialogPanel", Enum.RenderPriority.First.Value, dialogPanelRenderUpdate)
    end

    if not a2 then
        table.insert(u83, a1)
    else
        table.insert(u83, 1, a1)
    end

    updatePanel()
end

function u87.Close(a1) -- Line: 187; upvalues: u83 (val), u90 (ref), RunService (val), updatePanel (val)
    for k, v in pairs(u83) do
        if v == a1 then
            table.remove(u83, k)
            break
        end
    end

    if u90 and #u83 == 0 then
        u90 = false
        RunService:UnbindFromRenderStep("DialogPanel")
    end

    updatePanel()
end

return u87