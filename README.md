# FX Calculator Docker

A Docker-based emulator for the CASIO FX-991EX calculator using Wine.

## Prerequisites

Before running the calculator, enable local Docker display access:

```bash
xhost +local:docker
```

## Quick Launch

### Using Docker Compose

```bash
docker-compose up
```

### Using Docker Run

```bash
docker run -it --rm -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix geraskalnas/fx_calc:latest
```

## Build Section

### Setup BuildKit

For optimized builds, it's recommended to enable BuildKit. Refer to the [BuildKit setup guide](https://gist.github.com/jniltinho/bcb28a99aef33dcb5f35c297bf71e4ae).

### Build Instructions

1. **Download the CASIO FX-991EX Emulator Software**

   Download from: https://education.casio.co.uk/emulator/download-emulator-software/

2. **Build the Docker Image with BuildKit**

   ```bash
   DOCKER_BUILDKIT=1 docker build -t fx_calc:v1 .
   ```

3. **Run the Container for Setup**

   ```bash
   docker run -it --name fx -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix fx_calc:v1 sh
   ```

4. **Initialize Wine and Install the Emulator**

   Inside the container, run:

   ```bash
   wineboot --init && wine /tmp/fx.exe
   ```

   Installation error will occur, run the command again:

   ```bash
   wineboot --init && wine /tmp/fx.exe
   ```

   The emulator will be installed at:
   ```
   C:\Program Files\CASIO\ClassWiz Emulator Subscription\fx-570EX_991EX Emulator\fx-570EX_991EX Emulator.exe
   ```

5. **Commit the Container to Image**

   After successful setup, exit the container and commit it:

   ```bash
   docker commit fx geraskalnas/fx_calc:latest
   ```

## Demo

![FX Calculator Demo](screenshots/image.png)

## But why?


I lost my physical CASIO FX-991EX calculator which I used for quite a  time. Got some nostalgic thoughts about it, even though I don't need it anymore, therefore let's build it!

## Notes

- The emulator requires Wine to run Windows applications
- X11 forwarding is necessary for GUI display
