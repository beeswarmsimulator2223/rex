-- Script path: game:GetService("CoreGui").RobloxGui.Modules.Stats.BaseMemoryAnalyzer
-- Decompile time: 9.95 ms

local u4 = Color3.new(0.35, 0.55, 0.35)
local u9 = Color3.new(0.15, 0.35, 0.15)
local u14 = Color3.new(1, 1, 1)
local u19 = Color3.new(1, 1, 1)
local u24 = Color3.new(1, 1, 1)
local u30 = UDim2.new(0, 0, 0, 0)
local u36 = UDim2.new(1, -18, 0, 2)
local u42 = UDim2.new(0, 16, 0, 16)
local u48 = UDim2.new(1, -100, 0, 0)
local u54 = UDim2.new(0, 100, 0, 20)

game:GetService("CoreGui")

local function __StyleAndSizeButton(a1) -- Line: 36; upvalues: u14 (val), u24 (val), u36 (val), u42 (val)
    a1.TextXAlignment = Enum.TextXAlignment.Center
    a1.TextColor3 = u14
    a1.BackgroundTransparency = 1
    a1.BorderColor3 = u24
    a1.BorderSizePixel = 1
    a1.Position = u36
    a1.Size = u42
end

local function __StyleAndSizeLabel(a1) -- Line: 47; upvalues: u14 (val)
    a1.TextXAlignment = Enum.TextXAlignment.Left
    a1.TextColor3 = u14
    a1.BackgroundTransparency = 1
    a1.Position = UDim2.new(0, 5, 0, 0)
    a1.Size = UDim2.new(1, -10, 1, 0)
end

local function __StyleRowCellFrame(a1) -- Line: 56; upvalues: u19 (val)
    a1.BorderColor3 = u19
    a1.BorderSizePixel = 1
    a1.BackgroundTransparency = 0.6
end

local u63 = {}
u63.__index = u63

function u63.new(a1)
    -- Line: 74
    -- upvalues: u63 (val), u30 (val), u19 (val), u14 (val), u24 (val), u36 (val), u42 (val), u48 (val), u54 (val)
    local u1 = {}
    setmetatable(u1, u63)

    u1._treeViewItem = a1
    u1._expanded = true
    u1._expansionToggleCallback = nil
    u1._frame = Instance.new("Frame")
    u1._frame.Name = "MemoryAnalyzerRowClassFrame"
    u1._frame.BackgroundTransparency = 1
    u1._buttonFrame = Instance.new("Frame")
    u1._buttonFrame.Name = "ButtonFrame"
    u1._buttonFrame.Parent = u1._frame
    u1._buttonFrame.Position = u30
    local v1 = (1 + a1:getStackDepth()) * 20
    u1._buttonFrame.Size = UDim2.new(0, v1, 0, 20)
    local _buttonFrame_2 = u1._buttonFrame
    _buttonFrame_2.BorderColor3 = u19
    _buttonFrame_2.BorderSizePixel = 1
    _buttonFrame_2.BackgroundTransparency = 0.6
    u1._button = Instance.new("TextButton")
    u1._button.Name = "Button"
    u1._button.Parent = u1._buttonFrame
    local _button = u1._button
    _button.TextXAlignment = Enum.TextXAlignment.Center
    _button.TextColor3 = u14
    _button.BackgroundTransparency = 1
    _button.BorderColor3 = u24
    _button.BorderSizePixel = 1
    _button.Position = u36
    _button.Size = u42

    u1._button.MouseButton1Click:connect(function() -- Line: 102; upvalues: u1 (val)
        u1:__toggleExpansion()
    end)

    u1:__updateButtonState()

    u1._labelFrame = Instance.new("Frame")
    u1._labelFrame.Name = "LabelFrame"
    u1._labelFrame.Parent = u1._frame
    u1._labelFrame.Position = UDim2.new(0, v1, 0, 0)
    u1._labelFrame.Size = UDim2.new(1, -v1 - 100, 0, 20)
    local _labelFrame_3 = u1._labelFrame
    _labelFrame_3.BorderColor3 = u19
    _labelFrame_3.BorderSizePixel = 1
    _labelFrame_3.BackgroundTransparency = 0.6
    u1._labelTextLabel = Instance.new("TextLabel")
    u1._labelTextLabel.Name = "Label"
    u1._labelTextLabel.Parent = u1._labelFrame
    local _labelTextLabel = u1._labelTextLabel
    _labelTextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _labelTextLabel.TextColor3 = u14
    _labelTextLabel.BackgroundTransparency = 1
    _labelTextLabel.Position = UDim2.new(0, 5, 0, 0)
    _labelTextLabel.Size = UDim2.new(1, -10, 1, 0)
    u1._labelTextLabel.Text = a1:getLabel()
    u1._valueFrame = Instance.new("Frame")
    u1._valueFrame.Name = "ValueFrame"
    u1._valueFrame.Parent = u1._frame
    u1._valueFrame.Position = u48
    u1._valueFrame.Size = u54
    local _valueFrame = u1._valueFrame
    _valueFrame.BorderColor3 = u19
    _valueFrame.BorderSizePixel = 1
    _valueFrame.BackgroundTransparency = 0.6
    u1._valueTextLabel = Instance.new("TextLabel")
    u1._valueTextLabel.Name = "Value"
    u1._valueTextLabel.Parent = u1._valueFrame
    local _valueTextLabel = u1._valueTextLabel
    _valueTextLabel.TextXAlignment = Enum.TextXAlignment.Left
    _valueTextLabel.TextColor3 = u14
    _valueTextLabel.BackgroundTransparency = 1
    _valueTextLabel.Position = UDim2.new(0, 5, 0, 0)
    _valueTextLabel.Size = UDim2.new(1, -10, 1, 0)
    u1._valueHasBeenNonZero = false

    u1:updateValue()

    return u1
end

function u63:isExpanded() -- Line: 143
    return self._expanded
end

function u63:valueHasBeenNonZero() -- Line: 147
    return self._valueHasBeenNonZero
end

function u63:setExpansionToggleCallback(a2) -- Line: 151
    self._expansionToggleCallback = a2
end

function u63:__toggleExpansion() -- Line: 155
    self._expanded = not self._expanded
    self:__updateButtonState()

    if self._expansionToggleCallback ~= nil then
        self._expansionToggleCallback()
    end
end

function u63:__updateButtonState() -- Line: 164
    if #self._treeViewItem:getChildren() == 0 then
        self._button.Visible = false
        return
    end

    self._button.Visible = true

    if self._expanded then
        self._button.Text = "-"
        return
    end

    self._button.Text = "+"
end

function u63:updateValue() -- Line: 178
    if 0.001 <= (self._treeViewItem:getValue()) then
        self._valueHasBeenNonZero = true
    end

    self._valueTextLabel.Text = string.format("%.3f", self._treeViewItem:getValue())
end

function u63:setZIndex(a2) -- Line: 190
    self._frame.ZIndex = a2
    self._labelTextLabel.ZIndex = a2
    self._valueTextLabel.ZIndex = a2
end

function u63.setRowValue(a1, a2) -- Line: 196
    a1._valueTextLabel.Text = string.format("%.3f", a2)
end

function u63:getFrame() -- Line: 200
    return self._frame
end

function u63:setRowNumber(a2) -- Line: 204; upvalues: u4 (val), u9 (val)
    if a2 % 2 == 1 then
        self._buttonFrame.BackgroundColor3 = u4
        self._labelFrame.BackgroundColor3 = u4
        self._valueFrame.BackgroundColor3 = u4

        return
    end

    self._buttonFrame.BackgroundColor3 = u9
    self._labelFrame.BackgroundColor3 = u9
    self._valueFrame.BackgroundColor3 = u9
end

local u75 = {}
u75.__index = u75
u75.Indent = string.rep(" ", 4)

function u75.new(a1) -- Line: 227; upvalues: u75 (val)
    local v1 = {}
    setmetatable(v1, u75)

    v1._frame = Instance.new("Frame")
    v1._frame.Name = "MemoryAnalyzerClassFrame"
    v1._frame.ZIndex = a1.ZIndex
    v1._frame.BackgroundTransparency = 1
    v1._rowsByTreeViewItem = {}
    v1._layoutDirty = false
    v1._heightChangedCallback = nil
    v1._heightInPix = 0
    v1._frame.Parent = a1

    return v1
end

function u75.getMemoryUsageTree(a1) -- Line: 254
    return nil
end

function u75.setHeightChangedCallback(a1, a2) -- Line: 258
    a1._heightChangedCallback = a2
end

function u75:__getOrMakeRowForTreeViewItem(a2) -- Line: 262; upvalues: u63 (val)
    if self._rowsByTreeViewItem[a2] == nil then
        local v1 = u63.new(a2)
        v1:setExpansionToggleCallback(function() -- Line: 265; upvalues: self (val)
            self:__layoutRows()
        end)

        local v2 = v1:getFrame()
        v2.Parent = self._frame
        self._rowsByTreeViewItem[a2] = v1
        self._layoutDirty = true
    end

    return self._rowsByTreeViewItem[a2]
end

function u75:__recursiveUpdateStatValue(a2) -- Line: 277
    self:__getOrMakeRowForTreeViewItem(a2):updateValue()

    for i, v in ipairs((a2:getChildren())) do
        self:__recursiveUpdateStatValue(v)
    end
end

function u75.renderUpdates(a1) -- Line: 288
    local v1 = a1:getMemoryUsageTree()

    if v1 ~= nil then
        a1:__recursiveUpdateStatValue(v1)
    end

    if a1._layoutDirty then
        a1:__layoutRows()
    end
end

function u75:__layoutRows() -- Line: 300
    self._layoutDirty = false
    self._heightInPix = 0

    if self:getMemoryUsageTree() ~= nil then
        self:__recursiveLayoutTreeViewItem(self:getMemoryUsageTree(), true)
    end

    self._frame.Size = UDim2.new(1, 0, 0, self._heightInPix)
    self._frame.Position = UDim2.new(0, 0, 0, 0)

    if self._heightChangedCallback then
        self._heightChangedCallback(self._heightInPix)
    end
end

function u75:__recursiveLayoutTreeViewItem(a2, a3) -- Line: 317
    local v1
    local v2 = self:__getOrMakeRowForTreeViewItem(a2)
    local v3 = v2:getFrame()
    local v4 = a3 and v2:valueHasBeenNonZero()

    if not v4 then
        v3.Visible = false
    else
        v3.Visible = true
        v3.Size = UDim2.new(1, 0, 0, 20)
        v3.Position = UDim2.new(0, 0, 0, self._heightInPix)

        v2:setZIndex(self._frame.ZIndex)
        v2:setRowNumber(self._heightInPix / 20)

        self._heightInPix = self._heightInPix + 20
    end

    for i, v in ipairs((a2:getChildren())) do
        v1 = v2:isExpanded()
        self:__recursiveLayoutTreeViewItem(v, v1 and v4)
    end
end

function u75.getHeightInPix(a1) -- Line: 343
    return a1._heightInPix
end

return u75