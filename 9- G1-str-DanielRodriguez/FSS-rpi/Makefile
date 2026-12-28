CFLAGS = -g

all:
	gcc $(CFLAGS) -c lib/devices.c -o devices.o
	gnatmake -g -D obj -aIsrc -aIsrc/tasks -aIsrc/protected -aIlib src/main.adb -o main -largs $(CURDIR)/devices.o -lwiringPi -lpthread -lm -lrt

clean:
	rm -rf obj/* devices.o main b~*
