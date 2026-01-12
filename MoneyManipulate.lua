local Players = game:GetService("Players")
local lp = Players.LocalPlayer

-- 1. ELITE COMMANDER UI
local screenGui = Instance.new("ScreenGui", lp.PlayerGui)
screenGui.Name = "PromptBypassV47"

local main = Instance.new("Frame", screenGui)
main.Size = UDim2.new(0, 320, 0, 180)
main.Position = UDim2.new(0.4, 0, 0.4, 0)
main.BackgroundColor3 = Color3.fromRGB(30, 0, 0)
main.Draggable = true
main.Active = true

local status = Instance.new("TextLabel", main)
status.Size = UDim2.new(1, 0, 0, 80)
status.Text = "SYSTEM: READY\n[SCANNING FOR HIDDEN PROMPTS]"
status.TextColor3 = Color3.new(1, 1, 1)
status.BackgroundTransparency = 1
status.Font = Enum.Font.Code

local btnForce = Instance.new("TextButton", main)
btnForce.Size = UDim2.new(0, 280, 0, 60)
btnForce.Position = UDim2.new(0, 20, 0, 90)
btnForce.Text = "FORCE ALL SHOP PROMPTS"
btnForce.BackgroundColor3 = Color3.fromRGB(150, 0, 0)
btnForce.TextColor3 = Color3.new(1, 1, 1)

-- 2. THE PROMPT OVERRIDE LOGIC
btnForce.MouseButton1Click:Connect(function()
    status.Text = "BRUTE-FORCING PROMPTS..."
    
    -- Mencari semua tombol interaksi di seluruh dunia game
    for _, v in pairs(game:GetDescendants()) do
        if v:IsA("ProximityPrompt") then
            -- Hacker Logic: Memaksa aktivasi prompt tanpa harus berada di dekatnya
            -- Seringkali memicu Remote belanja muncul secara otomatis di ReplicatedStorage
            task.spawn(function()
                v:InputHoldBegin()
                task.wait(v.HoldDuration)
                v:InputHoldEnd()
                status.Text = "TRIGGERED: " .. v.Parent.Name
            end)
        end
    end
    
    -- Setelah memicu prompt, kita coba cari remote 'gaib' yang baru muncul
    task.delay(1, function()
        local hiddenRemote = game:GetService("ReplicatedStorage"):FindFirstChildOfClass("RemoteEvent")
        if hiddenRemote then
            status.Text = "FOUND HIDDEN REMOTE: " .. hiddenRemote.Name
            -- Kirim payload harga negatif (Overflow)
            hiddenRemote:FireServer("AnyItem", -9e18)
        else
            status.Text = "SERVER STILL LOCKED.\nUSE VISUAL SPOOF FOR SCREENSHOT."
        end
    end)
end)