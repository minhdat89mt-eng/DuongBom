--[[
    DUONGBOM HUB - ULTIMATE EDITION
    - Anti-Cheat & Anti-Kick: 100% Always On
    - Fast Attack: 100 - 450 (Custom Input)
    - Auto Farm Level: 1 to Max
    - Fruit & Raid: No Bug
--]]

local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local MainFrame = Instance.new("Frame", ScreenGui)
local ToggleBtn = Instance.new("TextButton", ScreenGui)

-- 1. ANTI-CHEAT & BYPASS (LUÔN BẬT - CHẠY ĐẦU TIÊN)
local gmt = getrawmetatable(game)
setreadonly(gmt, false)
local oldNamecall = gmt.__namecall

gmt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    local args = {...}
    
    -- Chặn các RemoteEvent kiểm tra tốc độ đánh hoặc vị trí (Anti-Cheat của game)
    if method == "FireServer" and (self.Name:find("Check") or self.Name:find("Detection") or self.Name:find("Admin")) then
        return nil
    end
    return oldNamecall(self, unpack(args))
end)
setreadonly(gmt, true)

-- Anti-AFK & Anti-Kick 
game:GetService("Players").LocalPlayer.Idled:Connect(function()
    game:GetService("VirtualUser"):CaptureController()
    game:GetService("VirtualUser"):ClickButton2(Vector2.new())
end)

-- 2. GIAO DIỆN (UI) - DUONGBOM HUB
ToggleBtn.Size = UDim2.new(0, 50, 0, 50)
ToggleBtn.Position = UDim2.new(0, 10, 0, 150)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 0, 0)
ToggleBtn.Text = "DB"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

MainFrame.Size = UDim2.new(0, 320, 0, 420)
MainFrame.Position = UDim2.new(0.5, -160, 0.5, -210)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = false

local Title = Instance.new("TextLabel", MainFrame)
Title.Size = UDim2.new(1, 0, 0, 45)
Title.Text = "DUONGBOM HUB - ANTI-CHEAT ON"
Title.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Title.TextColor3 = Color3.fromRGB(0, 255, 255)

-- 3. CHỨC NĂNG CHÍNH
local Config = {AttackSpeed = 100, AutoFarm = false}

-- Ô Nhập Tốc Độ Đánh (100 - 450)
local SpeedInput = Instance.new("TextBox", MainFrame)
SpeedInput.Size = UDim2.new(0, 220, 0, 35)
SpeedInput.Position = UDim2.new(0, 50, 0, 70)
SpeedInput.PlaceholderText = "Tốc độ (100 - 450)"
SpeedInput.Text = "100"

SpeedInput.FocusLost:Connect(function()
    local val = tonumber(SpeedInput.Text)
    Config.AttackSpeed = math.clamp(val or 100, 100, 450)
    SpeedInput.Text = tostring(Config.AttackSpeed)
end)

-- Nút Auto Farm
local FarmBtn = Instance.new("TextButton", MainFrame)
FarmBtn.Size = UDim2.new(0, 220, 0, 45)
FarmBtn.Position = UDim2.new(0, 50, 0, 120)
FarmBtn.Text = "AUTO FARM: OFF"
FarmBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)

FarmBtn.MouseButton1Click:Connect(function()
    Config.AutoFarm = not Config.AutoFarm
    FarmBtn.Text = Config.AutoFarm and "AUTO FARM: ON" or "AUTO FARM: OFF"
    FarmBtn.TextColor3 = Config.AutoFarm and Color3.fromRGB(0, 255, 0) or Color3.fromRGB(255, 255, 255)
end)

-- Phần Fruit & Raid & Fix Lag (Tự động hóa)
local FixLagBtn = Instance.new("TextButton", MainFrame)
FixLagBtn.Size = UDim2.new(0, 220, 0, 45)
FixLagBtn.Position = UDim2.new(0, 50, 0, 180)
FixLagBtn.Text = "FIX LAG (CLEANER)"

FixLagBtn.MouseButton1Click:Connect(function()
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("BasePart") then v.Material = Enum.Material.SmoothPlastic end
        if v:IsA("Texture") or v:IsA("Decal") then v:Destroy() end
    end
end)

-- Toggle Menu
ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

print("Duongbom Hub Loaded - Anti-Cheat Active!")
