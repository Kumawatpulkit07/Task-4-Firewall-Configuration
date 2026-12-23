
# Task 4 - Windows Firewall Configuration
# Cyber Security Internship
# Tool: Windows Defender Firewall

# STEP 1: Check Firewall Profiles
Get-NetFirewallProfile

# STEP 2: List Enabled Firewall Rules
Get-NetFirewallRule -Enabled True |
Select-Object DisplayName, Direction, Action, Profile

# STEP 3: Create Inbound Block Rule for TCP Port 23
New-NetFirewallRule `
    -DisplayName "Task4_Block_Telnet_Port23" `
    -Direction Inbound `
    -Protocol TCP `
    -LocalPort 23 `
    -Action Block `
    -Profile Any

# STEP 4: Verify Firewall Rule
Get-NetFirewallRule -DisplayName "Task4_Block_Telnet_Port23"

# STEP 5: Verify Port Filter
Get-NetFirewallRule -DisplayName "Task4_Block_Telnet_Port23" |
Get-NetFirewallPortFilter

# STEP 6: Test Local TCP Connectivity
Test-NetConnection 127.0.0.1 -Port 23 -InformationLevel Detailed

# STEP 7: Remove Temporary Firewall Rule
Remove-NetFirewallRule -DisplayName "Task4_Block_Telnet_Port23"

# STEP 8: Verify Rule Removal
Get-NetFirewallRule -DisplayName "Task4_Block_Telnet_Port23"
