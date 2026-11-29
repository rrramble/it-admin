:: File: deploy-server/windows/1.cmd
:: Installs WSL and Ubuntu

wsl --install --no-distribution
wsl --update
wsl --set-default-version 2


:: Instead of the following lines there is a direct one liner: `wsl --install -d Ubuntu`
:: The complex version downloads Ubuntu locally if not exist, then installs from it.

if not exist "ubuntu-resolute.wsl" (
    curl.exe --output "ubuntu-resolute.wsl" -fL ^
        "https://cdimage.ubuntu.com/ubuntu-wsl/resolute/daily-live/current/resolute-wsl-amd64.wsl"
) else (
    echo ubuntu-resolute.wsl already exists; skipping download.
)

wsl --install --from-file "ubuntu-resolute.wsl"
