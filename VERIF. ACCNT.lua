--[[
    Name Spoofer + Draggable GUI Panel + Voice Chat Fix
]]
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")

local RealName = LocalPlayer.Name
local RealDisplay = LocalPlayer.DisplayName

local TargetName = ""
local TargetDisplay = ""

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SpooferPanel"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 320, 0, 225)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -112)
MainFrame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 8)
UICorner.Parent = MainFrame

-- Draggable Logic
local dragging, dragInput, dragStart, startPos

MainFrame.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = MainFrame.Position
        
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

MainFrame.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        local delta = input.Position - dragStart
        MainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local NameBox = Instance.new("TextBox")
NameBox.Size = UDim2.new(0, 280, 0, 35)
NameBox.Position = UDim2.new(0.5, -140, 0, 20)
NameBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
NameBox.TextColor3 = Color3.fromRGB(255, 255, 255)
NameBox.TextSize = 14
NameBox.PlaceholderText = "Enter Text"
NameBox.ClearTextOnFocus = false
NameBox.Text = ""
NameBox.Parent = MainFrame

local NameCorner = Instance.new("UICorner")
NameCorner.CornerRadius = UDim.new(0, 6)
NameCorner.Parent = NameBox

local DisplayBox = Instance.new("TextBox")
DisplayBox.Size = UDim2.new(0, 280, 0, 35)
DisplayBox.Position = UDim2.new(0.5, -140, 0, 70)
DisplayBox.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
DisplayBox.TextColor3 = Color3.fromRGB(255, 255, 255)
DisplayBox.TextSize = 14
DisplayBox.PlaceholderText = "Enter Text"
DisplayBox.ClearTextOnFocus = false
DisplayBox.Text = ""
DisplayBox.Parent = MainFrame

local DisplayCorner = Instance.new("UICorner")
DisplayCorner.CornerRadius = UDim.new(0, 6)
DisplayCorner.Parent = DisplayBox

local ExecuteBtn = Instance.new("TextButton")
ExecuteBtn.Size = UDim2.new(0, 280, 0, 40)
ExecuteBtn.Position = UDim2.new(0.5, -140, 0, 120)
ExecuteBtn.BackgroundColor3 = Color3.fromRGB(0, 170, 255)
ExecuteBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ExecuteBtn.TextSize = 16
ExecuteBtn.Text = "Execute"
ExecuteBtn.Parent = MainFrame

local BtnCorner = Instance.new("UICorner")
BtnCorner.CornerRadius = UDim.new(0, 6)
BtnCorner.Parent = ExecuteBtn

local CreditLabel = Instance.new("TextLabel")
CreditLabel.Name = "CreditLabel"
CreditLabel.Size = UDim2.new(0, 280, 0, 30)
CreditLabel.Position = UDim2.new(0.5, -140, 0, 175)
CreditLabel.BackgroundTransparency = 1
CreditLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
CreditLabel.TextSize = 10
CreditLabel.Text = "VERIFIED ACCOUNT BY  r00bgui_Exploiters"
CreditLabel.Parent = MainFrame

local function SpoofAndBadge(obj)
    if not obj or not obj.Parent or not obj.Parent.Parent then return end
    if obj.Name == "CreditLabel" then return end
    if not obj:IsA("TextLabel") and not obj:IsA("TextButton") and not obj:IsA("TextBox") then return end
    
    local success, text = pcall(function()
        return obj.Text
    end)
    
    if not success or not text or text == "" then return end
    if TargetDisplay == "" and TargetName == "" then return end
    if (TargetDisplay ~= "" and text:find(TargetDisplay, 1, true)) or (TargetName ~= "" and text:find(TargetName, 1, true)) then return end
    
    local newText = text
    
    if TargetDisplay ~= "" and newText:find(RealDisplay, 1, true) then
        newText = newText:gsub(RealDisplay, TargetDisplay)
    end
    
    if TargetName ~= "" and newText:find(RealName, 1, true) then
        newText = newText:gsub(RealName, TargetName)
    end
    
    if newText ~= text then
        pcall(function()
            obj.Text = newText
        end)
    end
end

local function MonitorObject(obj)
    if obj.Name == "CreditLabel" then return end
    if obj:IsA("TextLabel") or obj:IsA("TextButton") or obj:IsA("TextBox") then
        SpoofAndBadge(obj)
        
        pcall(function()
            obj:GetPropertyChangedSignal("Text"):Connect(function()
                SpoofAndBadge(obj)
            end)
        end)
    end
end

ExecuteBtn.MouseButton1Click:Connect(function()
    local rawName = NameBox.Text
    local rawDisplay = DisplayBox.Text
    
    if rawName ~= "" then
        TargetName = rawName .. utf8.char(0xE000)
    else
        TargetName = ""
    end
    
    if rawDisplay ~= "" then
        TargetDisplay = rawDisplay .. utf8.char(0xE000)
    else
        TargetDisplay = ""
    end
    
    pcall(function()
        if LocalPlayer:FindFirstChild("PlayerGui") then
            for _, v in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
                MonitorObject(v)
            end
        end
    end)

    pcall(function()
        local CoreGui = game:GetService("CoreGui")
        for _, v in ipairs(CoreGui:GetDescendants()) do
            MonitorObject(v)
        end
    end)

    if LocalPlayer.Character and TargetDisplay ~= "" then
        local humanoid = LocalPlayer.Character:FindFirstChild("Humanoid")
        if humanoid then
            pcall(function()
                humanoid.DisplayName = TargetDisplay
            end)
        end
    end
end)

pcall(function()
    if LocalPlayer:FindFirstChild("PlayerGui") then
        LocalPlayer.PlayerGui.DescendantAdded:Connect(MonitorObject)
    end
end)

pcall(function()
    local CoreGui = game:GetService("CoreGui")
    CoreGui.DescendantAdded:Connect(MonitorObject)
end)

local function MonitorCharacter(char)
    if not char then return end
    local humanoid = char:WaitForChild("Humanoid", 10)
    if humanoid then
        pcall(function()
            if TargetDisplay ~= "" then
                humanoid.DisplayName = TargetDisplay
            end
            humanoid:GetPropertyChangedSignal("DisplayName"):Connect(function()
                if TargetDisplay ~= "" and humanoid.DisplayName ~= TargetDisplay then
                    humanoid.DisplayName = TargetDisplay
                end
            end)
        end)
    end
end

if LocalPlayer.Character then
    MonitorCharacter(LocalPlayer.Character)
end

LocalPlayer.CharacterAdded:Connect(MonitorCharacter)

pcall(function()
    local TextChatService = game:GetService("TextChatService")
    if TextChatService.ChatVersion == Enum.ChatVersion.TextChatService then
        TextChatService.OnIncomingMessage = function(message)
            local props = Instance.new("TextChatMessageProperties")
            
            if message.TextSource and message.TextSource.UserId == LocalPlayer.UserId and TargetDisplay ~= "" then
                props.PrefixText = TargetDisplay
            end
            
            return props
        end
    end
end)
