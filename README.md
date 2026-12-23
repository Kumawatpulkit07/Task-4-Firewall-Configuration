# Task 4: Setup and Use a Firewall on Windows

**Cyber Security Internship**

## 1. Objective

The objective of this task was to understand basic firewall management and configure firewall rules to control incoming network traffic using Windows Defender Firewall.

## 2. Tools and Technologies Used

- Windows 11
- Windows Defender Firewall
- Windows PowerShell (Administrator)
- PowerShell NetSecurity Module
- Test-NetConnection

## 3. Practical Implementation

### Step 1: Check Firewall Status

Used the following command to check the firewall profiles:

```powershell
Get-NetFirewallProfile
```

This command displays the firewall configuration for Domain, Private and Public network profiles.

### Step 2: List Existing Firewall Rules

```powershell
Get-NetFirewallRule -Enabled True |
Select-Object DisplayName, Direction, Action, Profile
```

This command lists enabled firewall rules and their basic properties.

### Step 3: Create a Rule to Block Port 23

Created an inbound firewall rule to block TCP traffic on port 23, commonly associated with Telnet.

```powershell
New-NetFirewallRule `
-DisplayName "Task4_Block_Telnet_Port23" `
-Direction Inbound `
-Protocol TCP `
-LocalPort 23 `
-Action Block `
-Profile Any
```

### Step 4: Verify the Firewall Rule

```powershell
Get-NetFirewallRule -DisplayName "Task4_Block_Telnet_Port23"
```

To verify the port configuration:

```powershell
Get-NetFirewallRule -DisplayName "Task4_Block_Telnet_Port23" |
Get-NetFirewallPortFilter
```

**Verified Configuration:**

| Parameter | Value |
|---|---|
| Display Name | Task4_Block_Telnet_Port23 |
| Direction | Inbound |
| Protocol | TCP |
| Local Port | 23 |
| Action | Block |
| Profile | Any |
| Enabled | True |

### Step 5: Test TCP Connectivity

Used the following command to test connectivity to port 23 on the local machine:

```powershell
Test-NetConnection 127.0.0.1 -Port 23 -InformationLevel Detailed
```

**Observed Result:**

```text
RemoteAddress    : 127.0.0.1
RemotePort       : 23
TcpTestSucceeded : True
```

The local TCP connection succeeded. This was a loopback test and does not independently verify that the firewall blocks inbound connections from external devices.

### Step 6: Remove the Temporary Firewall Rule

After completing the configuration and verification, the temporary firewall rule was removed.

```powershell
Remove-NetFirewallRule -DisplayName "Task4_Block_Telnet_Port23"
```

Verified its removal using:

```powershell
Get-NetFirewallRule -DisplayName "Task4_Block_Telnet_Port23"
```

The command returned no matching firewall rule, confirming that the temporary rule was successfully removed.

## 4. Screenshots and Evidence

The screenshots folder contains practical evidence of the firewall configuration and testing process.

| Screenshot | Description |
|---|---|
| 01-firewall-status.png | Firewall profile status |
| 02-existing-rules.png | Existing enabled firewall rules |
| 03-block-port-23.png | Creation of inbound blocking rule |
| 04-firewall-rule-verification.png | Verification of firewall configuration |
| 05-connection-test.png | Local TCP connection test |
| 06-rule-removed.png | Removal of temporary firewall rule |

## 5. How a Firewall Filters Network Traffic

A firewall is a network security mechanism that monitors incoming and outgoing network traffic based on predefined security rules.

It examines traffic characteristics such as source and destination IP addresses, ports, protocols and connection direction. Based on configured rules, it allows or blocks network communication.

Firewalls help prevent unauthorized access, reduce network exposure and protect systems against unwanted connections.

## 6. Key Learnings

- Learned how to inspect Windows Firewall profiles.
- Understood inbound and outbound firewall rules.
- Created a rule to block TCP port 23.
- Learned to inspect firewall rules and associated port filters.
- Used PowerShell to test TCP connectivity.
- Learned how to remove temporary firewall rules.
- Understood the importance of restoring firewall configurations after testing.

## 7. Conclusion

Successfully performed basic firewall management using Windows Defender Firewall and PowerShell. Created and verified an inbound TCP blocking rule for port 23, performed a local connectivity test, and removed the temporary rule after completing the exercise.

This task improved my understanding of firewall configuration, network traffic filtering and basic Windows network security administration.

## 8. Internship Details

- **Internship:** Cyber Security Internship
- **Task:** Task 4 – Setup and Use a Firewall on Windows/Linux
- **Platform:** Windows 11
- **Firewall Tool:** Windows Defender Firewall
- **Configuration Tool:** Windows PowerShell
