-- KING PRIVATE

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/rayfield"))()

local Window = Rayfield:CreateWindow({
    Name = "👑 KING PRIVATE CLIENT",
    LoadingTitle = "KING PRIVATE",
    LoadingSubtitle = "Full Client-Side Script",
    ConfigurationSaving = { Enabled = false }
})

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local VirtualUser = game:GetService("VirtualUser")
local Workspace = game:GetService("Workspace")

local LP = Players.LocalPlayer
local Character = LP.Character or LP.CharacterAdded:Wait()
local Humanoid = Character:WaitForChild("Humanoid")
local HRP = Character:WaitForChild("HumanoidRootPart")

-- ===== STATE VARIABLES =====
local FastPunch, AutoFarm, AutoLift, LockPosition, AntiKnockback = false,false,false,false,false
local AutoEatEgg, EatAllSnacks, AutoSpinWheel, AutoClaimGift = false,false,false,false
local HidePets, HideFarmObjects = true,true
local KillerMode, WhitelistPlayers = false,{}

-- ===== PORTALS =====
local TeleportTab = Window:CreateTab("🌀 Teleport")
local Portals = {
    Frost = CFrame.new(0,5,0),
    Mythic = CFrame.new(0,5,50),
    Inferno = CFrame.new(0,5,100),
    LegendGym = CFrame.new(0,5,150),
    MuscleKing = CFrame.new(0,5,200),
    JungleKing = CFrame.new(0,5,250)
}

TeleportTab:CreateDropdown({
    Name = "Select Portal",
    Options = {"Frost","Mythic","Inferno","LegendGym","MuscleKing","JungleKing"},
    CurrentOption = "MuscleKing",
    Callback = function(opt)
        if HRP and Portals[opt] then
            HRP.CFrame = Portals[opt]
        end
    end
})

-- ===== FARM TAB =====
local FarmTab = Window:CreateTab("💪 Farming")
FarmTab:CreateToggle({Name="Auto Farm", CurrentValue=false, Callback=function(v) AutoFarm=v end})
FarmTab:CreateToggle({Name="Fast Punch", CurrentValue=false, Callback=function(v) FastPunch=v end})
FarmTab:CreateToggle({Name="Auto Lift", CurrentValue=false, Callback=function(v) AutoLift=v end})

-- ===== MISC TAB 1 =====
local Misc1Tab = Window:CreateTab("⚙️ Misc 1")
Misc1Tab:CreateToggle({Name="Auto Eat Egg", CurrentValue=false, Callback=function(v) AutoEatEgg=v end})
Misc1Tab:CreateToggle({Name="Eat All Snacks", CurrentValue=false, Callback=function(v) EatAllSnacks=v end})
Misc1Tab:CreateToggle({Name="Auto Spin Wheel", CurrentValue=false, Callback=function(v) AutoSpinWheel=v end})
Misc1Tab:CreateToggle({Name="Auto Claim Gift", CurrentValue=false, Callback=function(v) AutoClaimGift=v end})

-- ===== MISC TAB 2 =====
local Misc2Tab = Window:CreateTab("⚙️ Misc 2")
Misc2Tab:CreateToggle({Name="Anti Knockback", CurrentValue=false, Callback=function(v) AntiKnockback=v end})
Misc2Tab:CreateToggle({Name="Lock Position", CurrentValue=false, Callback=function(v) LockPosition=v end})
Misc2Tab:CreateToggle({Name="Hide Farm Objects", CurrentValue=true, Callback=function(v) HideFarmObjects=v end})
Misc2Tab:CreateToggle({Name="Hide Pets", CurrentValue=true, Callback=function(v) HidePets=v end})

-- ===== KILLER TAB =====
local KillerTab = Window:CreateTab("⚔️ Killer")
KillerTab:CreateToggle({Name="Killer Mode", CurrentValue=false, Callback=function(v) KillerMode=v end})
KillerTab:CreateTextBox({Name="Whitelist Player (comma-separated)", PlaceholderText="Player1,Player2", Callback=function(txt)
    WhitelistPlayers = {}
    for name in string.gmatch(txt, "[^,]+") do
        table.insert(WhitelistPlayers, name)
    end
end})

-- ===== TOOL HANDLER =====
local function GetTool()
    for _,tool in pairs(LP.Backpack:GetChildren()) do if tool:IsA("Tool") then return tool end end
    for _,tool in pairs(Character:GetChildren()) do if tool:IsA("Tool") then return tool end end
end

-- ===== MAIN LOOP =====
RunService.RenderStepped:Connect(function()
    Character = LP.Character
    if not Character then return end
    HRP = Character:FindFirstChild("HumanoidRootPart")
    Humanoid = Character:FindFirstChild("Humanoid")
    if not HRP or not Humanoid then return end

    HRP.Anchored = LockPosition
    if AntiKnockback then HRP.Velocity = Vector3.zero end

    -- Farming
    if AutoFarm or FastPunch or AutoLift then
        local tool = GetTool()
        if tool then Humanoid:EquipTool(tool) tool:Activate() end
    end

    -- Killer Mode
    if KillerMode then
        for _,plr in pairs(Players:GetPlayers()) do
            if plr ~= LP and (not table.find(WhitelistPlayers, plr.Name)) and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
                local tool = GetTool()
                if tool then
                    Humanoid:EquipTool(tool)
                    HRP.CFrame = plr.Character.HumanoidRootPart.CFrame + Vector3.new(0,3,0)
                    tool:Activate()
                end
            end
        end
    end
end)

-- ===== HIDE PETS & FARM =====
if HidePets then
    for _,v in pairs(Workspace:GetDescendants()) do
        if v.Name:lower():find("pet") and v:IsA("BasePart") then
            v.Transparency = 1
            v.CanCollide = false
        end
    end
end
if HideFarmObjects then
    for _,v in pairs(Workspace:GetDescendants()) do
        if v:IsA("BasePart") and (v.Name:lower():find("rock") or v.Name:lower():find("weight") or v.Name:lower():find("lifter")) then
            v.Transparency = 1
            v.CanCollide = false
        end
    end
end

-- ===== ANTI AFK =====
LP.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0),Workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0),Workspace.CurrentCamera.CFrame)
end)

Rayfield:Notify({Title="KING PRIVATE", Content="Full Client-Side Script Loaded", Duration=3})
