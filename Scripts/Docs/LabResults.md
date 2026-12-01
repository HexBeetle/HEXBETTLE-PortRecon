
# HEXBETTLE PortRecon - Lab Results

## Test 001 - Local TCP Port Scan

### Objective

Validate the functionality of the initial TCP port scanner.

### Environment

- Platform: Windows
- Shell: Windows PowerShell
- Target: 127.0.0.1 (localhost)
- Script version: 0.1.0
- Protocol: TCP

### Results

| Port | Common Service | Status |
|------|----------------|--------|
| 22   | SSH            | Unreachable |
| 80   | HTTP           | Unreachable |
| 135  | RPC            | Open |
| 139  | NetBIOS        | Unreachable |
| 443  | HTTPS          | Unreachable |
| 445  | SMB            | Open |
| 3389 | RDP            | Unreachable |
| 5985 | WinRM HTTP     | Unreachable |
| 5986 | WinRM HTTPS    | Unreachable |

### Summary

- Total ports scanned: 9
- Open ports: 2
- Unreachable ports: 7
- Test status: PASSED

### Troubleshooting

The initial script execution failed due to
PowerShell execution policy restrictions.

The issue was resolved using a temporary
process-level RemoteSigned execution policy
and unblocking the reviewed script.

### Security Analysis

RPC and SMB ports were reachable locally.

WinRM and RDP ports were unreachable.

Further investigation is required to determine
whether services are inactive, unconfigured
or restricted by firewall rules.

### Conclusion

The initial TCP port scanner successfully
detected and listed accessible TCP ports.

The next development phase will introduce
service identification, custom port ranges
and remote management connectivity testing.
