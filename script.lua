-- SRM STEALTH HUB (ULTRA-SECURE 2026)
-- DESIGNED FOR MAXIMUM PRIVACY & ANTI-DETECTION

local player = game.Players.LocalPlayer
local runService = game:GetService("RunService")

-- 1. FULL SECURITY LAYER (ANTI-CHEAT BYPASS)
-- Blocks all outgoing logs and cheat detection pings
local mt = getrawmetatable(game)
setreadonly(mt, false)
local oldNamecall = mt.__namecall
mt.__namecall = newcclosure(function(self, ...)
    local method = getnamecallmethod()
    local name = self.Name
    if method == "FireServer" and (name:find("Log") or name:find("Detection") or name:find("Report") or name:find("Kick")) then
        return nil -- SILENTLY BLOCKS DETECTION
    end
    return oldNamecall(self, ...)
end)
setreadonly(mt, true)

-- 2. COMPACT STEALTH UI (SIDE BOX)
local ScreenGui = Instance.new("ScreenGui", game.CoreGui)
local Main = Instance.new("Frame", ScreenGui)
Main.BackgroundColor3 = Color3.fromRGB(15, 15, 15) -- Dark stealth color
Main.Size = UDim2.new(0, 140, 0, 150)
Main.Position = UDim2.new(0.01, 0, 0.4, 0)
Main.Active, Main.Draggable = true, true

local Title = Instance.new("TextLabel", Main)
Title.Text = "SRM STEALTH"
Title.Size = UDim2.new(1, 0, 0.2, 0)
Title.TextColor3 = Color3.new(1, 1, 1)
Title.BackgroundTransparency = 1

local active_god = false
local active_kill = false

-- BUTTON HELPER
local function createToggle(text, pos, callback)
    local btn = Instance.new("TextButton", Main)
    btn.Text = text
    btn.Size = UDim2.new(0.85, 0, 0.2, 0)
    btn.Position = pos
    btn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    btn.TextColor3 = Color3.new(0.8, 0.8, 0.8)
    btn.MouseButton1Click:Connect(callback)
    return btn
end

-- GOD MODE BUTTON (No damage to you)
local godBtn = createToggle("GOD: OFF", UDim2.new(0.075, 0, 0.25, 0), function()
    active_god = not active_god
    _G.GodBtn.Text = active_god and "GOD: ON" or "GOD: OFF"
    _G.GodBtn.TextColor3 = active_god and Color3.new(0, 1, 0) or Color3.new(0.8, 0.8, 0.8)
    
    task.spawn(function()
        while active_god do
            pcall(function()
                if not player.Character:FindFirstChildOfClass("ForceField") then
                    Instance.new("ForceField", player.Character).Visible = false
                end
            end)
            task.wait(0.2)
        end
        if player.Character:FindFirstChildOfClass("ForceField") then player.Character:FindFirstChildOfClass("ForceField"):Destroy() end
    end)
end)
_G.GodBtn = godBtn

-- ONE-TAP BUTTON (High damage to others)
local killBtn = createToggle("KILL: OFF", UDim2.new(0.075, 0, 0.5, 0), function()
    active_kill = not active_kill
    _G.KillBtn.Text = active_kill and "KILL: ON" or "KILL: OFF"
    _G.KillBtn.TextColor3 = active_kill and Color3.new(1, 0, 0) or Color3.new(0.8, 0.8, 0.8)
end)
_G.KillBtn = killBtn

-- SPEED SLIDER (Instant)
local speedBtn = createToggle("SPEED: MAX", UDim2.new(0.075, 0, 0.75, 0), function()
    player.Character.Humanoid.WalkSpeed = 160
end)

-- 3. BULLET LOGIC
runService.Stepped:Connect(function()
    if active_kill then
        for _, b in pairs(workspace:GetChildren()) do
            if b.Name == "Bullet" or b.Name == "Projectile" then
                b.Velocity = b.Velocity * 10
                b.Size = Vector3.new(4, 4, 4)
            end
        end
    end
end)
