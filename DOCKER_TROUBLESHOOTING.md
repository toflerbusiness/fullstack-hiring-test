# Docker Troubleshooting Guide

## Common Docker Issues on Windows

### Issue: "unable to get image" or "docker engine not found"

This error typically occurs when Docker Desktop is not running or properly configured on Windows.

### Solutions:

#### 1. Install Docker Desktop (if not installed)
- Download from: https://www.docker.com/products/docker-desktop
- Install with default settings
- Restart your computer after installation

#### 2. Start Docker Desktop
- Look for Docker Desktop in your Start menu
- Launch Docker Desktop application
- Wait for it to start (you'll see a whale icon in system tray)
- The whale icon should be stable, not animating

#### 3. Enable WSL2 (Windows Subsystem for Linux)
Docker Desktop on Windows typically uses WSL2. If you encounter issues:

**Enable WSL2:**
```powershell
# Run as Administrator
dism.exe /online /enable-feature /featurename:Microsoft-Windows-Subsystem-Linux /all /norestart
dism.exe /online /enable-feature /featurename:VirtualMachinePlatform /all /norestart
```

**Install WSL2 Kernel Update:**
- Download from: https://wslstorestorage.blob.core.windows.net/wslblob/wsl_update_x64.msi
- Install and restart

**Set WSL2 as default:**
```powershell
wsl --set-default-version 2
```

#### 4. Verify Docker Installation
Run these commands in PowerShell or Command Prompt:

```powershell
# Check Docker version
docker --version

# Check Docker Compose version  
docker-compose --version

# Test Docker connection
docker info

# Test with a simple container
docker run hello-world
```

#### 5. Alternative: Use Docker without Docker Desktop

If Docker Desktop continues to have issues, you can use Docker in WSL2 directly:

**Install Docker in WSL2:**
```bash
# In WSL2 terminal
curl -fsSL https://get.docker.com -o get-docker.sh
sh get-docker.sh
sudo usermod -aG docker $USER
```

**Install Docker Compose:**
```bash
sudo curl -L "https://github.com/docker/compose/releases/latest/download/docker-compose-$(uname -s)-$(uname -m)" -o /usr/local/bin/docker-compose
sudo chmod +x /usr/local/bin/docker-compose
```

### Quick Verification Steps:

1. **Check if Docker Desktop is running:**
   - Look for whale icon in system tray
   - Icon should be stable (not animated)

2. **Test basic Docker commands:**
   ```powershell
   docker --version
   docker info
   ```

3. **Test Docker Compose:**
   ```powershell
   docker-compose --version
   ```

4. **If everything works, try starting the app:**
   ```powershell
   cd hiring-test-setup
   docker-compose up --build
   ```

### Still Having Issues?

**Check Docker Desktop Settings:**
- Open Docker Desktop
- Go to Settings → General
- Ensure "Use WSL 2 based engine" is checked
- Go to Settings → Resources → WSL Integration
- Enable integration with your WSL2 distributions

**Reset Docker Desktop:**
- Open Docker Desktop
- Go to Settings → Reset to factory defaults
- This will remove all containers, images, and volumes

**Alternative for Development:**
If Docker continues to cause issues, you can run the application locally:

1. **Install Python 3.11+**
2. **Install MySQL locally**
3. **Run without Docker:**
   ```powershell
   cd hiring-test-setup
   python -m venv venv
   venv\Scripts\activate
   pip install -r requirements.txt
   # Configure DATABASE_URL environment variable
   python run.py
   ```

## For Hiring Test Candidates

If candidates encounter Docker issues, provide them with:

1. **This troubleshooting guide**
2. **Alternative local setup instructions**
3. **Pre-built environment** (if possible)

The goal is to minimize setup time and focus on coding skills rather than environment configuration.

## Environment Variables

If running locally without Docker, set these environment variables:

```powershell
$env:DATABASE_URL = "mysql+pymysql://username:password@localhost:3306/hiring_test_db"
$env:FLASK_ENV = "development"
$env:FLASK_APP = "app"
```

## Port Conflicts

If ports 5000 or 3306 are already in use:

**Check what's using the ports:**
```powershell
netstat -ano | findstr :5000
netstat -ano | findstr :3306
```

**Modify ports in docker-compose.yml:**
```yaml
services:
  web:
    ports:
      - "5001:5000"  # Change external port
  db:
    ports:
      - "3307:3306"  # Change external port
```