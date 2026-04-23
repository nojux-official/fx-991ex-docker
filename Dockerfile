FROM ubuntu:22.04

RUN dpkg --add-architecture i386 && \
    apt update && \
    apt install -y wine64 wine32 winetricks wget cabextract

RUN wineboot --init

RUN rm /usr/bin/winetricks;

RUN wget https://raw.githubusercontent.com/Winetricks/winetricks/master/src/winetricks -O /usr/local/bin/winetricks && \
    chmod +x /usr/local/bin/winetricks

RUN wget https://dl.winehq.org/wine/wine-mono/7.4.0/wine-mono-7.4.0-x86.msi -O /tmp/mono.msi

RUN apt install -y xvfb

ENV DISPLAY=:0
ENV WINEARCH=win32
ENV WINEPREFIX=/root/.wine32
ENV QT_X11_NO_MITSHM=1

RUN rm -rf /root/.wine
RUN rm -rf /root/.wine32


COPY ClassWiz_Emulator_Subscription_for_fx-570EX_991EX_Ver.2.01_c.exe /tmp/fx.exe

#xhost +local:docker

# docker run -it --name fx -e DISPLAY=$DISPLAY -v /tmp/.X11-unix:/tmp/.X11-unix fx_calc:v1 sh
#wineboot --init && wine /tmp/fx.exe
#install errors but run again
#wineboot --init && wine /tmp/fx.exe


#file should be at C:\\Program\ Files\\CASIO\\ClassWiz\ Emulator\ Subscription\\fx-570EX_991EX\ Emulator\\fx-570EX_991EX\ Emulator.exe


#docker commit fx fx_calc:latest

docker commit \
  --change='CMD "wine", "C:\\Program\ Files\\CASIO\\ClassWiz\ Emulator\ Subscription\\fx-570EX_991EX\ Emulator\\fx-570EX_991EX\ Emulator.exe"' \
  fx fx_calc:latest


#-v /tmp/.X11-unix:/tmp/.X11-unix
#install step


#RUN --mount=type=cache,target=/tmp/.X11-unix \
#     wine /tmp/fx.exe

# RUN rm /tmp/fx.exe


# WORKDIR /app

CMD ["wine", "C:\\Program\ Files\\CASIO\\ClassWiz\ Emulator\ Subscription\\fx-570EX_991EX\ Emulator\\fx-570EX_991EX\ Emulator.exe"]
