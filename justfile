build:
    idf.py -p /dev/ttyACM0 -b 115200 build

run:
    idf.py -p /dev/ttyACM0 -b 115200 build flash monitor

generate_sound file:
    ffmpeg -i assets/{{ file }} -ar 16000 -af "volume=-3dB" -f s16le -c:a pcm_s16le assets/sound.raw -y
    xxd -i assets/sound.raw > assets/sound.h
